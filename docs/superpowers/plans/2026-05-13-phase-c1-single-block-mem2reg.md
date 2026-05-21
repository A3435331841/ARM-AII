# Phase C1 Single-Block Mem2Reg Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Implement the first real scalar Mem2Reg path by promoting safe single-block allocas from `Load`/`Store` memory traffic into direct SSA-style value forwarding inside the HIR O1 pass.

**Architecture:** Build on C0’s CFG and candidate discovery, but keep the first implementation deliberately narrow: only scalar alloca candidates whose loads and stores stay within one basic block and whose current value is always known before each load. The pass should rewrite later instruction arguments to the current SSA value and drop redundant candidate `Load` / `Store` instructions, without attempting phi insertion yet.

**Tech Stack:** C++17 compiler implementation, Python 3 unittest regression harness, HIR analysis helpers in `compiler/src/opt/pass_manager.cpp`.

---

## File Structure

- Modify: `compiler/src/opt/pass_manager.h`
- Modify: `compiler/src/opt/pass_manager.cpp`
- Modify: `compiler/tests/test_o1_optimizations.py`
- Modify: `reference/PHASE_C_PROGRESS.md`
- Modify: `docs/superpowers/plans/2026-05-13-phase-c1-single-block-mem2reg.md`

### Task 1: Add the C1 Red Test

**Files:**
- Modify: `compiler/tests/test_o1_optimizations.py`
- Test: `compiler/tests/test_o1_optimizations.py`

- [x] **Step 1: Add a failing regression test for single-block scalar Mem2Reg**

Create an asm-level test for a straight-line local variable case such as:

```c
int main() {
  int x;
  x = 3;
  int y = x + 1;
  return y;
}
```

The assertion should lock in that O1 no longer emits the local `Load`/`Store` traffic for `x`.

- [x] **Step 2: Run the targeted test and verify it fails**

Run the new test directly and confirm the current compiler still emits memory traffic for the candidate local.

### Task 2: Implement Single-Block Candidate Promotion

**Files:**
- Modify: `compiler/src/opt/pass_manager.cpp`
- Test: `compiler/tests/test_o1_optimizations.py`

- [x] **Step 1: Add a helper that recognizes single-block candidates**

Filter C0’s candidate list down to allocas whose uses all remain in one block and are dominated in straight-line order by a store before each load.

- [x] **Step 2: Rewrite loads to current SSA value**

Inside the block pass:
- track the current value register for each promoted alloca
- rewrite later instruction args that reference a promoted `Load` result to the current SSA value
- drop the redundant `Load` instruction once all its users are rewritten

- [x] **Step 3: Drop redundant stores to promoted allocas**

For promoted allocas, keep only the current SSA value in analysis state and erase the `Store` instruction unless the alloca later escapes.

- [x] **Step 4: Re-run the targeted test and verify it passes**

Run:

```bash
rtk proxy bash -lc 'cd compiler && cmake --build build'
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.<new_single_block_mem2reg_test>'
```

Expected: both commands exit 0.

### Task 3: Verify and Record C1 Progress

**Files:**
- Modify: `reference/PHASE_C_PROGRESS.md`
- Modify: `docs/superpowers/plans/2026-05-13-phase-c1-single-block-mem2reg.md`
- Test: `compiler/tests/test_o1_optimizations.py`
- Test: `compiler/tests/test_o1_harness.py`

- [x] **Step 1: Update the progress document**

Add a new C1 entry describing the first single-block scalar Mem2Reg path.

- [x] **Step 2: Run focused regression coverage**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_harness.py'
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py'
rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/functional/10_var_defn_func.sy ../测试样例/functional/functional/11_add2.sy ../测试样例/functional/functional/21_if_test2.sy --compiler-arg -O1 --max-failures 1'
```

Expected: all commands exit 0.

- [x] **Step 3: Mark completed boxes and record observed outputs**

Record the exact command outputs and define the next expansion: multi-block candidates with phi insertion, or more candidate classes inside C1.

## Progress Log

- 2026-05-13: Added `test_single_block_scalar_mem2reg_eliminates_local_load_store`; the red run failed because the straight-line local `x/y` example still emitted scalar `Load/Store` traffic.
- 2026-05-13: Added `findSingleBlockPromotableAllocas` and `promoteSingleBlockAllocas` in `compiler/src/opt/pass_manager.cpp`.
- 2026-05-13: The first C1 path now removes promotable scalar `Alloca`, `Store`, and `Load` instructions inside one block, rewiring later uses to the current SSA-style value register before the rest of O1 runs.
- 2026-05-13: Verification results:
  - `rtk proxy bash -lc 'cd compiler && cmake --build build'` -> exit 0
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_single_block_scalar_mem2reg_eliminates_local_load_store'` -> `Ran 1 test ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_harness.py'` -> `Ran 1 test ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py'` -> `Ran 16 tests ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/functional/10_var_defn_func.sy ../测试样例/functional/functional/11_add2.sy ../测试样例/functional/functional/21_if_test2.sy --compiler-arg -O1 --max-failures 1'` -> `summary: 3/3 passed`
- 2026-05-13: Added `test_single_store_dominating_loads_promotes_across_blocks`; the red run failed because a single dominating store in `entry` still left `Load/Store` traffic in the post-branch block.
- 2026-05-13: Added `findDominatedSingleStorePromotableAllocas` and `promoteDominatedSingleStoreAllocas`, which cover the no-phi cross-block case where one store dominates all later loads.
- 2026-05-13: Added `test_cross_block_mem2reg_keeps_dominating_constant_live`; this exposed that cross-block promotion created uses of entry-block constants that `codegen.cpp` still treated as block-local dead constants.
- 2026-05-13: Fixed the resulting regression by making integer constant materialization skipping in `compiler/src/lir/codegen.cpp` respect function-level use counts rather than only local block use counts.
- 2026-05-13: Additional verification after the cross-block slice:
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_single_store_dominating_loads_promotes_across_blocks'` -> `Ran 1 test ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_cross_block_mem2reg_keeps_dominating_constant_live'` -> `Ran 1 test ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_harness.py'` -> `Ran 1 test ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py'` -> `Ran 18 tests ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/functional/10_var_defn_func.sy ../测试样例/functional/functional/11_add2.sy ../测试样例/functional/functional/21_if_test2.sy ../测试样例/functional/functional/22_if_test3.sy --compiler-arg -O1 --max-failures 1'` -> `summary: 4/4 passed`
- 2026-05-13: C1 now covers single-block promotion and the narrow cross-block “single dominating store” case; the next structural step should move to real phi insertion / rename rather than widening more special cases.
