# Phase E3 Invariant GEP Hoist And LSR Resweep Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Extend the current Phase E loop/scalar pipeline so invariant loop-local address setup can be hoisted and then immediately consumed by the linear-address recurrence rewrite in the same O1 run.

**Architecture:** Phase E1 and E2 broadened the existing linear address recurrence pass from zero-based `i += 1` loops to narrow constant-start and constant positive-step shapes. A remaining high-value gap is that the recurrence pass still misses loops whose effective base address is itself rebuilt inside the loop body as a pure invariant `GEP`. This slice keeps the change conservative: hoist only pure invariant `GEP(base, invariant)` instructions with the existing narrow LICM framework, then resweep linear-address reduction once after LICM so the newly hoisted base can be folded into the same O1 pipeline.

**Tech Stack:** C++17 compiler implementation, Python 3 unittest regression harness, HIR loop utilities in `compiler/src/opt/pass_manager.cpp`, docs in `reference/` and `docs/superpowers/plans/`.

---

## File Structure

- Modify: `compiler/src/opt/pass_manager.cpp`
- Modify: `compiler/tests/test_o1_optimizations.py`
- Modify: `reference/architecture/ARCHITECTURE.md`
- Modify: `reference/PHASE_E_PROGRESS.md`
- Modify: `docs/superpowers/plans/2026-05-14-phase-e3-invariant-gep-hoist-and-lsr-resweep.md`

### Task 1: Add the Red Structural Regression for Invariant Row-Base Address Setup

**Files:**
- Modify: `compiler/tests/test_o1_optimizations.py`
- Test: `compiler/tests/test_o1_optimizations.py`

- [x] **Step 1: Add a failing regression**

Create a hand-written HIR loop where:

- the loop induction already matches the current supported linear-walk family
- the effective base for the per-iteration address is rebuilt in the loop body as a pure invariant `GEP(base, invariant_index)`
- the actual element address is then formed as `GEP(row_base, i)`

and assert that after O1:

- the invariant row-base `GEP` is no longer left in the loop body
- the loop header contains the extra address `Phi` needed for linear recurrence
- the body no longer rebuilds the full `GEP(row_base, i)` from scratch

- [x] **Step 2: Run the targeted test and verify it fails**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.<new_invariant_gep_hoist_lsr_test>'
```

Expected: FAIL.

### Task 2: Hoist Invariant GEPs And Resweep Linear Address Reduction

**Files:**
- Modify: `compiler/src/opt/pass_manager.cpp`
- Test: `compiler/tests/test_o1_optimizations.py`

- [x] **Step 1: Broaden the narrow LICM shape**

Teach `hoistSimpleLoopInvariantComputations` to accept only the pure invariant pointer arithmetic form needed here: `GEP` with invariant operands.

- [x] **Step 2: Resweep linear address reduction after LICM**

Run `reduceLinearLoopGeps(func)` one more time after the narrow LICM pass so newly hoisted row-base addresses can be consumed in the same O1 pipeline.

- [x] **Step 3: Re-run the targeted test and verify it passes**

Run the new structural regression and the existing E1/E2 linear-walk regressions.

### Task 3: Verify Sequentially And Update The Phase E Handoff

**Files:**
- Modify: `reference/architecture/ARCHITECTURE.md`
- Modify: `reference/PHASE_E_PROGRESS.md`
- Modify: `docs/superpowers/plans/2026-05-14-phase-e3-invariant-gep-hoist-and-lsr-resweep.md`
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

- [x] **Step 2: Update docs for the next Phase E slice**

Record the exact outputs here and leave the next handoff aimed at the next highest-value generalization after invariant row-base hoist plus LSR resweep, likely broader compare canonicalization or broader pure loop-invariant address/scalar motion.

## Progress Log

- 2026-05-14: Added `test_invariant_row_base_gep_is_hoisted_and_then_strength_reduced`; the initial red run failed, confirming the current E1/E2 pipeline still missed the common “row-base invariant, element-index linear” composition.
- 2026-05-14: Broadened `isSimpleLoopInvariantInstr` so the narrow LICM pass now accepts pure invariant `GEP(base, invariant)` alongside the existing scalar invariant family.
- 2026-05-14: Re-ran `reduceLinearLoopGeps(func)` after the narrow LICM pass so newly hoisted invariant row-base addresses can feed the same O1 run’s linear recurrence rewrite.
- 2026-05-14: Root-cause debugging of the first E3 implementation found two concrete issues:
  - LICM was accidentally willing to hoist instructions whose operands were neither proven loop-external nor defined in the function.
  - LSR step recognition still assumed the positive step constant had to be materialized inside the loop body.
- 2026-05-14: Both issues were corrected by (1) requiring invariant operands to be either defined outside the loop, function parameters, or already hoisted, and (2) recognizing positive step constants by following their definitions instead of scanning only local body constant materializations.
- 2026-05-14: Targeted results:
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_invariant_row_base_gep_is_hoisted_and_then_strength_reduced'` -> `Ran 1 test ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_constant_step_linear_gep_is_strength_reduced_into_address_phi'` -> `Ran 1 test ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_nonzero_start_linear_gep_is_strength_reduced_into_address_phi'` -> `Ran 1 test ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_simple_invariant_body_add_is_hoisted_to_loop_preheader'` -> `Ran 1 test ... OK`
- 2026-05-14: Fresh sequential verification results:
  - `rtk proxy bash -lc 'cd compiler && cmake --build build'` -> `[100%] Built target compiler`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_harness.py'` -> `Ran 1 test ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py'` -> `Ran 69 tests ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/functional/26_while_test1.sy --compiler-arg -O1 --max-failures 1'` -> `summary: 1/1 passed`
- 2026-05-14: Next major handoff should move to broader compare canonicalization for linear walks, so the now-stronger E1/E2/E3 recurrence entry can consume more loop header forms without relying on one fixed compare/update spelling.
