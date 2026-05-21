# Phase E6 Layered Address Recurrences Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Broaden the current linear-address recurrence rewrite so one supported loop can carry small layered address families, not just independent `GEP(base_k, induction)` roots.

**Architecture:** Phase E5 already lets one induction drive several independent root address streams. The next meaningful expansion is to preserve that narrow framework but allow a supported stream to feed another carried address through `GEP(parent_candidate, invariant_offset)`. The implementation should stay local to `reduceLinearLoopGeps`: collect root candidates first, then accept dependent candidates whose parent is already supported, materialize preheader starts from the parent start address, and give each dependent stream its own header `Phi` plus latch update.

**Tech Stack:** C++17 compiler implementation, Python 3 unittest regression harness, HIR loop utilities in `compiler/src/opt/pass_manager.cpp`, docs in `reference/` and `docs/superpowers/`.

---

## File Structure

- Modify: `compiler/src/opt/pass_manager.cpp`
- Modify: `compiler/tests/test_o1_optimizations.py`
- Modify: `reference/architecture/ARCHITECTURE.md`
- Modify: `reference/PHASE_E_PROGRESS.md`
- Modify: `docs/superpowers/plans/2026-05-14-phase-e6-layered-address-recurrences.md`

### Task 1: Add The Red Regressions For Layered Address Walks

**Files:**
- Modify: `compiler/tests/test_o1_optimizations.py`
- Test: `compiler/tests/test_o1_optimizations.py`

- [x] **Step 1: Add a structural regression for a dependent address stream**

Create a hand-written HIR loop where the body builds:

- one root `GEP(base, induction_like_index)`
- one dependent `GEP(root_gep, invariant_offset)`

and assert O1 inserts one extra address `Phi` for the dependent stream while removing both body-local `GEP` rebuilds.

- [x] **Step 2: Add a runtime regression for layered carried addresses**

Create a hand-written HIR loop, run it through `runO1`, lower it to ARM, execute it under `qemu-aarch64`, and assert the optimized code preserves the expected stores for the dependent column-offset address.

- [x] **Step 3: Run the targeted tests and verify they fail**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_layered_linear_geps_are_strength_reduced_into_address_phis O1OptimizationAsmTest.test_layered_linear_gep_strength_reduction_preserves_runtime'
```

Expected: FAIL.

### Task 2: Broaden The Recurrence Rewrite To Layered Candidates

**Files:**
- Modify: `compiler/src/opt/pass_manager.cpp`
- Test: `compiler/tests/test_o1_optimizations.py`

- [x] **Step 1: Keep the existing root-candidate collection intact**

Retain the current supported roots:

- `GEP(preheader_base, induction)`

so the E5 independent-stream behavior stays stable.

- [x] **Step 2: Accept dependent `GEP(parent_candidate, invariant_offset)` streams**

Extend `reduceLinearLoopGeps` so it can collect dependent candidates in body order when:

- the parent `GEP` is already a supported carried candidate
- the offset register is visible from the preheader

- [x] **Step 3: Materialize carried addresses for both roots and dependents**

For each supported candidate:

- compute the correct preheader start address
- insert one address `Phi`
- insert one stepped latch `GEP`
- rewrite all users of the original body-local `GEP`

- [x] **Step 4: Re-run the targeted tests and verify they pass**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_layered_linear_geps_are_strength_reduced_into_address_phis O1OptimizationAsmTest.test_layered_linear_gep_strength_reduction_preserves_runtime'
```

Expected: all listed tests pass.

### Task 3: Verify Sequentially And Update The Phase E Handoff

**Files:**
- Modify: `reference/architecture/ARCHITECTURE.md`
- Modify: `reference/PHASE_E_PROGRESS.md`
- Modify: `docs/superpowers/plans/2026-05-14-phase-e6-layered-address-recurrences.md`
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

Record the fresh outputs, note the broadened layered-address boundary, and leave the next handoff aimed at the next larger Phase E chunk after layered recurrence.

## Progress Log

- 2026-05-14: Added `test_layered_linear_geps_are_strength_reduced_into_address_phis` and `test_layered_linear_gep_strength_reduction_preserves_runtime`; the initial red run failed structurally, showing the root linear stream could already be carried while the dependent `GEP(parent_candidate, invariant_offset)` stream still remained in the loop body.
- 2026-05-14: Broadened `reduceLinearLoopGeps` so candidate collection now keeps the existing E5 root-stream behavior and additionally accepts dependent candidates whose parent stream is already supported and whose offset register is preheader-visible.
- 2026-05-14: The implementation now materializes one carried address for each dependent stream as well, by building its preheader start address from the parent start address, inserting a dedicated header `Phi`, and advancing it with the same recognized latch step.
- 2026-05-14: Targeted results:
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_layered_linear_geps_are_strength_reduced_into_address_phis O1OptimizationAsmTest.test_layered_linear_gep_strength_reduction_preserves_runtime'` -> `Ran 2 tests ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_linear_gep_is_strength_reduced_into_address_phi O1OptimizationAsmTest.test_nonzero_start_linear_gep_is_strength_reduced_into_address_phi O1OptimizationAsmTest.test_constant_step_linear_gep_is_strength_reduced_into_address_phi O1OptimizationAsmTest.test_invariant_row_base_gep_is_hoisted_and_then_strength_reduced O1OptimizationAsmTest.test_multi_address_linear_geps_are_strength_reduced_into_address_phis O1OptimizationAsmTest.test_layered_linear_geps_are_strength_reduced_into_address_phis O1OptimizationAsmTest.test_linear_gep_strength_reduction_preserves_constant_step_loop O1OptimizationAsmTest.test_commuted_compare_linear_gep_strength_reduction_preserves_runtime O1OptimizationAsmTest.test_multi_address_linear_gep_strength_reduction_preserves_runtime O1OptimizationAsmTest.test_layered_linear_gep_strength_reduction_preserves_runtime'` -> `Ran 10 tests ... OK`
- 2026-05-14: Fresh sequential verification results:
  - `rtk proxy bash -lc 'cd compiler && cmake --build build'` -> `[100%] Built target compiler`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_harness.py'` -> `Ran 1 test ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py'` -> `Ran 76 tests in 344.923s ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/functional/26_while_test1.sy --compiler-arg -O1 --max-failures 1'` -> `summary: 1/1 passed`
- 2026-05-14: `Phase E` is now complete through `E6` and should be treated as closed; the next major handoff should move up one level to `Phase F`, starting from broader forward-loop guard canonicalization rather than continuing to split more `Phase E` micro-slices.
