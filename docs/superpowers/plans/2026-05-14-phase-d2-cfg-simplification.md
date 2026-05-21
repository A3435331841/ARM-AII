# Phase D2 CFG Simplification And Phi-Aware Branch Cleanup Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Start the next post-Phase-C optimization slice by using the completed SSA/Mem2Reg substrate to simplify control flow more aggressively: fold phi-fed constant conditions, remove newly-dead branches and blocks, and shrink CFG noise before heavier scalar/loop optimizations.

**Architecture:** Phase D1 proved that the compiler can now clean up SSA artifacts locally. The next higher-value use of that SSA form is CFG simplification: once `Phi` and copy noise are reduced, more branches should become constant or structurally redundant. This slice should focus on branch/CFG cleanup, not on deeper arithmetic optimization. The output should be a smaller, cleaner HIR CFG that future loop and scalar passes can reason about more effectively.

**Tech Stack:** C++17 compiler implementation, Python 3 unittest regression harness, HIR/SSA utilities in `compiler/src/opt/pass_manager.cpp`, docs in `reference/` and `docs/superpowers/plans/`.

---

## File Structure

- Modify: `compiler/src/opt/pass_manager.cpp`
- Modify: `compiler/tests/test_o1_optimizations.py`
- Modify: `reference/architecture/ARCHITECTURE.md`
- Modify: `docs/superpowers/plans/2026-05-14-phase-d2-cfg-simplification.md`

### Task 1: Add the Red Test for Phi-Fed Constant Branch Folding

**Files:**
- Modify: `compiler/tests/test_o1_optimizations.py`
- Test: `compiler/tests/test_o1_optimizations.py`

- [x] **Step 1: Add a failing preview or runO1 regression**

Create a hand-written HIR shape where:

- two predecessor blocks assign the same constant to a scalar
- a merge creates or would create a value flow equivalent to that constant
- a later conditional branch depends on that merged value

The test should assert that the later `CondBr` is simplified to a direct `Br` and the now-dead alternative block is removable.

- [x] **Step 2: Run the targeted test and verify it fails**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.<new_phi_fed_const_branch_test>'
```

Expected: FAIL.

### Task 2: Add the Red Test for Empty-Block Collapse After Branch Folding

**Files:**
- Modify: `compiler/tests/test_o1_optimizations.py`
- Test: `compiler/tests/test_o1_optimizations.py`

- [x] **Step 1: Add a failing preview or runO1 regression**

Create a shape where after branch folding one or more blocks become empty pass-through blocks, but the current CFG cleanup still leaves them in place.

- [x] **Step 2: Run the targeted test and verify it fails**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.<new_empty_block_collapse_test>'
```

Expected: FAIL.

### Task 3: Implement Phi-Aware CFG Simplification

**Files:**
- Modify: `compiler/src/opt/pass_manager.cpp`
- Test: `compiler/tests/test_o1_optimizations.py`

- [x] **Step 1: Extend O1 CFG cleanup**

Teach the O1 path to:

- propagate more constant branch information after SSA simplification
- convert newly-constant `CondBr` to `Br`
- remove or bypass now-empty pass-through blocks where safe

- [x] **Step 2: Re-run targeted tests and verify they pass**

Run the new CFG simplification regressions and confirm they pass.

### Task 4: Verify Sequentially And Update The Handoff

**Files:**
- Modify: `reference/architecture/ARCHITECTURE.md`
- Modify: `docs/superpowers/plans/2026-05-14-phase-d2-cfg-simplification.md`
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

- [x] **Step 2: Update the docs for the next Phase D slice**

Record the exact outputs here and leave the next handoff aimed at the highest-value scalar/loop optimization entry point after CFG simplification.

## Progress Log

- 2026-05-14: Retargeted the earlier low-value `copy cleanup` idea into a higher-value CFG simplification slice after noticing the initial copy-chain/dead-copy candidates were already green on the current implementation.
- 2026-05-14: Added `test_phi_fed_constant_branch_is_simplified`; it came back green immediately, confirming the current const-fold + `CondBr` folding path already handles that simple case.
- 2026-05-14: Added `test_empty_block_is_collapsed_after_branch_simplification`; this exposed the real next gap, because `runO1` would fold the branch and prune unreachable blocks but still leave a one-instruction pass-through block behind.
- 2026-05-14: Implemented `collapseTrivialBranchOnlyBlocks(func)` and wired it into the O1 pipeline after unreachable pruning.
- 2026-05-14: While landing the CFG collapse, two older `runO1` structural tests failed only because they indexed blocks by position; they were updated to locate the relevant blocks by `label`, which matches the new post-simplification reality and avoids brittle false regressions.
- 2026-05-14: Fresh sequential verification results:
  - `rtk proxy bash -lc 'cd compiler && cmake --build build'` -> `[100%] Built target compiler`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_harness.py'` -> `Ran 1 test ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py'` -> `Ran 59 tests ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/functional/26_while_test1.sy --compiler-arg -O1 --max-failures 1'` -> `summary: 1/1 passed`
