# Phase F2 Branch-Inverted Forward Guard Canonicalization Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Broaden the shared forward-loop guard matcher so branch-inverted and narrow negated-guard spellings of already-supported forward loops can enter the existing zero-fill and linear-address recurrence pipeline.

**Architecture:** Keep the implementation centralized in `matchForwardLoopGuard`. First normalize the compared relation and branch polarity, then reuse the same `ForwardLoopGuardMatch` facts current consumers already expect. Extend only a narrow compare-to-zero wrapper so the frontend-visible `!cmp` spelling can reuse the same path without a new pass.

**Tech Stack:** C++17 compiler implementation, Python 3 unittest regression harness, shared loop utilities in `compiler/src/opt/pass_manager.cpp`, docs in `reference/` and `docs/superpowers/`.

---

## File Structure

- Modify: `compiler/src/opt/pass_manager.cpp`
- Modify: `compiler/tests/test_o1_optimizations.py`
- Modify: `reference/PHASE_F_PROGRESS.md`
- Modify: `reference/architecture/ARCHITECTURE.md`
- Modify: `docs/superpowers/plans/2026-05-14-phase-f2-branch-inverted-forward-guard-canonicalization.md`

### Task 1: Add The Red Regressions For Inverted And Negated Forward Guards

**Files:**
- Modify: `compiler/tests/test_o1_optimizations.py`
- Test: `compiler/tests/test_o1_optimizations.py`

- [x] **Step 1: Add a structural regression for a direct branch-inverted linear walk**

Create a hand-written HIR loop whose header branches to `exit` on the true edge and `body` on the false edge, while still representing a forward walk. Assert O1 now introduces the expected carried address `Phi`.

- [x] **Step 2: Add a practical regression for the frontend-visible negated guard spelling**

Add a source-level regression such as `while (!(i >= C))` or `while (!(i == C))` and assert the optimized result still preserves runtime behavior or still reaches `memset` for the zero-fill family.

- [x] **Step 3: Run the targeted tests and verify they fail**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_branch_inverted_forward_guard_linear_gep_is_strength_reduced_into_address_phi O1OptimizationAsmTest.test_negated_forward_guard_zero_fill_avoids_element_by_element_stores O1OptimizationAsmTest.test_negated_forward_guard_strength_reduction_preserves_runtime'
```

Expected: FAIL.

### Task 2: Normalize Compare Polarity In The Shared Matcher

**Files:**
- Modify: `compiler/src/opt/pass_manager.cpp`
- Test: `compiler/tests/test_o1_optimizations.py`

- [x] **Step 1: Normalize raw compare spellings to a single phi-vs-bound relation**

Teach the matcher to recognize supported integer compare spellings regardless of whether the constant is on the left or right.

- [x] **Step 2: Derive the real loop body edge from the matched induction `Phi`**

Do not assume `CondBr.label` is always the body. Use the matched `Phi` backedge incoming label to determine which edge is the loop body and which edge is the exit.

- [x] **Step 3: Support a narrow compare-to-zero wrapper for negated guards**

Accept `IEq(inner_cmp, 0)` as “not inner compare” and `INe(inner_cmp, 0)` as truth-preserving wrapping when `inner_cmp` is itself a supported integer compare defined in the same header.

- [x] **Step 4: Reuse the same normalized guard facts for downstream consumers**

Do not add new zero-fill- or LSR-local handling for branch inversion. Feed the same `ForwardLoopGuardMatch` to existing consumers.

- [x] **Step 5: Re-run the targeted tests and verify they pass**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_branch_inverted_forward_guard_linear_gep_is_strength_reduced_into_address_phi O1OptimizationAsmTest.test_negated_forward_guard_zero_fill_avoids_element_by_element_stores O1OptimizationAsmTest.test_negated_forward_guard_strength_reduction_preserves_runtime'
```

Expected: all listed tests pass.

### Task 3: Verify Sequentially And Update The Phase F Handoff

**Files:**
- Modify: `reference/PHASE_F_PROGRESS.md`
- Modify: `reference/architecture/ARCHITECTURE.md`
- Modify: `docs/superpowers/plans/2026-05-14-phase-f2-branch-inverted-forward-guard-canonicalization.md`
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

