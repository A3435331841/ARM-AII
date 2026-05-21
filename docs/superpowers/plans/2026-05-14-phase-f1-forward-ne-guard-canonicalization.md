# Phase F1 Forward `!=` Guard Canonicalization Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Broaden the shared forward-loop guard matcher so exact-trip forward `i != C` / `C != i` loops can enter the existing zero-fill and linear-address recurrence pipeline.

**Architecture:** Phase E4 already centralized a narrow family of forward constant-bound guards, and Phase E built multiple optimization consumers on top of that shared matcher. The next meaningful expansion is to keep the same centralized design but add one more conservative family: exact-trip forward `!=` guards, proved via constant init, constant positive step, constant bound, and divisibility. This keeps all existing consumers aligned instead of teaching each pass its own `!=` special case.

**Tech Stack:** C++17 compiler implementation, Python 3 unittest regression harness, shared loop utilities in `compiler/src/opt/pass_manager.cpp`, docs in `reference/` and `docs/superpowers/`.

---

## File Structure

- Modify: `compiler/src/opt/pass_manager.cpp`
- Modify: `compiler/tests/test_o1_optimizations.py`
- Modify: `reference/PHASE_F_PROGRESS.md`
- Modify: `reference/architecture/ARCHITECTURE.md`
- Modify: `docs/superpowers/plans/2026-05-14-phase-f1-forward-ne-guard-canonicalization.md`

### Task 1: Add The Red Regressions For Exact-Trip `!=` Guards

**Files:**
- Modify: `compiler/tests/test_o1_optimizations.py`
- Test: `compiler/tests/test_o1_optimizations.py`

- [x] **Step 1: Add a structural regression for a `!=`-guarded linear walk**

Create a hand-written HIR loop whose header guard is `phi != const_bound`, whose backedge update is `phi + const_step`, and assert O1 now introduces the expected carried address `Phi`.

- [x] **Step 2: Add a runtime regression for the exact-trip `!=` family**

Create a source-level or hand-written HIR regression showing the new guard family preserves the loop’s runtime behavior under O1.

- [x] **Step 3: Run the targeted tests and verify they fail**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_not_equal_guard_linear_gep_is_strength_reduced_into_address_phi O1OptimizationAsmTest.test_not_equal_guard_strength_reduction_preserves_runtime'
```

Expected: FAIL.

### Task 2: Extend The Shared Forward-Guard Matcher

**Files:**
- Modify: `compiler/src/opt/pass_manager.cpp`
- Test: `compiler/tests/test_o1_optimizations.py`

- [x] **Step 1: Recognize `phi != const_bound` and `const_bound != phi`**

Extend `matchForwardLoopGuard` so it can match the exact-trip `!=` family in addition to the existing ordered-compare family.

- [x] **Step 2: Prove the exact-trip forward walk conservatively**

Use the existing `Phi` incoming information and backedge `Add` update to require:

- constant init
- constant positive step
- constant bound
- `init < bound`
- `(bound - init) % step == 0`

- [x] **Step 3: Reuse the same normalized guard facts for downstream consumers**

Do not add new ad-hoc pass-specific `!=` handling; feed zero-fill and linear-address recurrence through the same shared `ForwardLoopGuardMatch`.

- [x] **Step 4: Re-run the targeted tests and verify they pass**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_not_equal_guard_linear_gep_is_strength_reduced_into_address_phi O1OptimizationAsmTest.test_not_equal_guard_strength_reduction_preserves_runtime'
```

Expected: all listed tests pass.

### Task 3: Verify Sequentially And Update The Phase F Handoff

**Files:**
- Modify: `reference/PHASE_F_PROGRESS.md`
- Modify: `reference/architecture/ARCHITECTURE.md`
- Modify: `docs/superpowers/plans/2026-05-14-phase-f1-forward-ne-guard-canonicalization.md`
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

- Added `test_not_equal_guard_linear_gep_is_strength_reduced_into_address_phi` to prove a header `i != C` exact-trip loop now introduces the carried address `Phi` that the old matcher would miss.
- Added `test_not_equal_guard_strength_reduction_preserves_runtime` to keep the runtime surface honest for the same exact-trip family.
- Broadened `matchForwardLoopGuard` instead of adding pass-local `!=` handling, so zero-fill and linear-address recurrence continue consuming the same normalized `ForwardLoopGuardMatch`.
- Kept the new `!=` entry conservative: constant init, constant positive step, constant bound, `init < bound`, and exact divisibility of `(bound - init)` by `step`.

Targeted red/green verification that ran during implementation:

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_not_equal_guard_linear_gep_is_strength_reduced_into_address_phi O1OptimizationAsmTest.test_not_equal_guard_strength_reduction_preserves_runtime'
```

Targeted guard-family regression sweep that ran after implementation:

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_zero_fill_loop_avoids_element_by_element_stores O1OptimizationAsmTest.test_zero_fill_loop_with_inclusive_bound_avoids_element_by_element_stores O1OptimizationAsmTest.test_linear_gep_is_strength_reduced_into_address_phi O1OptimizationAsmTest.test_commuted_compare_linear_gep_is_strength_reduced_into_address_phi O1OptimizationAsmTest.test_not_equal_guard_linear_gep_is_strength_reduced_into_address_phi O1OptimizationAsmTest.test_commuted_compare_linear_gep_strength_reduction_preserves_runtime O1OptimizationAsmTest.test_not_equal_guard_strength_reduction_preserves_runtime O1OptimizationAsmTest.test_multi_address_linear_geps_are_strength_reduced_into_address_phis O1OptimizationAsmTest.test_layered_linear_geps_are_strength_reduced_into_address_phis'
```

Fresh sequential verification that closed F1:

```bash
rtk proxy bash -lc 'cd compiler && cmake --build build'
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_harness.py'
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py'
rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/functional/26_while_test1.sy --compiler-arg -O1 --max-failures 1'
```

Observed result:

- build: `[100%] Built target compiler`
- harness: `Ran 1 test ... OK`
- optimization suite: `Ran 78 tests in 348.919s ... OK`
- functional spot check: `summary: 1/1 passed`

Next handoff:

- `F2: Branch-Inverted Forward Guard Canonicalization`
- Keep the change centralized in `matchForwardLoopGuard`
- Prefer adding failing regressions for both a direct inverted `CondBr` shape and the frontend-visible negated-guard spelling before touching implementation

Record the fresh outputs, note the broadened exact-trip `!=` guard family, and leave the next handoff aimed at branch-inverted forward guards.
