# Phase I4 Matrix Address Recurrence Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Reduce matrix-family O1 overhead by promoting read-only array-parameter bases to SSA and teaching linear GEP recurrence to factor row-major invariant offsets.

**Architecture:** Keep the change inside the current HIR optimizer. First, synthesize one SSA load for read-only array parameter slots and replace repeated loop-local loads. Second, extend `reduceLinearLoopGeps` to accept flattened affine indices of the form `invariant + current_index`, allowing inner loops to become row-base + address-phi recurrences.

**Tech Stack:** C++17 HIR optimizer in `compiler/src/opt/pass_manager.cpp`, Python unittest harness in `compiler/tests/test_o1_optimizations.py`, functional runner in `compiler/tests/run_cases.py`, benchmark harness in `compiler/tests/bench_cases.py`.

---

### Task 1: Lock the matrix-address block with failing tests

**Files:**
- Modify: `compiler/tests/test_o1_optimizations.py`

- [x] **Step 1: Add read-only array-param base promotion red test**

Create an analysis test where a function repeatedly indexes an array parameter in a loop. Expect O1 to materialize the parameter base once and remove repeated `Load` from the parameter slot inside the loop body.

- [x] **Step 2: Add affine flattened-index recurrence red test**

Create an analysis test for inner-loop addressing shaped like `base[row * stride + col]`. Expect O1 to remove the original flattened `GEP(base, add(mul(row,stride), col))`.

- [x] **Step 3: Add nested runtime preservation test**

Add a small source-level transpose-style regression that exercises both array-parameter base reuse and flattened row-major addressing.

### Task 2: Implement the optimization block

**Files:**
- Modify: `compiler/src/opt/pass_manager.cpp`

- [x] **Step 1: Promote read-only array-parameter loads**

Recognize parameter allocas whose non-entry uses are array-typed loads only. Insert one entry load and replace later loads with that SSA pointer value.

- [x] **Step 2: Factor affine invariant offsets in `reduceLinearLoopGeps`**

Extend root candidate matching so `GEP(base, invariant + current_index)` is treated like a row-base plus linear inner recurrence when the invariant part is preheader-available.

- [x] **Step 3: Preserve existing narrow cases**

Keep current direct-index and layered-GEP tests green; do not regress single-layer linear recurrence.

### Task 3: Verify and record

**Files:**
- Modify: `reference/PHASE_I_PROGRESS.md`

- [x] **Step 1: Run targeted matrix-block tests**

Run the new tests together with the existing linear-GEP and recent O1 regression slice.

- [x] **Step 2: Re-run functionality**

Run both `functional` and `h_functional` under `-O1`.

- [x] **Step 3: Re-check representative family cases**

Observed representative quick direction after the first matrix slice:

- `01_mm1`: about `54605.843 ms -> 44642.361 ms`
- `transpose0`: about `19089.174 ms -> 11854.358 ms`
- `sl1`: about `40031.520 ms -> 28945.390 ms`

Residual risk:

- This is only the first matrix-family slice; the largest families are still far from `O2/O3`.
- A compile-time regression on `15_graph_coloring.sy` was caught during rollout and fixed by guarding the loop-GEP recurrence pass away from call-containing functions.

Re-run at least:

- `optimization_scheduling1/2/3`
- one matrix-family quick sample set such as `01_mm1`, `transpose0`, `sl1`

and compare the direction of change before broadening further.