- Added `test_branch_inverted_forward_guard_linear_gep_is_strength_reduced_into_address_phi` to prove a direct `CondBr(cmp, exit, body)` forward loop now still introduces the carried address `Phi`.
- Added `test_negated_forward_guard_zero_fill_avoids_element_by_element_stores` to cover the frontend-visible `while (!(i >= C))` zero-fill spelling.
- Added `test_negated_forward_guard_strength_reduction_preserves_runtime` to keep the negated forward linear walk honest at runtime.
- Verified the new tests fail first against the pre-F2 matcher shape.
- Kept the implementation centralized in `matchForwardLoopGuard`:
  - normalize integer compare spelling
  - normalize `CondBr` polarity using the matched induction `Phi` backedge label
  - normalize a narrow `IEq(inner_cmp, 0)` / `INe(inner_cmp, 0)` wrapper family
- Left downstream consumers unchanged so zero-fill and linear-address recurrence continue to consume the same `ForwardLoopGuardMatch`.

Targeted red verification that ran before the matcher change:

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_branch_inverted_forward_guard_linear_gep_is_strength_reduced_into_address_phi O1OptimizationAsmTest.test_negated_forward_guard_zero_fill_avoids_element_by_element_stores O1OptimizationAsmTest.test_negated_forward_guard_strength_reduction_preserves_runtime'
```

Observed result:

- `FF.` with failures in the branch-inverted structural regression and the negated zero-fill regression

Targeted green verification that ran after the matcher change:

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_branch_inverted_forward_guard_linear_gep_is_strength_reduced_into_address_phi O1OptimizationAsmTest.test_negated_forward_guard_zero_fill_avoids_element_by_element_stores O1OptimizationAsmTest.test_negated_forward_guard_strength_reduction_preserves_runtime'
```

Observed result:

- `Ran 3 tests in 8.415s ... OK`

Guard-family regression sweep that ran after implementation:

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_zero_fill_loop_avoids_element_by_element_stores O1OptimizationAsmTest.test_zero_fill_loop_with_inclusive_bound_avoids_element_by_element_stores O1OptimizationAsmTest.test_negated_forward_guard_zero_fill_avoids_element_by_element_stores O1OptimizationAsmTest.test_linear_gep_is_strength_reduced_into_address_phi O1OptimizationAsmTest.test_commuted_compare_linear_gep_is_strength_reduced_into_address_phi O1OptimizationAsmTest.test_not_equal_guard_linear_gep_is_strength_reduced_into_address_phi O1OptimizationAsmTest.test_branch_inverted_forward_guard_linear_gep_is_strength_reduced_into_address_phi O1OptimizationAsmTest.test_commuted_compare_linear_gep_strength_reduction_preserves_runtime O1OptimizationAsmTest.test_not_equal_guard_strength_reduction_preserves_runtime O1OptimizationAsmTest.test_negated_forward_guard_strength_reduction_preserves_runtime O1OptimizationAsmTest.test_multi_address_linear_geps_are_strength_reduced_into_address_phis O1OptimizationAsmTest.test_layered_linear_geps_are_strength_reduced_into_address_phis'
```

Observed result:

- `Ran 12 tests in 45.471s ... OK`

Fresh sequential verification that closed F2:

```bash
rtk proxy bash -lc 'cd compiler && cmake --build build'
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_harness.py'
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py'
rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/functional/26_while_test1.sy --compiler-arg -O1 --max-failures 1'
```

Observed result:

- build: `[100%] Built target compiler`
- harness: `Ran 1 test in 0.783s ... OK`
- optimization suite: `Ran 81 tests in 365.447s ... OK`
- functional spot check: `summary: 1/1 passed`

Next handoff:

- `F3: Broader Invariant Bound Canonicalization`
- `F4: Broader Pure Invariant Motion`
- Keep Phase F constrained to one verifiable input-family broadening at a time and finish with a phase audit after the remaining high-value slices land

Record the fresh outputs, note the broadened branch-inverted / negated-guard family, and leave the next handoff aimed at broader invariant bounds or broader pure invariant motion depending on the final code boundary.
