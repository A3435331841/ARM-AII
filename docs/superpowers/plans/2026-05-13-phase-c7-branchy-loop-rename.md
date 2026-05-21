# Phase C7 Branchy Loop Rename Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Extend the current Phase C loop-aware rename foothold to handle realistic branch-driven loop shapes: a single-header/single-latch loop whose body can branch directly to the shared exit block and can also perform path-sensitive carried-value updates before reconverging at the latch.

**Architecture:** Keep the loop discipline conservative. Preserve the current requirements of one header, one latch, one shared exit block, and one carried scalar alloca candidate, but allow non-latch blocks inside the loop body to branch directly to that shared exit block and allow path-sensitive current-value updates that reconverge at the latch through an internal `Phi`. This stage stops assuming that every in-loop path must flow linearly to the latch, while still refusing multiple exit blocks or multiple latches.

**Tech Stack:** C++17 compiler implementation, Python 3 unittest regression harness, HIR/SSA utilities in `compiler/src/opt/pass_manager.cpp`, Phase C progress docs in `reference/` and `docs/superpowers/plans/`.

---

## File Structure

- Modify: `compiler/src/opt/pass_manager.cpp`
- Modify: `compiler/tests/test_o1_optimizations.py`
- Modify: `reference/PHASE_C_PROGRESS.md`
- Modify: `docs/superpowers/plans/2026-05-13-phase-c7-branchy-loop-rename.md`

### Task 1: Add the Red Test for an In-Loop Exit Branch

**Files:**
- Modify: `compiler/tests/test_o1_optimizations.py`
- Test: `compiler/tests/test_o1_optimizations.py`

- [x] **Step 1: Add a failing analysis regression test**

Create a reducible loop HIR with:

- `entry -> header`
- `header(cond_loop) -> body | exit`
- `body(cond_inner) -> latch | exit`
- `latch -> header`

The carried scalar local should be read in `header` and `body`, and be updated only once in `latch`.

The test should assert that `previewMem2RegForTesting(func)` inserts a header `Phi` and removes the candidate’s `Alloca/Load/Store` traffic across the supported shape.

- [x] **Step 2: Run the targeted test and verify it fails**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_preview_mem2reg_promotes_loop_with_body_exit_branch'
```

Expected: FAIL, proving the then-current C6 shape still assumed every in-loop path flowed to the latch.

### Task 2: Generalize the Loop Rename Walk Across an Internal Exit Branch

**Files:**
- Modify: `compiler/src/opt/pass_manager.cpp`
- Test: `compiler/tests/test_o1_optimizations.py`

- [x] **Step 1: Extend the body-region model**

Generalize the current loop-body region walk so it can accept a body block that branches either to the single latch or to the shared exit block, provided:

- there is still only one latch
- there is still only one exit edge from the header
- the candidate scalar is updated only in the latch

- [x] **Step 2: Keep conservative guards**

Still bail out on:

- multiple latches
- multiple distinct exit blocks
- candidate stores outside `preheader` or `latch`
- irreducible loops
- path-sensitive candidate merges that would require a second `Phi` inside the loop body

- [x] **Step 3: Re-run the targeted test and verify it passes**

Run the targeted preview test and confirm the internal body-exit branch no longer falls back to stack traffic.

### Task 3: Mirror the Behavior in Production O1

**Files:**
- Modify: `compiler/tests/test_o1_optimizations.py`
- Test: `compiler/tests/test_o1_optimizations.py`

- [x] **Step 1: Add a `runO1` structural regression**

Mirror the preview test with a production-path assertion on `PassManager::runO1(mod)`:

- header still starts with `Phi`
- no candidate `Load/Store` remains in the supported shape

- [x] **Step 2: Run the targeted production-path test**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_run_o1_promotes_loop_with_body_exit_branch'
```

Expected: PASS.

### Task 4: Verify Sequentially and Create the Next Handoff

**Files:**
- Modify: `reference/PHASE_C_PROGRESS.md`
- Modify: `docs/superpowers/plans/2026-05-13-phase-c7-branchy-loop-rename.md`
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

- [x] **Step 2: Record outputs and write the next handoff plan**

Update `PHASE_C_PROGRESS.md`, record the exact outputs here, and immediately leave the next-stage handoff plan at the end of the slice.

## Progress Log

- 2026-05-13: Retargeted this slice from a vague “branchy body” description to a concrete unsupported shape: a loop body block that can branch either to the single latch or directly to the shared exit block.
- 2026-05-13: Red run:
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_preview_mem2reg_promotes_loop_with_body_exit_branch'` -> `FAILED (failures=1)`
- 2026-05-13: Relaxed the C6 loop helper so the loop body can branch to the shared `exit` block, while still enforcing:
  - one latch
  - one shared exit block
  - candidate stores only in `preheader` or `latch`
  - no path-sensitive candidate merge inside the loop body
- 2026-05-13: Green runs:
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_preview_mem2reg_promotes_loop_with_body_exit_branch'` -> `Ran 1 test ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_run_o1_promotes_loop_with_body_exit_branch'` -> `Ran 1 test ... OK`
- 2026-05-13: Continued the same C7 slice with a larger path-sensitive branch case, where only one in-loop path updates the carried scalar before reconverging at the latch.
- 2026-05-13: Additional targeted coverage:
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_preview_mem2reg_promotes_path_sensitive_loop_update'` -> `Ran 1 test ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_run_o1_promotes_path_sensitive_loop_update'` -> `Ran 1 test ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_path_sensitive_loop_update_preserves_runtime_semantics'` -> `Ran 1 test ... OK`
- 2026-05-13: Fresh sequential verification results:
  - `rtk proxy bash -lc 'cd compiler && cmake --build build'` -> `[100%] Built target compiler`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_harness.py'` -> `Ran 1 test ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py'` -> `Ran 44 tests ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/functional/26_while_test1.sy --compiler-arg -O1 --max-failures 1'` -> `summary: 1/1 passed`
- 2026-05-13: The next handoff should stay in numbered mode, but each numbered slice should remain broader than the earlier micro-slices.
