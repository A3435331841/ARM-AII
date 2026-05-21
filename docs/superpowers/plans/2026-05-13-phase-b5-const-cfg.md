# Phase B5 Constant CFG Simplification Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Add the next low-risk O1 optimization by simplifying HIR conditional branches whose condition is already known constant inside a basic block.

**Architecture:** Keep the current HIR pass manager block-local and conservative. Extend `opt::PassManager::runO1` so that after constant propagation identifies an integer or float value for a `CondBr` operand, the pass rewrites that instruction to an unconditional `Br` targeting the taken successor without attempting CFG deletion or cross-block restructuring.

**Tech Stack:** C++17 compiler implementation, Python 3 unittest regression harness, existing `qemu-aarch64` / `aarch64-linux-gnu-gcc` functional verification flow.

---

## File Structure

- Modify: `compiler/src/opt/pass_manager.cpp`
- Modify: `compiler/tests/test_o1_optimizations.py`
- Modify: `reference/PHASE_B_PROGRESS.md`
- Modify: `docs/superpowers/plans/2026-05-13-phase-b5-const-cfg.md`

### Task 1: Add the B5 Red Test

**Files:**
- Modify: `compiler/tests/test_o1_optimizations.py`
- Test: `compiler/tests/test_o1_optimizations.py`

- [x] **Step 1: Add a failing regression test for constant branch folding**

Append this test:

```python
    def test_constant_condbr_is_simplified_to_unconditional_branch(self):
        asm = compile_to_asm(
            """
            int main() {
              if (1) {
                return 7;
              }
              return 9;
            }
            """
        )

        self.assertNotIn("\tb.eq ", asm)
        self.assertNotIn("\tcmp w8,#0\n", asm)
```

- [x] **Step 2: Run the targeted test and verify it fails**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_constant_condbr_is_simplified_to_unconditional_branch'
```

Expected: FAIL because the backend still receives a `CondBr` and emits a zero-compare branch sequence.

### Task 2: Implement Constant CondBr Simplification

**Files:**
- Modify: `compiler/src/opt/pass_manager.cpp`
- Test: `compiler/tests/test_o1_optimizations.py`

- [x] **Step 1: Add a helper that rewrites a conditional branch to an unconditional branch**

Add a small helper:

```cpp
static void replaceWithBranch(Instr& instr, const std::string& target) {
    instr.op = Op::Br;
    instr.args.clear();
    instr.label = target;
    instr.strVal.clear();
    instr.dest = -1;
}
```

- [x] **Step 2: Fold integer and float constant conditions**

Inside `runO1`, after the existing constant tracking updates, handle:

```cpp
                if (instr.op == Op::CondBr && instr.args.size() == 1) {
                    auto ii = intConsts.find(instr.args[0]);
                    if (ii != intConsts.end()) {
                        replaceWithBranch(instr, ii->second ? instr.label : instr.strVal);
                        continue;
                    }
                    auto fi = floatConsts.find(instr.args[0]);
                    if (fi != floatConsts.end()) {
                        replaceWithBranch(instr, fi->second != 0.0f ? instr.label : instr.strVal);
                        continue;
                    }
                }
```

- [x] **Step 3: Re-run the targeted test and verify it passes**

Run:

```bash
rtk proxy bash -lc 'cd compiler && cmake --build build'
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_constant_condbr_is_simplified_to_unconditional_branch'
```

Expected: both commands exit 0.

### Task 3: Verify and Record Phase B5 Progress

**Files:**
- Modify: `reference/PHASE_B_PROGRESS.md`
- Modify: `docs/superpowers/plans/2026-05-13-phase-b5-const-cfg.md`
- Test: `compiler/tests/test_o1_optimizations.py`
- Test: `compiler/tests/test_o1_harness.py`

- [x] **Step 1: Update the Phase B progress document**

Add a new B5 entry describing HIR constant conditional-branch simplification.

- [x] **Step 2: Run focused regression coverage**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_harness.py'
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py'
rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/functional/21_if_test2.sy ../测试样例/functional/functional/22_if_test3.sy ../测试样例/functional/functional/26_while_test1.sy --compiler-arg -O1 --max-failures 1'
```

Expected: all commands exit 0.

- [x] **Step 3: Mark completed boxes and record observed outputs**

Record the exact command outputs and note the next B5 target, likely dead block / dead constant cleanup after folded branches.

