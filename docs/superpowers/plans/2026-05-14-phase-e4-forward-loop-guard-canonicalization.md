# Phase E4 Forward Loop Guard Canonicalization Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Broaden the current HIR O1 loop/scalar entry so zero-fill recognition and linear address recurrence both consume a small shared family of equivalent forward loop guards instead of one fixed compare spelling.

**Architecture:** Phase E1 through E3 already made the recurrence and LICM side more capable, but the loop-header guard is still parsed too literally. This slice keeps the scope conservative: add one shared forward-loop-guard matcher that canonicalizes only constant-bound forward integer guards, then reuse that helper in `recognizeZeroFillLoops` and `reduceLinearLoopGeps` so both passes gain `<=` and commuted-compare coverage together.

**Tech Stack:** C++17 compiler implementation, Python 3 unittest regression harness, HIR loop utilities in `compiler/src/opt/pass_manager.cpp`, docs in `reference/` and `docs/superpowers/`.

---

## File Structure

- Modify: `compiler/src/opt/pass_manager.cpp`
- Modify: `compiler/tests/test_o1_optimizations.py`
- Modify: `reference/architecture/ARCHITECTURE.md`
- Modify: `reference/PHASE_E_PROGRESS.md`
- Modify: `docs/superpowers/plans/2026-05-14-phase-e4-forward-loop-guard-canonicalization.md`

### Task 1: Add The Red Regressions For Broader Forward Guards

**Files:**
- Modify: `compiler/tests/test_o1_optimizations.py`
- Test: `compiler/tests/test_o1_optimizations.py`

- [x] **Step 1: Add a zero-fill regression with an inclusive upper bound**

Create a source-level loop shaped like `while (i <= 31)` and assert the optimized assembly still lowers to `memset` rather than element-by-element stores.

- [x] **Step 2: Add a structural recurrence regression with a commuted compare**

Create a hand-written HIR loop header with multiple `Phi`s where the real induction `Phi` participates in a commuted forward compare (`8 > i`) and assert O1 still inserts the extra address `Phi` while removing the per-iteration full `GEP(base, i)` rebuild.

- [x] **Step 3: Add a runtime regression for the broader source-level loop family**

Create a source-level loop shaped like `while (8 > i)` and assert optimized execution still preserves the expected array contents.

- [x] **Step 4: Run the targeted tests and verify they fail**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_zero_fill_loop_with_inclusive_bound_avoids_element_by_element_stores O1OptimizationAsmTest.test_commuted_compare_linear_gep_is_strength_reduced_into_address_phi O1OptimizationAsmTest.test_commuted_compare_linear_gep_strength_reduction_preserves_runtime'
```

Expected: FAIL.

### Task 2: Implement Shared Forward Guard Matching

**Files:**
- Modify: `compiler/src/opt/pass_manager.cpp`
- Test: `compiler/tests/test_o1_optimizations.py`

- [x] **Step 1: Add a narrow shared forward-loop-guard matcher**

Teach `pass_manager.cpp` to find the compare feeding the loop `CondBr`, identify the induction `Phi` used by that compare, and canonicalize the supported forward guard family to an exclusive upper bound.

- [x] **Step 2: Reuse that matcher in zero-fill recognition**

Update `recognizeZeroFillLoops` so `<=` and commuted forward constant-bound guards still fold to `MemZero`.

- [x] **Step 3: Reuse that matcher in linear GEP reduction**

Update `reduceLinearLoopGeps` so it picks the compare-driven induction `Phi` instead of blindly taking the first header `Phi`, while accepting the same forward guard family.

- [x] **Step 4: Re-run the targeted tests and verify they pass**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_zero_fill_loop_with_inclusive_bound_avoids_element_by_element_stores O1OptimizationAsmTest.test_commuted_compare_linear_gep_is_strength_reduced_into_address_phi O1OptimizationAsmTest.test_commuted_compare_linear_gep_strength_reduction_preserves_runtime'
```

Expected: all listed tests pass.

