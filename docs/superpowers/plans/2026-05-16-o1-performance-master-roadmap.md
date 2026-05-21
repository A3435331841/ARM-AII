# O1 Performance Master Roadmap Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:executing-plans for inline continuous execution. The user has explicitly enabled continuous execution, so do not pause for routine approval between phases.

**Goal:** Turn the current performance evidence, `reference/analysis`, `arm_136`, and `T202500000205464-2455` into a concrete multi-phase optimization roadmap, then execute it phase by phase without sample-name or function-name special cases.

**Architecture:** Work from measured drag families, not isolated peepholes. Each phase must translate a hotspot into a reusable compiler capability, add targeted tests before broad implementation, run O2/O3-comparable quick benchmarks in a non-`benchmarks/latest` directory, and update `reference/PHASE_I_PROGRESS.md` plus the active phase plan. The champion project is treated as a design reference for canonical loop/SCEV/range/strength-reduction/post-increment ideas; `arm_136` is treated as a read-only source of lessons and warnings.

**Tech Stack:** C++17 optimizer in `compiler/src/opt/pass_manager.cpp`; AArch64 lowering in `compiler/src/lir/codegen.cpp`; tests in `compiler/tests/test_o1_optimizations.py`; performance harness `compiler/tests/bench_cases.py`; docs in `reference/` and `docs/superpowers/plans/`.

---

## Current Facts

Latest stable evidence from Phase J/K:

| Family | Representative current evidence | O2/O3 comparison | Priority |
|---|---:|---:|---|
| `h-1` | K1 quick all pass, avg score about `41.5` | still about `2.4x` slower than O2/O3 | K1 done, revisit after bit/matrix |
| `crypto` | `crypto-1` around `404.914 ms` | O2/O3 `89.533/99.997 ms`, score `22.112/24.696` | P0 current |
| `crc` | `crc1` around `41.167 ms` | O2/O3 `25.240/19.475 ms`, score `61.311/47.307` | P0 current |
| `huffman` | `huffman-01` around `27454.860 ms` | ahead of O2/O3, score `137.485/133.970` | anchor guard |
| matrix cluster | `01_mm/matmul/sl/transpose/many_mat_cal` still large gaps in J audit | current J infrastructure correct but insufficient | P1 next large block |
| `conv2d/fft` | strongly ahead of O2/O3 | protect as anchors | regression guard |

Reference conclusions:

- `reference/analysis/crc/analysis.md`: `_and/_xor` bit-by-bit loops are the core bottleneck. The right compiler capability is bit-loop idiom recognition plus inlining into hot call sites.
- `reference/analysis/huffman/analysis.md`: same `_and/_or/_xor` issue, but current project is already ahead; K2 must keep fallbacks and guard anchor performance.
- `reference/analysis/crypto/analysis.md`: crypto gap is not only helper calls; it includes rotate-like arithmetic (`x*2^k + x%2^k`), reassociation, fixed-round loops, and local constant tables.
- `reference/analysis/01_mm`, `many_mat_cal`, `sl`, `transpose`: matrix gap is a linked IR/value recurrence problem, not just a backend peephole.
- `arm_136/arm/docs/status/performance_coverage.md`: old project’s fastest moves were bit-pattern recognition, tail recursion, address recurrence, and vector-like matrix handling, but several were disabled or gated because of correctness/cost risks.
- `arm_136/arm/docs/asm-analysis/optimization-plans/matmul-plan.md`: matrix work needs affine row recurrence, local zero forwarding, induction simplification, `madd`, and eventually controlled unroll/vectorization.
- `T202500000205464-2455/src/opt/SCEV.cpp`: useful idea is to mark loop-increasing values and expand them through loop-carried phis with budgets.
- `T202500000205464-2455/src/arm/StrengthReduct.cpp`: useful idea is broad strength reduction for constant multiply/div/rem before final instruction selection.
- `T202500000205464-2455/src/pre-opt/Fusion.cpp`: useful idea is strict fusion only for identical start/stop/step and dependency-proven memory accesses.
- `T202500000205464-2455/src/arm/PostIncr.cpp`: useful idea is keeping induction-derived addresses close to memory operations so the backend can fold addressing.

## Global Rules

- Never modify `arm_136/` or `T202500000205464-2455/`.
- Never refresh or dirty `benchmarks/latest` during ordinary development.
- Do not match sample names, file paths, helper names, source variable names, or input constants.
- Every optimization must have an IR or backend instruction pattern, a semantic proof boundary, tests, and fresh verification.
- If a local performance dip appears in one quick run, investigate linked effects before reverting a general, correct optimization.
- Any quick benchmark used for scoring must include fresh O2/O3 modes or a documented fixed baseline merge. For new comparisons in this roadmap, prefer `--modes ours o2 o3 --output-dir ../benchmarks/<phase>`.

