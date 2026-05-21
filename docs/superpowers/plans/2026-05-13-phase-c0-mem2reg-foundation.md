# Phase C0 Mem2Reg Foundation Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Build the minimal control-flow and analysis foundation needed to implement a real Mem2Reg pass instead of extending ad-hoc O1 forwarding rules.

**Architecture:** Stop adding new backend-local cache heuristics and move the next structural effort into the HIR optimization layer. Phase C0 focuses on analysis primitives only: predecessor lists, block reachability invariants, dominator computation, and allocas that are safe Mem2Reg candidates. No phi insertion or renaming happens until those prerequisites are verified.

**Tech Stack:** C++17 compiler implementation, Python 3 unittest regression harness, existing HIR data structures in `compiler/src/hir`, existing pass entrypoint in `compiler/src/opt/pass_manager.cpp`.

---

## File Structure

- Modify: `compiler/src/hir/hir.h`
- Modify: `compiler/src/opt/pass_manager.h`
- Modify: `compiler/src/opt/pass_manager.cpp`
- Modify: `compiler/tests/test_o1_optimizations.py`
- Modify: `reference/PHASE_C_PROGRESS.md`
- Modify: `docs/superpowers/plans/2026-05-13-phase-c0-mem2reg-foundation.md`

### Task 1: Add the C0 Red Test for CFG Analysis Reachability

**Files:**
- Modify: `compiler/tests/test_o1_optimizations.py`
- Test: `compiler/tests/test_o1_optimizations.py`

- [x] **Step 1: Add a failing analysis regression test**

Create a focused test that drives a small branching function through the compiler and asserts the O1 pipeline still preserves the expected reachable blocks after branch folding and unreachable pruning. This test should be written so it can later be extended to inspect dominator-sensitive cases.

- [x] **Step 2: Run the targeted test and verify it fails**

Run the test directly and confirm the current code lacks the explicit analysis surface the test expects.

### Task 2: Add Basic CFG Analysis Surface

**Files:**
- Modify: `compiler/src/hir/hir.h`
- Modify: `compiler/src/opt/pass_manager.h`
- Modify: `compiler/src/opt/pass_manager.cpp`
- Test: `compiler/tests/test_o1_optimizations.py`

- [x] **Step 1: Introduce minimal CFG metadata helpers**

Add helper APIs or local analysis structs for:
- block label to index mapping
- predecessor lists
- successor enumeration

- [x] **Step 2: Verify analysis on straight-line and branched cases**

Use the red test from Task 1 and add one more branch-sensitive assertion if needed.

### Task 3: Add Dominator and Mem2Reg Candidate Discovery Skeleton

**Files:**
- Modify: `compiler/src/opt/pass_manager.cpp`
- Test: `compiler/tests/test_o1_optimizations.py`

- [x] **Step 1: Add a minimal dominator computation skeleton**

Implement a simple iterative dominator solver over the current HIR block graph. It does not need to expose phi insertion yet; it only needs to produce a stable dominance set or immediate dominator map for small functions.

- [x] **Step 2: Identify safe scalar alloca candidates**

Add conservative candidate filtering:
- scalar `Alloca`
- only direct `Load` / `Store` users
- no address arithmetic / escaping

- [x] **Step 3: Verify the skeleton on a simple local-variable example**

Add a targeted regression that proves the candidate discovery marks the expected locals while rejecting obvious non-candidates.

### Task 4: Record the C0 Baseline

**Files:**
- Modify: `reference/PHASE_C_PROGRESS.md`
- Modify: `docs/superpowers/plans/2026-05-13-phase-c0-mem2reg-foundation.md`

- [x] **Step 1: Update the progress document**

Record that the project has moved beyond B5’s local rewrites and started C0 analysis groundwork for Mem2Reg.

- [x] **Step 2: Record exact verification commands and results**

Document the commands used to validate the analysis helpers.

- [x] **Step 3: Define the next handoff**

Note that the next stage after C0 should be C1: phi insertion + renaming for a first scalar Mem2Reg path.

## Progress Log

- 2026-05-13: Added `test_cfg_analysis_reports_preds_doms_and_mem2reg_candidates`; the red run failed because `opt::analyzeFunctionCFG` did not exist yet.
- 2026-05-13: Added `CFGAnalysis` and `analyzeFunctionCFG` in `compiler/src/opt/pass_manager.h/.cpp`, covering label-to-index mapping, successor enumeration, predecessor lists, dominator computation, and conservative scalar-allocation candidate discovery.
- 2026-05-13: Reused the same successor logic for unreachable-block pruning so the new analysis surface and the existing O1 CFG simplification stay aligned.
- 2026-05-13: Verification results:
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_cfg_analysis_reports_preds_doms_and_mem2reg_candidates'` -> `Ran 1 test ... OK`
  - `rtk proxy bash -lc 'cd compiler && cmake --build build'` -> exit 0
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_harness.py'` -> `Ran 1 test ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py'` -> `Ran 15 tests ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/functional/21_if_test2.sy ../测试样例/functional/functional/22_if_test3.sy ../测试样例/functional/functional/26_while_test1.sy --compiler-arg -O1 --max-failures 1'` -> `summary: 3/3 passed`
- 2026-05-13: C0 baseline is now in place; the next handoff is C1, beginning with a single-block scalar Mem2Reg path before any general phi insertion.