## Progress Log

- 2026-05-13: Added `test_constant_condbr_is_simplified_to_unconditional_branch`; the red run failed because `if (1)` still lowered to `cmp w8,#0` plus `b.eq`.
- 2026-05-13: Added `replaceWithBranch` in `compiler/src/opt/pass_manager.cpp` and taught `runO1` to rewrite integer and float constant `CondBr` instructions to unconditional `Br`.
- 2026-05-13: Targeted verification:
  - `rtk proxy bash -lc 'cd compiler && cmake --build build'` -> exit 0
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_constant_condbr_is_simplified_to_unconditional_branch'` -> `Ran 1 test ... OK`
- 2026-05-13: Focused regression verification:
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_harness.py'` -> `Ran 1 test ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py'` -> `Ran 12 tests ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/functional/21_if_test2.sy ../测试样例/functional/functional/22_if_test3.sy ../测试样例/functional/functional/26_while_test1.sy --compiler-arg -O1 --max-failures 1'` -> `summary: 3/3 passed`
- 2026-05-13: The next B5 slice should target dead constant / dead block cleanup after these folded branches, or stop here and move the next structural step into SSA/Mem2Reg planning.

### Task 4: Add the B5 Red Test for Dead Constant Materialization Cleanup

**Files:**
- Modify: `compiler/tests/test_o1_optimizations.py`
- Test: `compiler/tests/test_o1_optimizations.py`

- [x] **Step 1: Add a failing regression test for dead constant cleanup**

Append this test:

```python
    def test_dead_constant_for_folded_branch_is_not_materialized(self):
        asm = compile_to_asm(
            """
            int main() {
              if (1) {
                return 7;
              }
              return 9;
            }
            """
        )

        self.assertNotIn("\tmovz w8, #1\n", asm)
```

- [x] **Step 2: Run the targeted test and verify it fails**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_dead_constant_for_folded_branch_is_not_materialized'
```

Expected: FAIL because after `CondBr` folding the now-dead integer constant definition is still emitted.

### Task 5: Implement Dead Constant Materialization Cleanup

**Files:**
- Modify: `compiler/src/lir/codegen.cpp`
- Test: `compiler/tests/test_o1_optimizations.py`

- [x] **Step 1: Extend the int-constant skip analysis to include dead defs**

In the current block-local int-constant skip collector, also mark integer constant defs with zero remaining uses as skippable.

- [x] **Step 2: Re-run the targeted test and verify it passes**

Run:

```bash
rtk proxy bash -lc 'cd compiler && cmake --build build'
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_dead_constant_for_folded_branch_is_not_materialized'
```

Expected: both commands exit 0.

### Task 6: Verify and Record the Second B5 Slice

**Files:**
- Modify: `reference/PHASE_B_PROGRESS.md`
- Modify: `docs/superpowers/plans/2026-05-13-phase-b5-const-cfg.md`
- Test: `compiler/tests/test_o1_optimizations.py`
- Test: `compiler/tests/test_o1_harness.py`

- [x] **Step 1: Update the Phase B progress document**

Extend the B5 entry to mention dead constant cleanup after folded branches.

- [x] **Step 2: Run focused regression coverage**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_harness.py'
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py'
rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/functional/21_if_test2.sy ../测试样例/functional/functional/22_if_test3.sy ../测试样例/functional/functional/26_while_test1.sy --compiler-arg -O1 --max-failures 1'
```

Expected: all commands exit 0.

- [x] **Step 3: Mark completed boxes and record observed outputs**

Record the exact command outputs and note whether B5 should continue into dead block removal or hand off to a more structural stage.

## Task 4-6 Progress Log

