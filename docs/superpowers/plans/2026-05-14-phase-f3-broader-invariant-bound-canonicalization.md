# Phase F3 Broader Invariant Bound Canonicalization Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Broaden the shared forward-loop guard matcher so preheader invariant bounds that can be folded to integer constants can enter the existing zero-fill and linear-address recurrence pipeline.

**Architecture:** Keep the implementation centralized in `matchForwardLoopGuard` by replacing the literal-only constant query with a narrow recursive constant-int evaluator. Preserve the current requirement that downstream consumers still receive a compile-time constant `exclusiveUpperBound`.

**Tech Stack:** C++17 compiler implementation, Python 3 unittest regression harness, shared loop utilities in `compiler/src/opt/pass_manager.cpp`, docs in `reference/` and `docs/superpowers/`.

---

## File Structure

- Modify: `compiler/src/opt/pass_manager.cpp`
- Modify: `compiler/tests/test_o1_optimizations.py`
- Modify: `reference/PHASE_F_PROGRESS.md`
- Modify: `reference/architecture/ARCHITECTURE.md`
- Modify: `docs/superpowers/plans/2026-05-14-phase-f3-broader-invariant-bound-canonicalization.md`

### Task 1: Add The Red Regressions For Foldable Invariant Bounds

**Files:**
- Modify: `compiler/tests/test_o1_optimizations.py`
- Test: `compiler/tests/test_o1_optimizations.py`

- [x] **Step 1: Add a structural regression for a copied preheader bound**

Create a hand-written HIR loop whose header compare bound is a `Copy` of a preheader constant and assert O1 now introduces the expected carried address `Phi`.

- [x] **Step 2: Add source-level regressions for arithmetic constant bounds**

Add one zero-fill regression and one runtime regression where the bound is spelled as a preheader arithmetic constant expression rather than a header literal.

- [x] **Step 3: Run the targeted tests and verify they fail**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_preheader_bound_copy_linear_gep_is_strength_reduced_into_address_phi O1OptimizationAsmTest.test_preheader_bound_expr_zero_fill_avoids_element_by_element_stores O1OptimizationAsmTest.test_preheader_bound_expr_strength_reduction_preserves_runtime'
```

Expected: FAIL.

### Task 2: Fold Narrow Invariant Integer Bound Expressions In The Shared Matcher

**Files:**
- Modify: `compiler/src/opt/pass_manager.cpp`
- Test: `compiler/tests/test_o1_optimizations.py`

- [x] **Step 1: Add a recursive integer constant evaluator for supported SSA defs**

Support `Copy`, literal `Add`, binary `Add`, unary/binary `Sub`, and `Mul` when all dependencies fold to integer constants.

- [x] **Step 2: Use the folded query everywhere the matcher currently needs an integer constant**

Apply it to compare bound extraction, compare-to-zero wrapper recognition, exact-trip step proof, and positive-step detection.

- [x] **Step 3: Keep downstream consumers unchanged**

Do not add zero-fill- or LSR-local handling for these new bound spellings. Feed the same `ForwardLoopGuardMatch` to existing consumers.

- [x] **Step 4: Re-run the targeted tests and verify they pass**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_preheader_bound_copy_linear_gep_is_strength_reduced_into_address_phi O1OptimizationAsmTest.test_preheader_bound_expr_zero_fill_avoids_element_by_element_stores O1OptimizationAsmTest.test_preheader_bound_expr_strength_reduction_preserves_runtime'
```

Expected: all listed tests pass.

### Task 3: Verify Sequentially And Update The Phase F Handoff

**Files:**
- Modify: `reference/PHASE_F_PROGRESS.md`
- Modify: `reference/architecture/ARCHITECTURE.md`
- Modify: `docs/superpowers/plans/2026-05-14-phase-f3-broader-invariant-bound-canonicalization.md`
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

- [x] **Step 2: Update docs with the exact verified state and the next Phase F candidate**

---

## Progress Log