## Phase K: Tail Recursion / Bit Cluster

### K1: Structural Tail Recursion + Proven Helper Inline

Status: completed before this roadmap.

Touched functions/files:

- `compiler/src/opt/pass_manager.cpp`
  - `rewriteSelfTailRecursions`
  - `inlineSelfTailRecHelperCalls`
- `compiler/src/lir/codegen.cpp`
  - `simplifyCopyChainsForCodegen`
- `compiler/tests/test_o1_optimizations.py`
  - tail-recursion and parallel-copy regression tests

Carry-over risks:

- K1 still leaves `h-1` about `2.4x` slower than O2/O3 because inlined loops retain stack traffic and modulus/branch pressure.
- Do not deepen K1 immediately unless K2/K3 shows bit work has lower return than expected.

### K2: Bit-Loop Helper Call-Site Fast Path

Primary target: `crc`, with `huffman` as regression anchor.

Design:

- Existing `matchBitLoopHelper` proves a function’s body computes bitwise `And/Or/Xor` through a fixed 32-step loop.
- Keep `rewriteBitLoopHelper` so helper bodies contain a guarded native fast path for non-negative arguments and fallback loop for negative semantics.
- Add call-site guarded inlining for calls to proven helpers:
  - In the caller, split the current block at `Call helper(a,b)`.
  - Guard `a >= 0 && b >= 0`.
  - Fast block computes native `And/Or/Xor`.
  - Slow block executes the original helper call.
  - Continuation block merges results through `Phi`.
- This removes hot helper calls for positive domains while preserving negative `/` and `%` signed semantics by keeping fallback calls.

Files/functions:

- Modify `compiler/src/opt/pass_manager.cpp`
  - Replace the current `Select`-based partial `inlineBitLoopFastPathsInFunction`.
  - Wire `collectBitLoopHelperKinds` before `rewriteBitLoopHelpers`.
  - Call `inlineBitLoopFastPaths(module, bitLoopKinds)` after helper body rewrite and before tiny helper inlining.
- Modify `compiler/tests/test_o1_optimizations.py`
  - Keep `test_bit_loop_helper_fast_path_is_inlined_at_positive_callsite`.
  - Keep `test_bit_loop_helper_inline_preserves_negative_fallback_runtime`.
  - Add a CFG/SSA regression if Phi predecessor labels or codegen copy lowering fails.

Verification:

```bash
rtk proxy bash -lc 'cmake --build /tmp/arm_xjx_build && cp /tmp/arm_xjx_build/compiler compiler/build/compiler && cd compiler && python3 -m unittest tests.test_o1_optimizations.O1OptimizationAsmTest.test_bit_loop_helpers_emit_native_bitwise_ops tests.test_o1_optimizations.O1OptimizationAsmTest.test_bit_loop_helper_rewrite_preserves_positive_runtime tests.test_o1_optimizations.O1OptimizationAsmTest.test_bit_loop_helper_rewrite_preserves_negative_runtime tests.test_o1_optimizations.O1OptimizationAsmTest.test_bit_loop_helper_fast_path_is_inlined_at_positive_callsite tests.test_o1_optimizations.O1OptimizationAsmTest.test_bit_loop_helper_inline_preserves_negative_fallback_runtime tests.test_o1_optimizations.O1OptimizationAsmTest.test_non_bit_loop_helper_is_not_rewritten_as_bitwise'
rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/functional/*.sy --compiler-arg -O1'
rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/h_functional/*.sy --compiler-arg -O1'
rtk proxy bash -lc 'cd compiler && python3 tests/bench_cases.py --repeat 1 --modes ours o2 o3 --compiler-arg -O1 --output-dir ../benchmarks/k2_bit_inline_quick ../测试样例/performance/crc1.sy ../测试样例/performance/huffman-01.sy ../测试样例/performance/crypto-1.sy'
```

Success criteria:

- `main` or hot caller assembly for the synthetic test has no `bl bit_and` / `bl bit_xor`.
- Negative fallback runtime remains `"0 3\n"` for `-3, 1`.
- `crc1` improves or at least removes `bl _and/_xor` from hot call sites.
- `huffman-01` remains ahead of O2/O3 or any regression is explained by measured linked effects.

### K3: Rotate and Arithmetic Bit Cluster

Primary target: `crypto`.

Design:

