# Phase C3 SSA Cleanup and Longer Phi Retention Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Move beyond first-class `Phi` preview and pseudo-phi lowering by keeping SSA form alive longer in the O1 pipeline and cleaning up redundant `Phi` / `Copy` artifacts before backend lowering.

**Architecture:** Build directly on C2’s first-class `Phi` representation, merge-point promotion, and idom/frontier analysis. The next structural step is to treat `Phi` as a real optimization-time value rather than a brief preview artifact: add dead phi elimination, copy coalescing opportunities, and a more deliberate “lower to backend form” boundary instead of immediately translating every live `Phi` to predecessor-side copies.

**Tech Stack:** C++17 compiler implementation, Python 3 unittest regression harness, HIR data structures in `compiler/src/hir`, O1 pass implementation in `compiler/src/opt/pass_manager.cpp`, backend lowering in `compiler/src/lir/codegen.cpp`.

---

## File Structure

- Modify: `compiler/src/hir/hir.h`
- Modify: `compiler/src/opt/pass_manager.h`
- Modify: `compiler/src/opt/pass_manager.cpp`
- Modify: `compiler/src/lir/codegen.cpp`
- Modify: `compiler/tests/test_o1_optimizations.py`
- Modify: `reference/PHASE_C_PROGRESS.md`
- Modify: `docs/superpowers/plans/2026-05-13-phase-c3-ssa-cleanup.md`

### Task 1: Add the C3 Red Test for Dead Phi Elimination

**Files:**
- Modify: `compiler/tests/test_o1_optimizations.py`
- Test: `compiler/tests/test_o1_optimizations.py`

- [x] **Step 1: Add a failing analysis regression test**

Create a preview-based test where a merge-point `Phi` is provably unused after later simplification, and assert it no longer remains in the previewed HIR.

- [x] **Step 2: Run the targeted test and verify it fails**

Run the test directly and confirm the current preview still retains the dead `Phi`.

### Task 2: Implement Dead Phi Cleanup

**Files:**
- Modify: `compiler/src/opt/pass_manager.cpp`
- Test: `compiler/tests/test_o1_optimizations.py`

- [x] **Step 1: Add a small Phi liveness cleanup pass**

After promotion and trivial-phi folding, remove `Phi` nodes whose `dest` has no remaining uses.

- [x] **Step 2: Re-run the targeted test and verify it passes**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.<new_dead_phi_test>'
```

Expected: PASS.

### Task 3: Add the C3 Red Test for Copy Coalescing

**Files:**
- Modify: `compiler/tests/test_o1_optimizations.py`
- Test: `compiler/tests/test_o1_optimizations.py`

- [x] **Step 1: Add a failing regression test**

Create a case where lowering live `Phi` values to predecessor-side `Copy` instructions introduces an avoidable `Copy` chain, and assert the cleanup removes the redundant chain before codegen.

- [x] **Step 2: Run the targeted test and verify it fails**

Run the new test directly and confirm the current code still emits or preserves the redundant copy path.

### Task 4: Implement Copy Cleanup Around Phi Lowering

**Files:**
- Modify: `compiler/src/opt/pass_manager.cpp`
- Modify: `compiler/src/lir/codegen.cpp`
- Test: `compiler/tests/test_o1_optimizations.py`

- [x] **Step 1: Add a small copy simplification pass**

Collapse trivial `Copy` chains and drop `Copy dest <- dest` forms after `Phi` lowering.

- [x] **Step 2: Keep `Phi` alive until the latest safe lowering point**

Ensure the cleanup runs while `Phi` still exists, and only lower to `Copy` immediately before backend code generation.

- [x] **Step 3: Re-run the targeted test and verify it passes**

Run:

```bash
rtk proxy bash -lc 'cd compiler && cmake --build build'
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.<new_copy_cleanup_test>'
```

Expected: both commands exit 0.

### Task 5: Verify and Record C3 Progress

**Files:**
- Modify: `reference/PHASE_C_PROGRESS.md`
- Modify: `docs/superpowers/plans/2026-05-13-phase-c3-ssa-cleanup.md`
- Test: `compiler/tests/test_o1_optimizations.py`
- Test: `compiler/tests/test_o1_harness.py`

- [x] **Step 1: Update the Phase C progress document**

Record the start of C3 and note the first cleanup capability added on top of the new `Phi` layer.

- [x] **Step 2: Run focused regression coverage**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_harness.py'
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py'
rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/functional/10_var_defn_func.sy ../测试样例/functional/functional/21_if_test2.sy ../测试样例/functional/functional/22_if_test3.sy ../测试样例/functional/functional/26_while_test1.sy --compiler-arg -O1 --max-failures 1'
```

Expected: all commands exit 0.

- [x] **Step 3: Mark completed boxes and record observed outputs**

Record the exact command outputs and define whether the next step should be broader Phi-aware Mem2Reg coverage or a dedicated SSA simplification phase.

## Progress Log

- 2026-05-13: Added `test_dead_phi_is_removed_from_preview`; the red run failed because merge-point promotion still left a `Phi` node in previewed HIR even when its value was never used.
- 2026-05-13: Added `eliminateDeadPhiNodes` in `compiler/src/opt/pass_manager.cpp` and wired it into both `previewMem2RegForTesting` and the production `runO1` path.
- 2026-05-13: While continuing C3, also tightened C2/C3 SSA cleanup by:
  - keeping first-class `Phi` alive through `runO1`
  - moving `Phi -> Copy` lowering into `compiler/src/lir/codegen.cpp`
  - adding trivial `Phi` folding for same integer constants, same float constants, and same non-constant incoming value registers
  - widening merge-point promotion to dominated post-merge blocks and entry-default overrides
  - adding a loop-carried guard to block invalid loop-header promotion
- 2026-05-13: Fresh verification results:
  - `rtk proxy bash -lc 'cd compiler && cmake --build build'` -> exit 0
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_harness.py'` -> `Ran 1 test ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py'` -> `Ran 33 tests ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/functional/10_var_defn_func.sy ../测试样例/functional/functional/21_if_test2.sy ../测试样例/functional/functional/22_if_test3.sy ../测试样例/functional/functional/26_while_test1.sy --compiler-arg -O1 --max-failures 1'` -> `summary: 4/4 passed`
- 2026-05-13: Exposed `Phi` lowering as a testable intermediate with `previewPhiLoweringForTesting`, then added copy-chain cleanup after lowering so predecessor blocks keep only the direct `Copy` needed by the merge value.
- 2026-05-13: `Phi` now stays alive through `runO1`; only `codegen.cpp` lowers it to `Copy`, and both preview and codegen lowering paths now run the same trivial `Copy` cleanup rules.
- 2026-05-13: The next C3 slice should move from trivial `Phi` / `Copy` cleanup to broader SSA simplification, or start a new phase that keeps `Phi` alive even deeper into the optimization pipeline.