- Added `test_preheader_bound_copy_linear_gep_is_strength_reduced_into_address_phi` to prove the shared matcher no longer requires the compare bound to be a header literal.
- Added `test_invariant_bound_phi_linear_gep_is_strength_reduced_into_address_phi` to cover the Mem2Reg-shaped self-carried invariant bound-phi family that turned out to be the real structural gap.
- Added `test_preheader_bound_expr_zero_fill_avoids_element_by_element_stores` and `test_preheader_bound_expr_strength_reduction_preserves_runtime` to keep both zero-fill and linear walk surfaces honest for foldable bound expressions.
- Verified the failing behavior first, then used root-cause tracing to confirm the meaningful missing case was not only `Copy`, but also invariant bound `Phi` after Mem2Reg.
- Kept the implementation centralized by broadening the shared integer-constant query instead of teaching zero-fill or LSR their own bound-expression logic.

Targeted red verification that ran before the matcher change:

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_preheader_bound_copy_linear_gep_is_strength_reduced_into_address_phi O1OptimizationAsmTest.test_invariant_bound_phi_linear_gep_is_strength_reduced_into_address_phi O1OptimizationAsmTest.test_preheader_bound_expr_zero_fill_avoids_element_by_element_stores O1OptimizationAsmTest.test_preheader_bound_expr_strength_reduction_preserves_runtime'
```

Observed result:

- `.FF.` / `FF.` during the red cycle, with failures confirming the shared matcher still missed invariant-phi and foldable-bound families before implementation

Targeted green verification that ran after the matcher change:

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_preheader_bound_copy_linear_gep_is_strength_reduced_into_address_phi O1OptimizationAsmTest.test_invariant_bound_phi_linear_gep_is_strength_reduced_into_address_phi O1OptimizationAsmTest.test_preheader_bound_expr_zero_fill_avoids_element_by_element_stores O1OptimizationAsmTest.test_preheader_bound_expr_strength_reduction_preserves_runtime'
```

Observed result:

- `Ran 4 tests in 44.773s ... OK`

Guard-family regression sweep that ran after implementation:

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_zero_fill_loop_avoids_element_by_element_stores O1OptimizationAsmTest.test_zero_fill_loop_with_inclusive_bound_avoids_element_by_element_stores O1OptimizationAsmTest.test_negated_forward_guard_zero_fill_avoids_element_by_element_stores O1OptimizationAsmTest.test_preheader_bound_expr_zero_fill_avoids_element_by_element_stores O1OptimizationAsmTest.test_linear_gep_is_strength_reduced_into_address_phi O1OptimizationAsmTest.test_commuted_compare_linear_gep_is_strength_reduced_into_address_phi O1OptimizationAsmTest.test_not_equal_guard_linear_gep_is_strength_reduced_into_address_phi O1OptimizationAsmTest.test_branch_inverted_forward_guard_linear_gep_is_strength_reduced_into_address_phi O1OptimizationAsmTest.test_preheader_bound_copy_linear_gep_is_strength_reduced_into_address_phi O1OptimizationAsmTest.test_invariant_bound_phi_linear_gep_is_strength_reduced_into_address_phi O1OptimizationAsmTest.test_commuted_compare_linear_gep_strength_reduction_preserves_runtime O1OptimizationAsmTest.test_not_equal_guard_strength_reduction_preserves_runtime O1OptimizationAsmTest.test_negated_forward_guard_strength_reduction_preserves_runtime O1OptimizationAsmTest.test_preheader_bound_expr_strength_reduction_preserves_runtime O1OptimizationAsmTest.test_multi_address_linear_geps_are_strength_reduced_into_address_phis O1OptimizationAsmTest.test_layered_linear_geps_are_strength_reduced_into_address_phis'
```

Observed result:

- `Ran 16 tests in 104.505s ... OK`

Fresh sequential verification that closed F3:

```bash
rtk proxy bash -lc 'cd compiler && cmake --build build'
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_harness.py'
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py'
rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/functional/26_while_test1.sy --compiler-arg -O1 --max-failures 1'
```

Observed result:

- build: `[100%] Built target compiler`
- harness: `Ran 1 test in 4.995s ... OK`
- optimization suite: `Ran 85 tests in 544.954s ... OK`
- functional spot check: `summary: 1/1 passed`

Next handoff:

- `F4: Broader Pure Invariant Motion`
- Keep the next slice focused on pass cooperation quality rather than reopening compare-family scope too early

Record the fresh outputs, note the broadened foldable invariant-bound family, and leave the next handoff aimed at broader pure invariant motion or the final Phase F audit depending on the resulting code boundary.