- 2026-05-13: Added `test_dead_constant_for_folded_branch_is_not_materialized`; the red run failed because after folding `CondBr(1)` to `Br`, the backend still emitted `movz w8, #1`.
- 2026-05-13: Extended the integer-constant skip path in `compiler/src/lir/codegen.cpp` so zero-use constant virtual-register definitions are not materialized.
- 2026-05-13: Verification results:
  - `rtk proxy bash -lc 'cd compiler && cmake --build build'` -> exit 0
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_dead_constant_for_folded_branch_is_not_materialized'` -> `Ran 1 test ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_harness.py'` -> `Ran 1 test ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py'` -> `Ran 13 tests ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/functional/21_if_test2.sy ../测试样例/functional/functional/22_if_test3.sy ../测试样例/functional/functional/26_while_test1.sy --compiler-arg -O1 --max-failures 1'` -> `summary: 3/3 passed`
- 2026-05-13: B5 now simplifies constant conditional branches and removes the dead integer constant materialization they leave behind; the next decision is whether to continue with dead block removal or switch to a more structural stage such as SSA/Mem2Reg planning.

### Task 7: Add the B5 Red Test for Unreachable Block Removal

**Files:**
- Modify: `compiler/tests/test_o1_optimizations.py`
- Test: `compiler/tests/test_o1_optimizations.py`

- [x] **Step 1: Add a failing regression test for unreachable block pruning**

Append this test:

```python
    def test_unreachable_block_after_folded_branch_is_removed(self):
        asm = compile_to_asm(
            """
            int main() {
              if (1) {
                return 7;
              }
              return 9;
            }
            """
        )

        self.assertNotIn(".Lmain_if.end1:\n", asm)
        self.assertNotIn("\tmovz w8, #9\n", asm)
```

- [x] **Step 2: Run the targeted test and verify it fails**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_unreachable_block_after_folded_branch_is_removed'
```

Expected: FAIL because the folded branch still leaves the unreachable successor block in the emitted HIR / assembly.

### Task 8: Implement Unreachable Block Pruning

**Files:**
- Modify: `compiler/src/opt/pass_manager.cpp`
- Test: `compiler/tests/test_o1_optimizations.py`

- [x] **Step 1: Add a tiny CFG reachability helper**

Add a helper that walks block successors from the entry block using:
- `Br` -> one successor
- `CondBr` -> two successors
- `Ret` -> no successor
- no terminator -> fall through to the next block index conservatively

- [x] **Step 2: Remove blocks not reachable from entry**

After block-local folding in `runO1`, prune unreachable blocks from `func.blocks` while preserving original order for the reachable subset.

- [x] **Step 3: Re-run the targeted test and verify it passes**

Run:

```bash
rtk proxy bash -lc 'cd compiler && cmake --build build'
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_unreachable_block_after_folded_branch_is_removed'
```

Expected: both commands exit 0.

### Task 9: Verify and Record the Third B5 Slice

**Files:**
- Modify: `reference/PHASE_B_PROGRESS.md`
- Modify: `docs/superpowers/plans/2026-05-13-phase-b5-const-cfg.md`
- Test: `compiler/tests/test_o1_optimizations.py`
- Test: `compiler/tests/test_o1_harness.py`

- [x] **Step 1: Update the Phase B progress document**

Extend the B5 entry to mention unreachable block pruning after constant branch folding.

- [x] **Step 2: Run focused regression coverage**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_harness.py'
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py'
rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/functional/21_if_test2.sy ../测试样例/functional/functional/22_if_test3.sy ../测试样例/functional/functional/26_while_test1.sy --compiler-arg -O1 --max-failures 1'
```

Expected: all commands exit 0.

- [x] **Step 3: Mark completed boxes and record observed outputs**

Record the exact command outputs and then decide whether B5 should stop here or whether the next major step should be SSA/Mem2Reg planning.

## Task 7-9 Progress Log

- 2026-05-13: Added `test_unreachable_block_after_folded_branch_is_removed`; the red run failed because after folding `if (1)` the unreachable successor block and its `movz w8, #9` payload still remained in the emitted assembly.
- 2026-05-13: Added `pruneUnreachableBlocks` to `compiler/src/opt/pass_manager.cpp`, using a minimal block reachability walk from entry over `Br` / `CondBr` / `Ret` edges and conservative fallthrough.
- 2026-05-13: Verification results:
  - `rtk proxy bash -lc 'cd compiler && cmake --build build'` -> exit 0
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_unreachable_block_after_folded_branch_is_removed'` -> `Ran 1 test ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_harness.py'` -> `Ran 1 test ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py'` -> `Ran 14 tests ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/functional/21_if_test2.sy ../测试样例/functional/functional/22_if_test3.sy ../测试样例/functional/functional/26_while_test1.sy --compiler-arg -O1 --max-failures 1'` -> `summary: 3/3 passed`
- 2026-05-13: B5 now covers constant branch folding, dead constant cleanup, and unreachable block pruning; further progress should likely move toward a more structural stage instead of stacking more ad-hoc block-local rewrites.
