# Phase C2 Phi Insertion and Rename Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Implement the first real SSA-style Mem2Reg path for multi-predecessor scalar allocas by inserting phi nodes and renaming dominated loads/stores.

**Architecture:** Build directly on C0/C1. Reuse CFG, predecessor lists, and dominator information from `analyzeFunctionCFG`, then add the minimal machinery needed for scalar alloca promotion across merge points: phi placement for selected candidates, per-block current-value stacks, and rename traversal in dominance order. Keep the initial scope conservative: scalar allocas only, no arrays, no escaping addresses, no alias-sensitive promotion.

**Tech Stack:** C++17 compiler implementation, Python 3 unittest regression harness, HIR data structures in `compiler/src/hir`, O1 pass implementation in `compiler/src/opt/pass_manager.cpp`.

---

## File Structure

- Modify: `compiler/src/hir/hir.h`
- Modify: `compiler/src/opt/pass_manager.h`
- Modify: `compiler/src/opt/pass_manager.cpp`
- Modify: `compiler/tests/test_o1_optimizations.py`
- Modify: `reference/PHASE_C_PROGRESS.md`
- Modify: `docs/superpowers/plans/2026-05-13-phase-c2-phi-rename.md`

### Task 1: Add the C2 Red Test

**Files:**
- Modify: `compiler/tests/test_o1_optimizations.py`
- Test: `compiler/tests/test_o1_optimizations.py`

- [x] **Step 1: Add a failing regression test for merge-point scalar promotion**

Use a source where one scalar local is assigned on both sides of a branch and read after the merge. The test should lock in that O1 no longer falls back to stack traffic for that scalar after phi-based promotion.

- [x] **Step 2: Run the targeted test and verify it fails**

Run the new test directly and confirm the current compiler still emits local `Load/Store` traffic at the merge point.

### Task 2: Add Minimal Phi Representation Support

**Files:**
- Modify: `compiler/src/hir/hir.h`
- Modify: `compiler/src/opt/pass_manager.cpp`
- Test: `compiler/tests/test_o1_optimizations.py`

- [x] **Step 1: Define how phi operands are represented in HIR**

Extend or clarify the existing `Op::Phi` representation so the pass can attach incoming values from predecessor blocks without inventing a parallel IR.

- [x] **Step 2: Add a helper for phi placement on scalar alloca candidates**

For the first cut, place phi nodes only where:
- a promoted candidate has stores in multiple predecessor regions
- the merge block is reachable from those stores

### Task 3: Implement Rename-Based Promotion

**Files:**
- Modify: `compiler/src/opt/pass_manager.cpp`
- Test: `compiler/tests/test_o1_optimizations.py`

- [x] **Step 1: Build a dominance-order traversal**

Use the dominator data already available from C0 to drive a rename walk.

- [x] **Step 2: Maintain current SSA values per promoted alloca**

Push the value on `Store`, read the current value on `Load`, and feed predecessor-specific values into inserted phi nodes.

- [x] **Step 3: Remove the promoted `Alloca/Load/Store` instructions**

Once rename succeeds, erase the old memory traffic for the promoted candidate.

- [x] **Step 4: Re-run the targeted test and verify it passes**

Run:

```bash
rtk proxy bash -lc 'cd compiler && cmake --build build'
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.<new_phi_mem2reg_test>'
```

Expected: both commands exit 0.

### Task 4: Verify and Record C2 Progress

**Files:**
- Modify: `reference/PHASE_C_PROGRESS.md`
- Modify: `docs/superpowers/plans/2026-05-13-phase-c2-phi-rename.md`
- Test: `compiler/tests/test_o1_optimizations.py`
- Test: `compiler/tests/test_o1_harness.py`

- [x] **Step 1: Update the progress document**

Add a new C2 entry describing the first phi-based Mem2Reg path.

- [x] **Step 2: Run focused regression coverage**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_harness.py'
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py'
rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/functional/21_if_test2.sy ../测试样例/functional/functional/22_if_test3.sy ../测试样例/functional/functional/26_while_test1.sy --compiler-arg -O1 --max-failures 1'
```

Expected: all commands exit 0.

- [x] **Step 3: Mark completed boxes and record observed outputs**

Record the exact command outputs and define whether the next step should be broader Mem2Reg coverage or a follow-up SSA cleanup pass.

## Progress Log

- 2026-05-13: Added `test_merge_point_mem2reg_eliminates_local_x_traffic`; the red run failed because a two-predecessor merge still kept `x` on the stack through `str/ldr` traffic.
- 2026-05-13: For the first C2 slice, used a minimal pseudo-phi strategy in `compiler/src/opt/pass_manager.cpp`: detect merge-point scalar allocas, assign one shared virtual register, and insert predecessor-side copies into that shared value before the merge block.
- 2026-05-13: Added `findMergePointPromotableAllocas` and `promoteMergePointAllocas`, covering the narrow case where each predecessor provides exactly one scalar store and the merge block contains the later loads.
- 2026-05-13: The new cross-block C2 path exposed a cross-block constant liveness bug in `compiler/src/lir/codegen.cpp`; fixed by making dead constant materialization decisions use function-level use counts rather than only current-block counts.
- 2026-05-13: Verification results:
  - `rtk proxy bash -lc 'cd compiler && cmake --build build'` -> exit 0
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_merge_point_mem2reg_eliminates_local_x_traffic'` -> `Ran 1 test ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_cross_block_mem2reg_keeps_dominating_constant_live'` -> `Ran 1 test ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_harness.py'` -> `Ran 1 test ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py'` -> `Ran 19 tests ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/functional/21_if_test2.sy ../测试样例/functional/functional/22_if_test3.sy ../测试样例/functional/functional/26_while_test1.sy --compiler-arg -O1 --max-failures 1'` -> `summary: 3/3 passed`
- 2026-05-13: Extended `analyzeFunctionCFG` with `immediate_dominator` and `dominance_frontier`, and updated the analysis harness to assert both.
- 2026-05-13: Additional verification for the analysis extension:
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_cfg_analysis_reports_preds_doms_and_mem2reg_candidates'` -> `Ran 1 test ... OK`
  - `rtk proxy bash -lc 'cd compiler && cmake --build build'` -> exit 0
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_harness.py'` -> `Ran 1 test ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py'` -> `Ran 19 tests ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/functional/21_if_test2.sy ../测试样例/functional/functional/22_if_test3.sy ../测试样例/functional/functional/26_while_test1.sy --compiler-arg -O1 --max-failures 1'` -> `summary: 3/3 passed`
- 2026-05-13: C2 now has both a first merge-point scalar promotion path and the missing idom/frontier analysis; the next slice should replace the current pseudo-phi copies with a first-class Phi representation.

