# Phase C4 Preview/Production Acyclic Mem2Reg Parity Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Make the Phase C4 preview/testing path expose the same loop-free acyclic Mem2Reg promotion shape that the production `-O1` path already uses, so plan/progress claims and analysis helpers describe the same capability.

**Architecture:** Keep the scope narrow. Reuse the existing `promoteAcyclicScalarAllocas` pass in the preview/testing entrypoint instead of inventing a second implementation, and prove the behavior with a new preview-focused regression on the already-supported multi-merge/update shape. Then update the Phase C documents so the recorded status matches the actual code and the older C4 checklist no longer contradicts the progress summary.

**Tech Stack:** C++17 compiler implementation, Python 3 unittest regression harness, HIR/SSA utilities in `compiler/src/opt/pass_manager.cpp`, Phase C progress docs in `reference/` and `docs/superpowers/plans/`.

---

## File Structure

- Modify: `compiler/src/opt/pass_manager.cpp`
- Modify: `compiler/tests/test_o1_optimizations.py`
- Modify: `reference/PHASE_C_PROGRESS.md`
- Modify: `docs/superpowers/plans/2026-05-13-phase-c4-broader-phi-coverage.md`
- Modify: `docs/superpowers/plans/2026-05-13-phase-c4-preview-parity.md`

### Task 1: Add the C4 Red Test for Preview/Production Parity

**Files:**
- Modify: `compiler/tests/test_o1_optimizations.py`
- Test: `compiler/tests/test_o1_optimizations.py`

- [x] **Step 1: Add a failing analysis regression test**

Create a `run_analysis_harness(...)` test that builds a loop-free HIR function with:

```c
int x;
if (cond0) x = 1; else x = 2;
if (cond1) x = x + 10;
return x;
```

The test should call `opt::previewMem2RegForTesting(func)` and assert:

```cpp
for (const auto& block : promoted.blocks) {
    for (const auto& instr : block.instrs) {
        if (instr.op == hir::Op::Load || instr.op == hir::Op::Store) return 1;
    }
}
bool saw_phi = false;
for (const auto& instr : promoted.blocks[4].instrs) {
    if (instr.op == hir::Op::Phi) saw_phi = true;
}
if (!saw_phi) return 2;
```

- [x] **Step 2: Run the targeted test and verify it fails**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_preview_mem2reg_covers_multi_merge_rewrite_shape'
```

Expected: FAIL because `previewMem2RegForTesting` does not yet call the acyclic C4 promotion path.

### Task 2: Reuse the Existing C4 Acyclic Pass in Preview

**Files:**
- Modify: `compiler/src/opt/pass_manager.cpp`
- Test: `compiler/tests/test_o1_optimizations.py`

- [x] **Step 1: Update the preview entrypoint**

Change `previewMem2RegForTesting` so it runs:

```cpp
promoteAcyclicScalarAllocas(func);
promoteSingleBlockAllocas(func);
promoteDominatedSingleStoreAllocas(func);
insertMergePointPhiNodes(func);
simplifyTrivialPhiNodes(func);
eliminateDeadPhiNodes(func);
```

in that order, matching the production O1 prefix closely enough for this slice.

- [x] **Step 2: Re-run the targeted test and verify it passes**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_preview_mem2reg_covers_multi_merge_rewrite_shape'
```

Expected: PASS.

### Task 3: Sync the Phase C Documents

**Files:**
- Modify: `reference/PHASE_C_PROGRESS.md`
- Modify: `docs/superpowers/plans/2026-05-13-phase-c4-broader-phi-coverage.md`
- Modify: `docs/superpowers/plans/2026-05-13-phase-c4-preview-parity.md`

- [x] **Step 1: Record the real current status in the progress summary**

Add a short C4 note explaining that preview/testing now reflects the same loop-free multi-merge/update coverage already exercised by the production O1 path.

- [x] **Step 2: Fix the stale checklist mismatch in the older C4 plan**

Mark the completed Task 1 boxes in `2026-05-13-phase-c4-broader-phi-coverage.md` so its checklist matches the already-recorded progress log and `PHASE_C_PROGRESS.md`.

- [x] **Step 3: Append verification evidence to this new plan**

Record the exact command outputs and the next-step recommendation.

### Task 4: Verify the Slice End-to-End

**Files:**
- Test: `compiler/tests/test_o1_optimizations.py`
- Test: `compiler/tests/test_o1_harness.py`
- Test: `compiler/tests/run_cases.py`

- [x] **Step 1: Run targeted and broad regression coverage**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_preview_mem2reg_covers_multi_merge_rewrite_shape'
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_harness.py'
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py'
rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/functional/10_var_defn_func.sy ../测试样例/functional/functional/21_if_test2.sy ../测试样例/functional/functional/22_if_test3.sy ../测试样例/functional/functional/26_while_test1.sy --compiler-arg -O1 --max-failures 1'
```

Expected: all commands exit 0.

- [x] **Step 2: Mark completed boxes and capture actual outputs**

Record the observed outputs inline and note whether the next slice should stay in C4 coverage expansion or move to a more explicit SSA rename phase.

## Progress Log

- 2026-05-13: Added `test_preview_mem2reg_covers_multi_merge_rewrite_shape` to prove the current analysis preview path did not yet reflect the already-landed C4 acyclic multi-merge/update support in production `-O1`.
- 2026-05-13: Red run:
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_preview_mem2reg_covers_multi_merge_rewrite_shape'` -> `FAILED (failures=1)`
- 2026-05-13: Updated `previewMem2RegForTesting` in `compiler/src/opt/pass_manager.cpp` to run `promoteAcyclicScalarAllocas(func)` before the older single-block / dominating-store / merge-point preview steps.
- 2026-05-13: Green run:
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_preview_mem2reg_covers_multi_merge_rewrite_shape'` -> `Ran 1 test ... OK`
- 2026-05-13: Fresh sequential verification results:
  - `rtk proxy bash -lc 'cd compiler && cmake --build build'` -> `[100%] Built target compiler`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_harness.py'` -> `Ran 1 test ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py'` -> `Ran 35 tests ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/functional/10_var_defn_func.sy ../测试样例/functional/functional/21_if_test2.sy ../测试样例/functional/functional/22_if_test3.sy ../测试样例/functional/functional/26_while_test1.sy --compiler-arg -O1 --max-failures 1'` -> `summary: 4/4 passed`
- 2026-05-13: Actual progress is now best described as “late C4, pre-rename”: loop-free acyclic multi-merge/update promotion works in both production O1 and preview/testing, but backedge-aware rename / phi placement is still the next structural jump.
