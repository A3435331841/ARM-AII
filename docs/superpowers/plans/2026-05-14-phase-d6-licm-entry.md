# Phase D6 LICM Entry Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Continue Phase D by hoisting the simplest loop-invariant computations out of supported loops, starting with values that are obviously invariant across the current narrow loop shapes and still re-materialized inside the body.

**Architecture:** Phase D4 and D5 already hoisted loop-invariant base-address setup and reduced linear address recurrence. The next natural step is a narrow LICM entry slice: identify body-local computations whose operands are all invariant with respect to the current supported loop and move them to the loop predecessor. Keep the scope very tight and avoid speculative motion across side effects or memory operations; this is only the first safe invariant-hoisting step.

**Tech Stack:** C++17 compiler implementation, Python 3 unittest regression harness, HIR/loop utilities in `compiler/src/opt/pass_manager.cpp`, docs in `reference/` and `docs/superpowers/plans/`.

---

## File Structure

- Modify: `compiler/src/opt/pass_manager.cpp`
- Modify: `compiler/tests/test_o1_optimizations.py`
- Modify: `reference/architecture/ARCHITECTURE.md`
- Modify: `docs/superpowers/plans/2026-05-14-phase-d6-licm-entry.md`

### Task 1: Add the Red Test for Hoisting a Simple Invariant

**Files:**
- Modify: `compiler/tests/test_o1_optimizations.py`
- Test: `compiler/tests/test_o1_optimizations.py`

- [ ] **Step 1: Add a failing regression**
- [x] **Step 1: Add a failing regression**

Create a supported loop shape where the body recomputes a simple invariant scalar expression every iteration even though its operands are loop-invariant, and assert that O1 should no longer leave that computation in the loop body.

- [ ] **Step 2: Run the targeted test and verify it fails**
- [x] **Step 2: Run the targeted test and verify it fails**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.<new_simple_licm_test>'
```

Expected: FAIL.

### Task 2: Implement The Narrowest LICM Slice

**Files:**
- Modify: `compiler/src/opt/pass_manager.cpp`
- Test: `compiler/tests/test_o1_optimizations.py`

- [ ] **Step 1: Hoist the simplest invariant expression**
- [x] **Step 1: Hoist the simplest invariant expression**

Implement the smallest safe invariant-hoisting rule for the currently supported loop shapes.

- [ ] **Step 2: Re-run the targeted test and verify it passes**
- [x] **Step 2: Re-run the targeted test and verify it passes**

Run the new targeted LICM regression and confirm the invariant computation has moved out of the loop body.

### Task 3: Verify Sequentially And Leave The Next Handoff

**Files:**
- Modify: `reference/architecture/ARCHITECTURE.md`
- Modify: `docs/superpowers/plans/2026-05-14-phase-d6-licm-entry.md`
- Test: `compiler/tests/test_o1_harness.py`
- Test: `compiler/tests/test_o1_optimizations.py`
- Test: `compiler/tests/run_cases.py`

- [ ] **Step 1: Run sequential verification**
- [x] **Step 1: Run sequential verification**

Run:

```bash
rtk proxy bash -lc 'cd compiler && cmake --build build'
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_harness.py'
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py'
rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/functional/26_while_test1.sy --compiler-arg -O1 --max-failures 1'
```

Expected: all commands exit 0.

- [ ] **Step 2: Update docs for the next D slice**
- [x] **Step 2: Update docs for the next D slice**

Record the exact outputs here and leave the next handoff aimed at the next highest-value scalar/loop optimization after the first LICM slice.

## Progress Log

- 2026-05-14: Added `test_simple_invariant_body_add_is_hoisted_to_loop_preheader`; the red run failed, confirming that after D4/D5 the O1 path still left a simple loop-invariant scalar expression inside the loop body.
- 2026-05-14: Implemented a narrow `hoistSimpleLoopInvariantComputations(func)` pass that hoists only simple pure scalar instructions (`Add`/`Sub`/`Mul`/integer compares/`Copy`) when all operands are loop-invariant with respect to the currently supported reducible loop shapes.
- 2026-05-14: While finishing D6 and auditing the whole Phase D surface, a real D5 correctness bug was found: linear-address strength reduction was incorrectly assuming a zero-based induction start. The pass was narrowed so it only fires for the currently verified `i = 0; i < N; i = i + 1` style shape, and a runtime regression `test_linear_gep_strength_reduction_preserves_nonzero_loop_start` was added to lock that boundary in.
- 2026-05-14: The first D6 version also exposed an interaction bug with the D3 zero-fill idiom: after `MemZero` recognition but before unreachable-loop pruning, the new LICM pass could still walk the now-dead loop skeleton and get stuck. The pass ordering was corrected so unreachable CFG cleanup runs before the D6 hoist.
- 2026-05-14: A pre-existing immediate-increment asm regression test was tightened to assert the intended property more precisely: no materialization of `1` inside the loop body, rather than forbidding a legal loop-external hoist of that constant.
- 2026-05-14: Targeted results:
  - `rtk proxy bash -lc 'cd compiler && python3 -m unittest tests.test_o1_optimizations.O1OptimizationAsmTest.test_simple_invariant_body_add_is_hoisted_to_loop_preheader'` -> `Ran 1 test ... OK`
  - `rtk proxy bash -lc 'cd compiler && cmake --build build && python3 -m unittest tests.test_o1_optimizations.O1OptimizationAsmTest.test_zero_fill_loop_avoids_element_by_element_stores'` -> `[100%] Built target compiler`, `Ran 1 test ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 -m unittest tests.test_o1_optimizations.O1OptimizationAsmTest.test_linear_gep_strength_reduction_preserves_nonzero_loop_start'` -> `Ran 1 test ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 -m unittest tests.test_o1_optimizations.O1OptimizationAsmTest.test_immediate_increment_does_not_materialize_one'` -> `Ran 1 test ... OK`
- 2026-05-14: Fresh sequential verification results:
  - `rtk proxy bash -lc 'cd compiler && cmake --build build'` -> `[100%] Built target compiler`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_harness.py'` -> `Ran 1 test ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py'` -> `Ran 65 tests ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/functional/26_while_test1.sy --compiler-arg -O1 --max-failures 1'` -> `summary: 1/1 passed`
