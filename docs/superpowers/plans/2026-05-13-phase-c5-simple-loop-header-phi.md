# Phase C5 Simple Loop Header Phi Mem2Reg Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Extend Phase C beyond loop-free C4 coverage by promoting the narrowest loop-carried scalar local shape with a real loop-header `Phi`, so simple `while` induction-like locals stop falling back to stack traffic.

**Architecture:** Keep the slice intentionally small. Add one new loop-aware promotion pass for a very narrow reducible-loop pattern: one scalar alloca, one preheader incoming value, one loop-header backedge value, one header `Phi`, and a single latch backedge. Reuse the existing first-class `Phi` representation and existing lowering/codegen path instead of inventing a parallel mechanism. This is not full SSA rename yet; it is the first loop-aware foothold that makes the later rename phase concrete.

**Tech Stack:** C++17 compiler implementation, Python 3 unittest regression harness, HIR/SSA utilities in `compiler/src/opt/pass_manager.cpp`, Phase C progress docs in `reference/` and `docs/superpowers/plans/`.

---

## File Structure

- Modify: `compiler/src/opt/pass_manager.cpp`
- Modify: `compiler/tests/test_o1_optimizations.py`
- Modify: `reference/PHASE_C_PROGRESS.md`
- Modify: `docs/superpowers/plans/2026-05-13-phase-c5-simple-loop-header-phi.md`

### Task 1: Add the C5 Red Test for a Simple Loop-Carried Scalar

**Files:**
- Modify: `compiler/tests/test_o1_optimizations.py`
- Test: `compiler/tests/test_o1_optimizations.py`

- [x] **Step 1: Add a failing analysis regression test**

Create a `run_analysis_harness(...)` test that builds a narrow loop HIR by hand:

```c
int x;
x = 0;
while (x < 3) {
  x = x + 1;
}
return x;
```

Recommended block shape:
- `entry` stores the initial `0` and branches to `header`
- `header` loads `x`, compares against `3`, and branches to `body` or `exit`
- `body` loads `x`, computes `x + 1`, stores it, and branches back to `header`
- `exit` loads `x` and returns it

The test should run `opt::previewMem2RegForTesting(func)` and assert:

```cpp
bool saw_phi = false;
for (const auto& instr : promoted.blocks[1].instrs) {
    if (instr.op == hir::Op::Phi) saw_phi = true;
    if (instr.op == hir::Op::Load || instr.op == hir::Op::Store) return 1;
}
if (!saw_phi) return 2;
for (const auto& block : promoted.blocks) {
    for (const auto& instr : block.instrs) {
        if (instr.op == hir::Op::Load || instr.op == hir::Op::Store) return 3;
    }
}
```

- [x] **Step 2: Run the targeted test and verify it fails**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_preview_mem2reg_promotes_simple_loop_header_phi'
```

Expected: FAIL, because current preview/production passes still bail out on backedge CFGs.

### Task 2: Implement the Narrow Loop Header Phi Promotion

**Files:**
- Modify: `compiler/src/opt/pass_manager.cpp`
- Test: `compiler/tests/test_o1_optimizations.py`

- [x] **Step 1: Add a minimal loop-aware scalar promotion pass**

Implement a new helper in `compiler/src/opt/pass_manager.cpp` that only handles the narrow C5 shape:

- scalar alloca candidate only
- loop header with exactly two predecessors
- exactly one predecessor is a backedge
- a single incoming value from the non-backedge predecessor
- a single updated value carried by the latch predecessor
- loop exit reached directly from the header

The pass should:
- create one header `Phi`
- replace header/body/exit loads with the appropriate current SSA value
- remove the matched `Alloca/Load/Store` traffic for that candidate
- leave unsupported loop shapes unchanged

- [x] **Step 2: Wire the pass into preview and production O1**

Call the new helper from both:

```cpp
hir::Function previewMem2RegForTesting(hir::Function func)
void PassManager::runO1(hir::Module& module)
```

before the later acyclic/single-block cleanup passes.

- [x] **Step 3: Re-run the targeted test and verify it passes**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_preview_mem2reg_promotes_simple_loop_header_phi'
```

Expected: PASS.

### Task 3: Prove the Production O1 Path Keeps the Loop Phi Alive

**Files:**
- Modify: `compiler/tests/test_o1_optimizations.py`
- Test: `compiler/tests/test_o1_optimizations.py`

- [x] **Step 1: Add a production-path regression test**

Create a second `run_analysis_harness(...)` test that builds the same loop HIR inside a `hir::Module`, runs `opt::PassManager pm; pm.runO1(mod);`, and asserts:

```cpp
const auto& header = mod.funcs[0].blocks[1];
if (header.instrs.empty() || header.instrs[0].op != hir::Op::Phi) return 1;
for (const auto& block : mod.funcs[0].blocks) {
    for (const auto& instr : block.instrs) {
        if (instr.op == hir::Op::Load || instr.op == hir::Op::Store) return 2;
    }
}
```

- [x] **Step 2: Run the targeted production-path test**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_run_o1_promotes_simple_loop_header_phi'
```

Expected: PASS.

### Task 4: Verify and Record the C5 Slice

**Files:**
- Modify: `reference/PHASE_C_PROGRESS.md`
- Modify: `docs/superpowers/plans/2026-05-13-phase-c5-simple-loop-header-phi.md`
- Test: `compiler/tests/test_o1_harness.py`
- Test: `compiler/tests/test_o1_optimizations.py`
- Test: `compiler/tests/run_cases.py`

- [x] **Step 1: Update the Phase C progress document**

Record that Phase C has crossed from loop-free C4 into the first narrow loop-aware Mem2Reg foothold, and state clearly that this is still not a general rename solution.

- [x] **Step 2: Run sequential verification**

Run:

```bash
rtk proxy bash -lc 'cd compiler && cmake --build build'
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_harness.py'
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py'
rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/functional/26_while_test1.sy --compiler-arg -O1 --max-failures 1'
```

Expected: all commands exit 0.

- [x] **Step 3: Mark completed boxes and record outputs**

Record the exact outputs and, following the team pattern, identify the next-stage handoff plan that should be written immediately after this C5 slice lands.

## Progress Log

- 2026-05-13: Added `test_preview_mem2reg_promotes_simple_loop_header_phi` to prove the current Phase C pipeline still bailed on the narrowest loop-carried scalar shape.
- 2026-05-13: Red run:
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_preview_mem2reg_promotes_simple_loop_header_phi'` -> `FAILED (failures=1)`
- 2026-05-13: Added `promoteSimpleLoopHeaderPhiAllocas` in `compiler/src/opt/pass_manager.cpp` for the narrow `preheader -> header(cond) -> body(latch) -> header` scalar shape, and wired it into both `previewMem2RegForTesting` and `PassManager::runO1`.
- 2026-05-13: Green runs:
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_preview_mem2reg_promotes_simple_loop_header_phi'` -> `Ran 1 test ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_run_o1_promotes_simple_loop_header_phi'` -> `Ran 1 test ... OK`
- 2026-05-13: Fresh sequential verification results:
  - `rtk proxy bash -lc 'cd compiler && cmake --build build'` -> `[100%] Built target compiler`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_harness.py'` -> `Ran 1 test ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py'` -> `Ran 37 tests ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/functional/26_while_test1.sy --compiler-arg -O1 --max-failures 1'` -> `summary: 1/1 passed`
- 2026-05-13: Following the team pattern, the next-stage handoff plan should be written immediately after this slice; that handoff is `docs/superpowers/plans/2026-05-13-phase-c6-loop-rename-foundation.md`.