### Task 5: Add the C2 Red Test for First-Class Phi Preview

**Files:**
- Modify: `compiler/tests/test_o1_optimizations.py`
- Test: `compiler/tests/test_o1_optimizations.py`

- [x] **Step 1: Add a failing analysis regression test for Phi preview**

Added `test_merge_mem2reg_preview_exposes_phi_node`, which checks that merge-point Mem2Reg preview exposes a real `Op::Phi` with incoming predecessor labels.

- [x] **Step 2: Run the targeted test and verify it fails**

The red run failed because neither `previewMem2RegForTesting` nor `phi_labels` existed yet.

### Task 6: Add First-Class Phi Preview and Lowering Support

**Files:**
- Modify: `compiler/src/hir/hir.h`
- Modify: `compiler/src/opt/pass_manager.h`
- Modify: `compiler/src/opt/pass_manager.cpp`
- Modify: `compiler/src/lir/codegen.cpp`
- Test: `compiler/tests/test_o1_optimizations.py`

- [x] **Step 1: Extend HIR instruction metadata**

Added `Instr::phi_labels` and introduced `Op::Copy` for lowering phi inputs back into predecessor-side copies before codegen.

- [x] **Step 2: Add a preview API**

Added `opt::previewMem2RegForTesting(hir::Function)` so tests can inspect Mem2Reg output before phi lowering.

- [x] **Step 3: Insert Phi nodes, then lower them for the real O1 pipeline**

Added:
- `insertMergePointPhiNodes`
- `lowerPhiNodesToCopies`

The preview path now preserves `Phi`; the production O1 path lowers `Phi` to `Copy` before backend code generation.

- [x] **Step 4: Re-run the targeted test and verify it passes**

`rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_merge_mem2reg_preview_exposes_phi_node'` now passes.

### Task 7: Verify and Record the Next C2 Slice

**Files:**
- Modify: `reference/PHASE_C_PROGRESS.md`
- Modify: `docs/superpowers/plans/2026-05-13-phase-c2-phi-rename.md`
- Test: `compiler/tests/test_o1_optimizations.py`
- Test: `compiler/tests/test_o1_harness.py`

- [x] **Step 1: Run fresh verification**

Executed:

```bash
rtk proxy bash -lc 'cd compiler && cmake --build build'
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_harness.py'
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py'
rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/functional/21_if_test2.sy ../测试样例/functional/functional/22_if_test3.sy ../测试样例/functional/functional/26_while_test1.sy --compiler-arg -O1 --max-failures 1'
```

- [x] **Step 2: Record observed outputs**

Observed:
- `cmake --build build` -> exit 0
- `test_o1_harness.py` -> `Ran 1 test ... OK`
- `test_o1_optimizations.py` -> `Ran 20 tests ... OK`
- targeted `run_cases.py` -> `summary: 3/3 passed`

- [x] **Step 3: Define the next handoff**

The next C2 slice should stop treating first-class `Phi` as a preview-only feature and decide whether the main O1 path can retain Phi longer before lowering, or whether the next phase should focus on SSA cleanup around the new `Phi`/`Copy` boundary.

## Task 5-7 Progress Log

- 2026-05-13: Added `test_merge_mem2reg_preview_exposes_phi_node`; the red run failed because there was no first-class Phi preview API and no place to store predecessor labels.
- 2026-05-13: Added `Instr::phi_labels`, introduced `Op::Copy`, and added `previewMem2RegForTesting`.
- 2026-05-13: Refactored merge-point promotion so it now inserts real `Phi` nodes first, then lowers them to predecessor-side `Copy` instructions for the production O1 path.
- 2026-05-13: This refactor kept the current codegen working while making the first-class Phi representation observable and testable.
- 2026-05-13: Added `test_merge_value_flows_into_dominated_blocks` and widened the narrow merge-point candidate filter so loads in blocks dominated by the merge can reuse the same promoted value, not only loads in the merge block itself.
- 2026-05-13: Added `test_branch_overrides_entry_value_without_local_x_traffic`; generalized predecessor incoming-value selection so a merge can pick the deepest dominating store per predecessor instead of requiring one store per predecessor and no earlier defaults.
- 2026-05-13: Added `test_loop_carried_values_are_not_promoted_by_merge_shortcuts`; this exposed an invalid loop-header promotion, which is now blocked by rejecting merge promotions where the chosen incoming store sits in a block dominated by the merge point (loop-carried case).
