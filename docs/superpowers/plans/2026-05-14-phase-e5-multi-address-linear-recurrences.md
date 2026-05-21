# Phase E5 Multi-Address Linear Recurrences Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Broaden the current linear-address recurrence rewrite so one supported loop can carry several independent `GEP(base_k, induction)` recurrences under the same induction instead of giving up after the first useful address.

**Architecture:** Phase E4 already unified the supported forward-loop guard family, and Phase E3 already lets invariant row bases feed the recurrence pass. The next meaningful expansion is to keep the current narrow loop shape but lift the one-address restriction: collect multiple independent linear address candidates that share the same induction and step, create one address `Phi` per candidate, and rewrite the loop body to advance each carried address in lockstep.

**Tech Stack:** C++17 compiler implementation, Python 3 unittest regression harness, HIR loop utilities in `compiler/src/opt/pass_manager.cpp`, docs in `reference/` and `docs/superpowers/`.

---

## File Structure

- Modify: `compiler/src/opt/pass_manager.cpp`
- Modify: `compiler/tests/test_o1_optimizations.py`
- Modify: `reference/architecture/ARCHITECTURE.md`
- Modify: `reference/PHASE_E_PROGRESS.md`
- Modify: `docs/superpowers/plans/2026-05-14-phase-e5-multi-address-linear-recurrences.md`

### Task 1: Add The Red Regressions For Multi-Address Linear Walks

**Files:**
- Modify: `compiler/tests/test_o1_optimizations.py`
- Test: `compiler/tests/test_o1_optimizations.py`

- [x] **Step 1: Add a structural regression with two independent address streams**

Create a hand-written HIR loop where the same induction drives two independent `GEP(base_k, induction)` addresses and assert O1 inserts one extra address `Phi` per stream while removing both original body-local linear `GEP` rebuilds.

- [x] **Step 2: Add a runtime regression for lockstep multi-array updates**

Create a source-level loop that updates two arrays in the same constant-step walk and assert optimized execution preserves both arrays’ contents.

- [x] **Step 3: Run the targeted tests and verify they fail**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_multi_address_linear_geps_are_strength_reduced_into_address_phis O1OptimizationAsmTest.test_multi_address_linear_gep_strength_reduction_preserves_runtime'
```

Expected: FAIL.

### Task 2: Broaden The Recurrence Rewrite To Several Addresses

**Files:**
- Modify: `compiler/src/opt/pass_manager.cpp`
- Test: `compiler/tests/test_o1_optimizations.py`

- [x] **Step 1: Collect all supported linear address candidates in the loop body**

Update `reduceLinearLoopGeps` so it does not reject the loop after the first `GEP(base_k, induction)` candidate, but instead records all supported independent candidates that share the same induction and step.

- [x] **Step 2: Materialize one carried address per candidate**

For each collected candidate, build the correct preheader start address, insert one address `Phi` in the header, insert one stepped address update before the loop backedge, and redirect users of the original body-local `GEP`.

- [x] **Step 3: Re-run the targeted tests and verify they pass**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_multi_address_linear_geps_are_strength_reduced_into_address_phis O1OptimizationAsmTest.test_multi_address_linear_gep_strength_reduction_preserves_runtime'
```

Expected: all listed tests pass.

### Task 3: Verify Sequentially And Update The Phase E Handoff

**Files:**
- Modify: `reference/architecture/ARCHITECTURE.md`
- Modify: `reference/PHASE_E_PROGRESS.md`
- Modify: `docs/superpowers/plans/2026-05-14-phase-e5-multi-address-linear-recurrences.md`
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

Record the fresh outputs, note the broadened multi-address recurrence boundary, and leave the next handoff aimed at the next broader Phase E chunk after multi-address recurrence, now chosen as layered row-base/column-base address recurrences.

## Progress Log

- 2026-05-14: Added `test_multi_address_linear_geps_are_strength_reduced_into_address_phis` and `test_multi_address_linear_gep_strength_reduction_preserves_runtime`; the initial red run failed structurally, confirming the current recurrence pass still abandoned loops after the first linear address stream.
- 2026-05-14: Broadened `reduceLinearLoopGeps` so one supported loop can now collect multiple independent `GEP(base_k, induction)` candidates, build one carried address per candidate, and rewrite all of them in the same loop body.
- 2026-05-14: The first implementation exposed a real backend correctness bug: the new pointer-like `Phi -> Copy` paths were being copied through the 32-bit scalar `Copy` codegen path, truncating address high bits and crashing the runtime regression under `qemu`.
- 2026-05-14: Fixed that backend issue by teaching `lir/codegen.cpp` to recognize pointer-like vregs and lower their `Copy` operations through 64-bit load/store moves.
- 2026-05-14: Targeted results:
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_multi_address_linear_geps_are_strength_reduced_into_address_phis O1OptimizationAsmTest.test_multi_address_linear_gep_strength_reduction_preserves_runtime'` -> `Ran 2 tests ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_linear_gep_is_strength_reduced_into_address_phi O1OptimizationAsmTest.test_nonzero_start_linear_gep_is_strength_reduced_into_address_phi O1OptimizationAsmTest.test_constant_step_linear_gep_is_strength_reduced_into_address_phi O1OptimizationAsmTest.test_commuted_compare_linear_gep_is_strength_reduced_into_address_phi O1OptimizationAsmTest.test_invariant_row_base_gep_is_hoisted_and_then_strength_reduced O1OptimizationAsmTest.test_multi_address_linear_geps_are_strength_reduced_into_address_phis O1OptimizationAsmTest.test_linear_gep_strength_reduction_preserves_constant_step_loop O1OptimizationAsmTest.test_commuted_compare_linear_gep_strength_reduction_preserves_runtime O1OptimizationAsmTest.test_multi_address_linear_gep_strength_reduction_preserves_runtime'` -> `Ran 9 tests ... OK`
- 2026-05-14: Fresh sequential verification results:
  - `rtk proxy bash -lc 'cd compiler && cmake --build build'` -> `[100%] Built target compiler`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_harness.py'` -> `Ran 1 test ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py'` -> `Ran 74 tests in 326.442s ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/functional/26_while_test1.sy --compiler-arg -O1 --max-failures 1'` -> `summary: 1/1 passed`
- 2026-05-14: Next major Phase E handoff is now narrowed to layered address recurrence, so the now-broader induction/guard/multi-address foundation can start covering row-base/column-base style dependent address families instead of only independent streams.