- Recognize rotate-like arithmetic after existing constant div/rem lowering:
  - `x * 2^k + x % 2^k`
  - canonical lowered form such as `(x << k) + signed_rem_power2(x,k)` only when the signed remainder domain is proven non-negative or guarded.
- First lower to shift/or or compact AArch64 sequence; use `extr/ror` only after codegen support is verified.
- Add algebraic reassociation for the crypto helper-expanded shapes:
  - `a - (a + b) + b - (a + b)` to `-(a+b)` if the exact IR tree is proven and no overflow-sensitive assumption beyond SysY int wrap behavior is introduced.
  - `-1 - x` to `Not x`.
  - Avoid pretending crypto’s `_and(a,b)=a+b` is real bitwise and.

Files/functions:

- `compiler/src/opt/pass_manager.cpp`
  - Extend `combineShiftRemAdds` or add a new `combineRotateLikeArithmetic`.
  - Extend `blockLocalScalarConvergence` with reassociation only for local pure scalar trees.
- `compiler/src/lir/codegen.cpp`
  - Add lowering only if a new HIR op is introduced; otherwise prefer existing `ShiftRemAdd`, `And`, `Or`, `Xor`, shifts if available.
- `compiler/tests/test_o1_optimizations.py`
  - Positive rotate-shape asm tests.
  - Negative signed-remainder guard tests for negative values.
  - Crypto helper algebra runtime tests.

Verification:

```bash
rtk proxy bash -lc 'cd compiler && python3 -m unittest tests.test_o1_optimizations.O1OptimizationAsmTest'
rtk proxy bash -lc 'cd compiler && python3 tests/bench_cases.py --repeat 1 --modes ours o2 o3 --compiler-arg -O1 --output-dir ../benchmarks/k3_rotate_crypto_quick ../测试样例/performance/crypto-1.sy ../测试样例/performance/crc1.sy ../测试样例/performance/huffman-01.sy'
```

## Phase L: Matrix IR Canonicalization v2

Primary target: `01_mm`, `matmul`, `many_mat_cal`, `sl`, `transpose`.

### L1: Loop Rotation / Countdown Canonicalization

Design:

- Convert simple `while (i < bound) { body; i=i+1; }` loops into a canonical header/latch form with a single latch and explicit positive trip facts.
- When safe, turn fixed/known positive loops into count-down `subs/bne`-friendly form or at least annotate/canonicalize the IR so branch lowering can emit cheaper loop control.

Files/functions:

- `compiler/src/opt/pass_manager.cpp`
  - Existing `collectCanonicalLoops`
  - Existing loop guard matchers around `matchStateStepCondSSA`
  - New canonicalization pass after mem2reg and before affine address recurrence
- `compiler/src/lir/codegen.cpp`
  - Branch peepholes around compare + `CondBr`

Tests:

- Canonical single-latch loop with exact same output.
- Negative guard for loops with `break`-like multi-exit or side-effecting calls.

### L2: Value Recurrence and Inner Accumulator Scalarization

Design:

- Extend J3 RMW accumulator from narrow local cases to common matrix inner loops:
  - Detect `load acc_addr`, `mul`, `add/sub`, `store acc_addr` inside one natural loop.
  - Replace loop-carried memory accumulator with Phi.
  - Store once on loop exit.
- Preserve alias correctness:
  - Reject if any call, unknown store, or overlapping GEP base may touch the accumulator address inside the loop.
  - Use the recently fixed CFG reachable predecessor boundary for dominance and loop membership.

Files/functions:

- `compiler/src/opt/pass_manager.cpp`
  - Existing `promoteLoopLocalRmwAccumulator`
  - `collectCanonicalLoops`
  - `analyzeFunctionCFG`
- `compiler/tests/test_o1_optimizations.py`
  - Inner-loop accumulator runtime.
  - Alias rejection with unknown store/call.

### L3: Affine Address Recurrence Saturation

Design:

- Generalize address recurrence beyond the current narrow `GEP(base, phi)` shapes:
  - `base + (i * row_stride + j) * 4`
  - nested loop row base carried in outer loop
  - stencil offsets with invariant strides
- Add a small cost model:
  - apply only when it removes repeated multiplies/GEPs or feeds multiple memory ops;
  - avoid increasing long-lived virtual regs in tiny loops where current codegen spills heavily.

Files/functions:

- `compiler/src/opt/pass_manager.cpp`
  - `promoteAffineAddressRecurrences`
  - `promoteAffineAddressRecurrencesSaturated`
  - `splitBlockLocalRmwGepAddresses`
- `compiler/src/lir/codegen.cpp`
  - direct memory lowering and base+imm folding helpers

