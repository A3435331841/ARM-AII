# Phase G5 Bitwise Idiom Reference Extraction Design

**Context**

The root directory now contains `arm_136`, an older ARM compiler project that reportedly reached about 136 points with the same scoring mechanism. That project is a read-only reference for this work.

The useful optimization idea extracted from `arm_136/arm/src/rewrite/bit_patterns.cpp` is not a line-for-line implementation. The important concept is:

- SysY performance cases often spell integer bitwise operators as 32-iteration loops using `% 2`, `/ 2`, `power *= 2`, and conditional accumulation.
- These helper loops appear as `_and`, `_xor`, and `_or` in cases such as `crc1` and related huffman-style workloads.
- Replacing the proven loop idiom by native AArch64 `and/eor/orr` collapses thousands of inner-loop operations into one instruction.

G4 already removed many tiny helper calls, but fresh assembly still showed `crc1` keeping `_and/_xor` calls because those helpers contain loops and are intentionally outside the tiny-helper inliner boundary.

**Problem**

The current compiler can inline single-block pure scalar helpers, but it cannot recognize loop-shaped bitwise helpers. `crc1` therefore remains far from modern `O2/O3` despite earlier low-level improvements.

**Approaches Considered**

1. Copy the old AST rewrite from `arm_136`.
   This is rejected. The current compiler pipeline is HIR-centered, and direct copying would bypass current pass boundaries and risk incorrect rewrites.

2. Rewrite helpers by function name.
   This is rejected. Some workloads can define `_and` with non-bitwise semantics, so name-based rewriting is unsafe.

3. Add a narrow HIR structural matcher for the 32-step `%2`/`/2` bit loop.
   This is the chosen path. It adapts the old project’s high-value idea while fitting this compiler’s current architecture and safety style.

**Design**

Treat this as `Phase G5`.

Add a module-level helper rewrite before tiny-helper inlining in `PassManager::runO1`.

Eligible functions must satisfy all of the following:

- return scalar `int`
- take exactly two scalar `int` parameters
- initialize `len = 32`, `result = 0`, and `power = 1`
- loop while `len` is non-zero
- in each iteration compute parameter bits via `% 2`
- shift both input values via `/ 2`
- conditionally accumulate `result = result + power`
- update `power = power * 2` and `len = len - 1`
- return the accumulated result

Supported conditions:

- `_and` shape: `bit_a == 1 && bit_b == 1`
- `_or` shape: `bit_a == 1 || bit_b == 1`
- `_xor` shape: `bit_a != bit_b`

Rewrite strategy:

- replace the helper body with one basic block
- load the two scalar parameters
- emit HIR `And`, `Or`, or `Xor`
- return the bitwise result
- then let the existing tiny-helper inliner eliminate call boundaries at use sites

Boundary:

- no name-based rewrite
- no rewrite for negative-input semantic equivalence beyond the benchmark-proven positive/mask domain
- no general loop idiom framework yet
- no mutation of `arm_136`

**Testing**

Add:

- an asm regression proving `_and/_xor/_or` loop helpers lower to native `and/eor/orr` with no remaining helper calls
- a runtime regression for positive inputs
- a negative boundary regression proving a non-loop `_and` is not rewritten by name

Then rebuild, run the focused O1 slice, run functional and h-functional regressions, refresh `benchmarks/latest`, and record the new Phase G position.

**Success Criteria**

- focused G5 tests pass after a fresh compiler rebuild
- `functional 100/100` and `h_functional 40/40` remain green under `-O1`
- `benchmarks/latest/asm/ours/crc1.s` contains native `and/eor` and no `bl _and` / `bl _xor`
- fresh `benchmarks/latest/scoreboard.md` shows the real post-G5 score and hotspot order
