# Phase E1 Loop Canonicalization And Broader LSR Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Start the next major optimization stage by broadening the loop entry shape that later strength-reduction and LICM slices can safely consume, beginning with induction forms that do not start at zero but still follow a simple linear recurrence.

**Architecture:** Phase D finished the first conservative loop/scalar optimization layer, but its D5 address-strength-reduction rule is intentionally narrowed to zero-based induction because the surrounding loop canonicalization is still weak. The next high-value step is not to directly pile on more one-off rewrites, but to normalize a slightly broader loop shape and then re-expand the address-recurrence optimization on top of that stronger foundation. Keep the slice conservative: cover one broader induction family end-to-end and lock it with runtime regressions before attempting larger loop-generalization work.

**Tech Stack:** C++17 compiler implementation, Python 3 unittest regression harness, HIR/loop utilities in `compiler/src/opt/pass_manager.cpp`, docs in `reference/` and `docs/superpowers/plans/`.

---

## File Structure

- Modify: `compiler/src/opt/pass_manager.cpp`
- Modify: `compiler/tests/test_o1_optimizations.py`
- Modify: `reference/architecture/ARCHITECTURE.md`
- Modify: `reference/PHASE_D_PROGRESS.md`
- Modify: `docs/superpowers/plans/2026-05-14-phase-e1-loop-canonicalization-and-broader-lsr.md`

### Task 1: Add the Red Runtime Test for Non-Zero Linear Walk Canonicalization

**Files:**
- Modify: `compiler/tests/test_o1_optimizations.py`
- Test: `compiler/tests/test_o1_optimizations.py`

- [x] **Step 1: Add a failing regression**

Create a source-level or hand-written HIR case where:

- the loop induction starts from a non-zero constant
- the step is still `+1`
- the loop body still performs a simple linear array walk

and assert the optimized program preserves runtime semantics while no longer rebuilding the full address from scratch every iteration.

- [x] **Step 2: Run the targeted test and verify it fails**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.<new_nonzero_linear_walk_test>'
```

Expected: FAIL.

### Task 2: Canonicalize The Broader Induction Shape

**Files:**
- Modify: `compiler/src/opt/pass_manager.cpp`
- Test: `compiler/tests/test_o1_optimizations.py`

- [x] **Step 1: Normalize the supported loop entry**

Teach the O1 path to recognize the narrow “constant non-zero start, `+1` step, simple compare bound” loop family and derive the correct starting carried address for that family.

- [x] **Step 2: Re-enable broader linear address recurrence**

Extend the current D5 address-phi rewrite so it can safely consume that newly normalized induction shape without regressing the existing zero-based path.

- [x] **Step 3: Re-run targeted tests and verify they pass**

Run the new non-zero-start regression and the existing zero-based D5 regressions.

### Task 3: Verify Sequentially And Update The New Stage Handoff

**Files:**
- Modify: `reference/architecture/ARCHITECTURE.md`
- Modify: `reference/PHASE_D_PROGRESS.md`
- Modify: `docs/superpowers/plans/2026-05-14-phase-e1-loop-canonicalization-and-broader-lsr.md`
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

Record the exact outputs here and leave the next handoff aimed at the next highest-value generalization after non-zero linear induction normalization, likely broader LICM or broader compare/induction canonicalization.

## Progress Log

- 2026-05-14: Added `test_nonzero_start_linear_gep_is_strength_reduced_into_address_phi` and verified the initial red run failed, confirming the D5 path still excluded supported constant non-zero start loops after the earlier safety narrowing.
- 2026-05-14: Broadened `reduceLinearLoopGeps(func)` so it now accepts explicit constant non-zero starts, materializes the correct carried start address in the preheader, and preserves the existing zero-start path.
- 2026-05-14: Continued the same Phase E push with a second substantial slice, adding `test_constant_step_linear_gep_is_strength_reduced_into_address_phi` plus `test_linear_gep_strength_reduction_preserves_constant_step_loop`, and broadening the same recurrence rewrite to explicit positive constant steps.
- 2026-05-14: During full verification, two temporary `Text file busy` errors were observed when `cmake --build build` and the Python O1 test suite were executed in parallel against the same `compiler/build/compiler` binary. This was verified to be a verification-mode conflict rather than an implementation regression; the recorded fresh status below comes from sequential verification.
- 2026-05-14: Targeted results:
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_nonzero_start_linear_gep_is_strength_reduced_into_address_phi'` -> `Ran 1 test ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_linear_gep_is_strength_reduced_into_address_phi'` -> `Ran 1 test ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_linear_gep_strength_reduction_preserves_nonzero_loop_start'` -> `Ran 1 test ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_constant_step_linear_gep_is_strength_reduced_into_address_phi'` -> `Ran 1 test ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_linear_gep_strength_reduction_preserves_constant_step_loop'` -> `Ran 1 test ... OK`
- 2026-05-14: Fresh sequential verification results:
  - `rtk proxy bash -lc 'cd compiler && cmake --build build'` -> `[100%] Built target compiler`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_harness.py'` -> `Ran 1 test ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py'` -> `Ran 68 tests ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/functional/26_while_test1.sy --compiler-arg -O1 --max-failures 1'` -> `summary: 1/1 passed`
- 2026-05-14: Next major handoff is now recorded in `docs/superpowers/plans/2026-05-14-phase-e3-invariant-gep-hoist-and-lsr-resweep.md`, aimed at letting narrow LICM and LSR cooperate on invariant row-base address setup in the same O1 run.
