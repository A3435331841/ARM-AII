# Phase G4 Narrow Tiny-Helper Inlining Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Remove call overhead for narrow single-block pure scalar helpers so hotspot arithmetic can flow into the existing O1/codegen optimizations.

**Architecture:** Insert a small module-level helper inliner at the start of `runO1`. It recognizes only single-block pure scalar helpers, clones their instruction chain into call sites, rewrites parameter loads into caller-side values, and reruns to a fixpoint so simple helper stacks can collapse without building a general IPA framework.

**Tech Stack:** C++17 optimizer code in `compiler/src/opt/pass_manager.cpp`, Python 3 unittest regression harness, Phase G progress/docs under `reference/` and `docs/superpowers/`.

---

## File Structure

- Create: `docs/superpowers/specs/2026-05-14-phase-g4-narrow-tiny-helper-inlining-design.md`
- Create: `docs/superpowers/plans/2026-05-14-phase-g4-narrow-tiny-helper-inlining.md`
- Modify: `compiler/src/opt/pass_manager.cpp`
- Modify: `compiler/tests/test_o1_optimizations.py`
- Modify: `reference/PHASE_G_PROGRESS.md`
- Modify: `reference/architecture/ARCHITECTURE.md`
- Create/Refresh: `benchmarks/latest/*` via benchmark output

### Task 1: Add Red Regressions For Narrow Tiny-Helper Inlining

**Files:**
- Modify: `compiler/tests/test_o1_optimizations.py`
- Test: `compiler/tests/test_o1_optimizations.py`

- [ ] **Step 1: Add an asm regression for an `idx`-style helper**

Compile a small program with:

- `int idx(int r, int c, int n) { return r * n + c; }`
- one call site from `main`

Assert:

- `-O1` assembly no longer contains `bl idx`
- the inlined arithmetic still reaches downstream local lowering (for example `madd`)

- [ ] **Step 2: Add a runtime regression for helper semantics**

Use a tiny pure scalar helper and verify the compiled result still matches the expected output after inlining.

- [ ] **Step 3: Add a boundary regression for non-eligible helpers**

Compile a helper with branches or other non-eligible structure and assert its call remains in the assembly.

- [ ] **Step 4: Run the new targeted tests and verify they fail**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 -m unittest tests.test_o1_optimizations.O1OptimizationAsmTest.test_idx_style_tiny_helper_call_is_inlined tests.test_o1_optimizations.O1OptimizationAsmTest.test_tiny_helper_inlining_preserves_runtime tests.test_o1_optimizations.O1OptimizationAsmTest.test_branching_helper_is_not_inlined'
```

Expected: the asm regression fails before implementation because the tiny helper call is still emitted.

### Task 2: Implement The Narrow Tiny-Helper Inliner

**Files:**
- Modify: `compiler/src/opt/pass_manager.cpp`
- Test: `compiler/tests/test_o1_optimizations.py`

- [ ] **Step 1: Summarize eligible helper bodies**

Add a narrow recognizer for:

- one-block scalar helpers
- parameter-alloca loads
- pure scalar instruction chains ending in `Ret`

- [ ] **Step 2: Clone eligible helper bodies into call sites**

At `Call` sites:

- map callee parameter allocas to actual arguments
- rewrite param loads into `Copy`
- clone pure instructions with fresh virtual registers
- write the returned value back to the call destination

- [ ] **Step 3: Iterate to a fixpoint**

Recompute inlineable helpers and repeat until no more eligible helper calls remain.

- [ ] **Step 4: Re-run the targeted tests and verify they pass**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 -m unittest tests.test_o1_optimizations.O1OptimizationAsmTest.test_idx_style_tiny_helper_call_is_inlined tests.test_o1_optimizations.O1OptimizationAsmTest.test_tiny_helper_inlining_preserves_runtime tests.test_o1_optimizations.O1OptimizationAsmTest.test_branching_helper_is_not_inlined'
```

Expected: all listed tests pass.

### Task 3: Re-verify And Record The New Phase State

**Files:**
- Modify: `reference/PHASE_G_PROGRESS.md`
- Modify: `reference/architecture/ARCHITECTURE.md`
- Create/Refresh: `benchmarks/latest/*` via benchmark output

- [ ] **Step 1: Rebuild the compiler**

Run:

```bash
rtk proxy bash -lc 'cd compiler && cmake --build build'
```

Expected: build succeeds.

- [ ] **Step 2: Re-run a focused verification slice**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 -m unittest tests.test_o1_optimizations.O1OptimizationAsmTest.test_mul_add_is_emitted_as_madd tests.test_o1_optimizations.O1OptimizationAsmTest.test_mul_sub_is_emitted_as_msub tests.test_o1_optimizations.O1OptimizationAsmTest.test_mul_accumulate_fusion_preserves_runtime tests.test_o1_optimizations.O1OptimizationAsmTest.test_idx_style_tiny_helper_call_is_inlined tests.test_o1_optimizations.O1OptimizationAsmTest.test_tiny_helper_inlining_preserves_runtime tests.test_o1_optimizations.O1OptimizationAsmTest.test_branching_helper_is_not_inlined tests.test_o1_optimizations.O1OptimizationAsmTest.test_hot_non_power_of_two_divrem_avoid_sdiv tests.test_o1_optimizations.O1OptimizationAsmTest.test_hot_non_power_of_two_divrem_preserve_signed_semantics'
```

Expected: all listed tests pass.

- [ ] **Step 3: Refresh the benchmark subset**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/bench_cases.py --repeat 5 --modes ours o2 o3 --compiler-arg -O1 --emit-asm-artifacts --output-dir ../benchmarks/latest ../测试样例/performance/conv2d-1.sy ../测试样例/performance/fft0.sy ../测试样例/performance/crypto-1.sy ../测试样例/performance/crc1.sy'
```

Expected: updated `latest` artifacts are written.

- [ ] **Step 4: Update Phase G docs with exact G4 status and next handoff**

Record:

- `G4` completed scope and exact implementation boundary
- the refreshed `latest` scoreboard location and key numbers
- whether helper-call removal moved `conv2d-1`, `crc1`, or `crypto-1`
- `G5` as the next hotspot-focused follow-up if bitwise helper structure still dominates
