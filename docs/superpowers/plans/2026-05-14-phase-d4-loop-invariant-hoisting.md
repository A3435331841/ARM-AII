# Phase D4 Loop-Invariant Hoisting Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Continue Phase D by hoisting the simplest loop-invariant computations out of cleaned-up loops, starting with invariant `GlobalAddr` / base-address setup that is currently still re-materialized inside loop bodies.

**Architecture:** Phase D3 gave the compiler cleaner loops and the first real loop idiom. The next profitable step is not full LICM, but a narrow invariant-hoisting slice: move obviously loop-invariant setup work such as `GlobalAddr` out of loop bodies and into the preheader-like predecessor before the loop header. This should reduce repeated body work and create a cleaner entry point for broader LICM later.

**Tech Stack:** C++17 compiler implementation, Python 3 unittest regression harness, HIR/CFG utilities in `compiler/src/opt/pass_manager.cpp`, docs in `reference/` and `docs/superpowers/plans/`.

---

## File Structure

- Modify: `compiler/src/opt/pass_manager.cpp`
- Modify: `compiler/tests/test_o1_optimizations.py`
- Modify: `reference/architecture/ARCHITECTURE.md`
- Modify: `docs/superpowers/plans/2026-05-14-phase-d4-loop-invariant-hoisting.md`

### Task 1: Add the Red Test for Loop-Invariant GlobalAddr Hoisting

**Files:**
- Modify: `compiler/tests/test_o1_optimizations.py`
- Test: `compiler/tests/test_o1_optimizations.py`

- [x] **Step 1: Add a failing regression**

Create a hand-written HIR loop where:

- the loop header/body/latch shape is already covered by current Phase C/D logic
- the body contains a `GlobalAddr` feeding a `GEP`
- the `GlobalAddr` value is loop-invariant and should be materialized outside the loop

The test should assert that `runO1(mod)` no longer leaves the `GlobalAddr` inside the loop body.

- [x] **Step 2: Run the targeted test and verify it fails**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.<new_globaladdr_hoist_test>'
```

Expected: FAIL.

### Task 2: Implement Narrow Invariant Hoisting

**Files:**
- Modify: `compiler/src/opt/pass_manager.cpp`
- Test: `compiler/tests/test_o1_optimizations.py`

- [x] **Step 1: Hoist the simplest invariant setup**

Teach the O1 path to move obviously loop-invariant `GlobalAddr` setup out of supported loop bodies into the predecessor that seeds the loop header.

- [x] **Step 2: Re-run the targeted test and verify it passes**

Run the new targeted test and confirm the invariant address setup has moved out of the loop body.

### Task 3: Verify Sequentially And Leave The Next Handoff

**Files:**
- Modify: `reference/architecture/ARCHITECTURE.md`
- Modify: `docs/superpowers/plans/2026-05-14-phase-d4-loop-invariant-hoisting.md`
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

- [x] **Step 2: Update docs for the next D slice**

Record the exact outputs here and leave the next handoff aimed at the next most valuable loop/scalar optimization after narrow invariant hoisting.

## Progress Log

- 2026-05-14: Added `test_loop_invariant_globaladdr_is_hoisted_out_of_loop`; this exposed a real D4 gap, because `runO1` still left a loop-invariant `GlobalAddr` inside the loop body even after the earlier SSA/CFG cleanup work.
- 2026-05-14: Implemented a narrow `hoistLoopInvariantGlobalAddrs(func)` pass that lifts `GlobalAddr` setup from supported loop bodies into the predecessor feeding the loop header.
- 2026-05-14: While landing D4, the zero-fill idiom recognizer briefly regressed because it still assumed the `GlobalAddr` lived in the loop body; it was updated to also recognize the hoisted preheader form so `MemZero` / `memset` recognition and invariant hoisting compose cleanly.
- 2026-05-14: Targeted result:
  - `rtk proxy bash -lc 'cd compiler && cmake --build build && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_loop_invariant_globaladdr_is_hoisted_out_of_loop'` -> `Ran 1 test ... OK`
- 2026-05-14: Fresh sequential verification results:
  - `rtk proxy bash -lc 'cd compiler && cmake --build build'` -> `[100%] Built target compiler`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_harness.py'` -> `Ran 1 test ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py'` -> `Ran 62 tests ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/functional/26_while_test1.sy --compiler-arg -O1 --max-failures 1'` -> `summary: 1/1 passed`