### Task 3: Verify Sequentially And Update The Phase E Handoff

**Files:**
- Modify: `reference/architecture/ARCHITECTURE.md`
- Modify: `reference/PHASE_E_PROGRESS.md`
- Modify: `docs/superpowers/plans/2026-05-14-phase-e4-forward-loop-guard-canonicalization.md`
- Test: `compiler/tests/test_o1_harness.py`
- Test: `compiler/tests/test_o1_optimizations.py`
- Test: `compiler/tests/run_cases.py`

- [x] **Step 1: Run sequential verification**

Run:

```bash
rtk proxy bash -lc 'cd compiler && cmake --build build'
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_harness.py'
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py'
rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/functional/26_while_test1.sy --compiler-arg -O1 --max-failures 1'
```

Expected: all commands exit 0.

- [x] **Step 2: Update docs with the exact verified state and the next major Phase E candidate**

Record the fresh outputs, note the real new supported guard family, and leave the next handoff aimed at the next broader Phase E chunk after compare canonicalization, now chosen as multi-address linear recurrence for loops that rebuild several `GEP(base_k, i)` addresses under one shared induction.

## Progress Log

- 2026-05-14: Added `test_zero_fill_loop_with_inclusive_bound_avoids_element_by_element_stores`, `test_commuted_compare_linear_gep_is_strength_reduced_into_address_phi`, and `test_commuted_compare_linear_gep_strength_reduction_preserves_runtime`; the initial red run failed on the new inclusive zero-fill and commuted structural recurrence coverage.
- 2026-05-14: Added a shared narrow forward-loop-guard matcher in `pass_manager.cpp` that tracks the compare feeding the loop `CondBr`, identifies the real induction `Phi`, and canonicalizes `i < C`, `i <= C`, `C > i`, and `C >= i` to one exclusive-upper-bound form.
- 2026-05-14: Rewired both `recognizeZeroFillLoops` and `reduceLinearLoopGeps` to consume that shared guard matcher, so zero-fill idiom recognition and linear-address recurrence now broaden together instead of drifting apart.
- 2026-05-14: Targeted results:
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_zero_fill_loop_with_inclusive_bound_avoids_element_by_element_stores O1OptimizationAsmTest.test_commuted_compare_linear_gep_is_strength_reduced_into_address_phi O1OptimizationAsmTest.test_commuted_compare_linear_gep_strength_reduction_preserves_runtime'` -> `Ran 3 tests ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_zero_fill_loop_avoids_element_by_element_stores O1OptimizationAsmTest.test_zero_fill_loop_with_inclusive_bound_avoids_element_by_element_stores O1OptimizationAsmTest.test_linear_gep_is_strength_reduced_into_address_phi O1OptimizationAsmTest.test_nonzero_start_linear_gep_is_strength_reduced_into_address_phi O1OptimizationAsmTest.test_constant_step_linear_gep_is_strength_reduced_into_address_phi O1OptimizationAsmTest.test_commuted_compare_linear_gep_is_strength_reduced_into_address_phi O1OptimizationAsmTest.test_linear_gep_strength_reduction_preserves_constant_step_loop O1OptimizationAsmTest.test_commuted_compare_linear_gep_strength_reduction_preserves_runtime O1OptimizationAsmTest.test_invariant_row_base_gep_is_hoisted_and_then_strength_reduced'` -> `Ran 9 tests ... OK`
- 2026-05-14: Fresh sequential verification results:
  - `rtk proxy bash -lc 'cd compiler && cmake --build build'` -> `[100%] Built target compiler`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_harness.py'` -> `Ran 1 test ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py'` -> `Ran 72 tests in 398.436s ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/functional/26_while_test1.sy --compiler-arg -O1 --max-failures 1'` -> `summary: 1/1 passed`
- 2026-05-14: Next major Phase E handoff is now narrowed to multi-address linear recurrence, so the current induction/guard framework can start covering loops that rebuild several `GEP(base_k, i)` addresses under one shared induction instead of only a single linear address walk.
