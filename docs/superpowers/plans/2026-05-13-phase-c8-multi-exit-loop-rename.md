# Phase C8 Multi-Exit Loop Rename Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Extend Phase C’s current single-shared-exit loop-aware rename foundation to handle reducible loops where different in-loop blocks can exit to different exit blocks without falling back to stack traffic.

**Architecture:** The next meaningful gap is no longer path-sensitive updates inside a single-shared-exit loop body; it is handling more than one exit target. Keep the scope conservative: one header, one latch, one carried scalar alloca candidate, and a reducible acyclic loop body that may branch to two distinct exit blocks. This stage should teach the loop-aware rename helper to materialize the correct outgoing current value for each supported exit path instead of assuming every non-backedge path shares the same exit block.

**Tech Stack:** C++17 compiler implementation, Python 3 unittest regression harness, HIR/SSA utilities in `compiler/src/opt/pass_manager.cpp`, Phase C progress docs in `reference/` and `docs/superpowers/plans/`.

---

## File Structure

- Modify: `compiler/src/opt/pass_manager.cpp`
- Modify: `compiler/tests/test_o1_optimizations.py`
- Modify: `reference/PHASE_C_PROGRESS.md`
- Modify: `docs/superpowers/plans/2026-05-13-phase-c8-multi-exit-loop-rename.md`

### Task 1: Add the Targeted Tests for Two Distinct Loop Exits

**Files:**
- Modify: `compiler/tests/test_o1_optimizations.py`
- Test: `compiler/tests/test_o1_optimizations.py`

- [x] **Step 1: Add a targeted preview regression**

Create a loop HIR with:

- `entry -> header`
- `header(cond_loop) -> body | exit_a`
- one block in the loop body can branch to `exit_b`
- the latch still branches back to `header`
- both `exit_a` and `exit_b` should observe the correct current carried scalar value

The test should assert that `previewMem2RegForTesting(func)` keeps the header `Phi`, eliminates the candidate’s `Alloca/Load/Store`, and preserves correct current values for both exits.

- [x] **Step 2: Run the targeted test and record the actual result**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.<new_multi_exit_loop_test>'
```

Expected: because this slice built directly on the broader helper rewrite, the new regression may already be green when first added; record the real result rather than forcing a fake red state.

### Task 2: Extend the Loop Rename Environment Across Multiple Exits

**Files:**
- Modify: `compiler/src/opt/pass_manager.cpp`
- Test: `compiler/tests/test_o1_optimizations.py`

- [x] **Step 1: Add conservative per-exit current-value handling**

Teach the loop-aware path to carry candidate current values to more than one exit block while preserving the existing single-latch discipline.

- [x] **Step 2: Keep scope guards**

Still bail out on:

- multiple latches
- irreducible CFG
- candidate stores that would require nested loop-body phis beyond the current conservative model
- nested multi-exit / multi-merge combinations that exceed the current acyclic region walk

- [x] **Step 3: Re-run the targeted preview test and verify it passes**

Run the new targeted preview test and confirm the multi-exit loop no longer falls back to stack traffic.

### Task 3: Mirror in Production and Re-Verify

**Files:**
- Modify: `compiler/tests/test_o1_optimizations.py`
- Modify: `reference/PHASE_C_PROGRESS.md`
- Modify: `docs/superpowers/plans/2026-05-13-phase-c8-multi-exit-loop-rename.md`

- [x] **Step 1: Add a `runO1` structural regression**

Mirror the preview test with a `PassManager::runO1(mod)` structural assertion.

- [x] **Step 2: Run sequential verification**

Run:

```bash
rtk proxy bash -lc 'cd compiler && cmake --build build'
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_harness.py'
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py'
rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/functional/26_while_test1.sy --compiler-arg -O1 --max-failures 1'
```

Expected: all commands exit 0.

## Progress Log

- 2026-05-13: Added `test_preview_mem2reg_promotes_multi_exit_loop` and `test_run_o1_promotes_multi_exit_loop` for the plain two-exit loop shape. By the time these regressions landed, the broader loop-helper refactor had already unlocked the structure, so both targeted tests came back green immediately.
- 2026-05-13: Strengthened the same slice with a larger combined case, where the loop has both multiple exits and a path-sensitive carried-value update before reconverging:
  - `test_preview_mem2reg_promotes_multi_exit_path_sensitive_loop`
  - `test_run_o1_promotes_multi_exit_path_sensitive_loop`
  - `test_multi_exit_path_sensitive_loop_preserves_runtime_semantics`
- 2026-05-13: Targeted results:
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_preview_mem2reg_promotes_multi_exit_loop'` -> `Ran 1 test ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_run_o1_promotes_multi_exit_loop'` -> `Ran 1 test ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_preview_mem2reg_promotes_multi_exit_path_sensitive_loop'` -> `Ran 1 test ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_run_o1_promotes_multi_exit_path_sensitive_loop'` -> `Ran 1 test ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_multi_exit_path_sensitive_loop_preserves_runtime_semantics'` -> `Ran 1 test ... OK`
- 2026-05-13: Fresh sequential verification results:
  - `rtk proxy bash -lc 'cd compiler && cmake --build build'` -> `[100%] Built target compiler`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_harness.py'` -> `Ran 1 test ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py'` -> `Ran 50 tests ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/functional/26_while_test1.sy --compiler-arg -O1 --max-failures 1'` -> `summary: 1/1 passed`