### L4: Backend `madd/msub` Closure and Address Folding

Design:

- Ensure hot IR actually forms `mul + add` adjacency that codegen can see.
- Extend backend pattern matching:
  - `add(mul(a,b), c)` and `add(c, mul(a,b))` -> `madd`
  - `sub(c, mul(a,b))` -> `msub`
  - address `base + scaled_index + imm` -> one folded address when AArch64 offset range permits

Files/functions:

- `compiler/src/lir/codegen.cpp`
  - existing `madd/msub` lowering
  - direct load/store lowering helpers
- `compiler/src/opt/pass_manager.cpp`
  - reassociation/canonicalization that brings multiply next to add

### L5: Strict Fusion / Fill Revisit

Design:

- Continue J4 strict fusion, but only after value/address recurrence canonicalization has made dependence facts clearer.
- Revisit row fill:
  - zero fill already works in some cases.
  - `-1` fill must lower to byte-pattern `MemSet` only when int representation and full-element coverage are proven.

Verification for Phase L:

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/bench_cases.py --repeat 1 --modes ours o2 o3 --compiler-arg -O1 --output-dir ../benchmarks/l_matrix_v2_quick ../测试样例/performance/01_mm1.sy ../测试样例/performance/matmul1.sy ../测试样例/performance/many_mat_cal-1.sy ../测试样例/performance/transpose0.sy ../测试样例/performance/sl1.sy ../测试样例/performance/h-5-01.sy'
```

## Phase M: Controlled Unroll / Vector-Lite

Primary target: matrix and stride-1 loops after Phase L canonicalizes legality.

Design:

- Do not start with full vectorizer broad enablement.
- Add a narrow, testable unroll/vector-lite block:
  - fixed factor 2 or 4;
  - one innermost loop;
  - stride-1 contiguous int/float arrays;
  - no loop-carried dependence except recognized reductions;
  - code size budget.
- Only then consider NEON lowering for clear `load contiguous -> multiply/add -> store contiguous` shapes.

Reference mapping:

- `arm_136` says default vectorization can win heavily but needs legality and cost gating.
- Champion project uses more complete loop infrastructure; current project should emulate only the proven subset.

Verification:

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/bench_cases.py --repeat 1 --modes ours o2 o3 --compiler-arg -O1 --output-dir ../benchmarks/m_unroll_vector_lite_quick ../测试样例/performance/conv2d-1.sy ../测试样例/performance/01_mm1.sy ../测试样例/performance/matmul1.sy ../测试样例/performance/sl1.sy ../测试样例/performance/fft0.sy'
```

## Phase N: Branch/Layout and Register/Stack Traffic

Primary target: `h-1`, `huffman`, `03_sort`, deep scalar loops.

Design:

- Reduce stack traffic after K1/L phases expose long scalar loops:
  - remove avoidable parameter-slot reloads in self-tail-recursion loop bodies;
  - keep hot scalar loop values in virtual regs long enough for codegen’s copy/load forwarding.
- Improve branch layout:
  - hot loop backedge fall-through when safe;
  - cold fallback blocks out of line for K2 guards;
  - compare+branch fusion after CFG split.

Files/functions:

- `compiler/src/opt/pass_manager.cpp`
  - cleanup after `inlineSelfTailRecHelperCalls`
  - block layout cleanup around K2 generated fast/slow paths
- `compiler/src/lir/codegen.cpp`
  - load forwarding/copy chain simplification
  - branch emission and fall-through layout

## Phase Audit Standard

Every completed major phase must update:

- `reference/PHASE_I_PROGRESS.md`
- The active phase plan in `docs/superpowers/plans/`
- This roadmap if priorities or evidence change

Minimum audit commands:

```bash
rtk proxy bash -lc 'cd compiler && python3 -m unittest tests.test_o1_optimizations.O1OptimizationAsmTest'
rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/functional/*.sy --compiler-arg -O1'
rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/h_functional/*.sy --compiler-arg -O1'
```

Representative quick commands must include `ours o2 o3` unless explicitly using a fixed cached baseline and documenting it.

## Execution Log

- 2026-05-16: Roadmap created after reading `agent/PROJECT_GUIDE.md`, `reference/PHASE_I_PROGRESS.md`, current K plan, `reference/analysis/{crc,huffman,crypto,01_mm,many_mat_cal,sl,transpose}`, `arm_136` status/matrix/tail-recursion docs, and champion `StrengthReduct/Fusion/SCEV` sources. Immediate execution continues with K2 because its red tests and implementation entry points are already established.
