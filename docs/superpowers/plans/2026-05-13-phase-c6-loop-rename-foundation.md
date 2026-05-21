# Phase C6 Loop Rename Foundation Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Move beyond the narrow C5 single-header/single-latch shortcut by introducing the first more general loop-aware SSA rename foundation for scalar allocas in reducible loops.

**Architecture:** Treat C5 as a foothold, not the final shape. The next stage should stop adding one-off loop patterns and start building a more principled loop-aware rename path: explicit header `Phi` placement for chosen scalar candidates, a rename environment that survives backedges, and conservative guards for unsupported multi-exit / multi-latch cases. This stage is still not “full LLVM-style mem2reg”, but it should start replacing the current special-case loop shortcut with a reusable mechanism.

**Tech Stack:** C++17 compiler implementation, Python 3 unittest regression harness, HIR/SSA utilities in `compiler/src/opt/pass_manager.cpp`, Phase C progress docs in `reference/` and `docs/superpowers/plans/`.

---

## File Structure

- Modify: `compiler/src/opt/pass_manager.cpp`
- Modify: `compiler/tests/test_o1_optimizations.py`
- Modify: `reference/PHASE_C_PROGRESS.md`
- Modify: `docs/superpowers/plans/2026-05-13-phase-c6-loop-rename-foundation.md`

### Task 1: Add the C6 Red Test for a Broader Reducible Loop

**Files:**
- Modify: `compiler/tests/test_o1_optimizations.py`
- Test: `compiler/tests/test_o1_optimizations.py`

- [x] **Step 1: Add a failing analysis regression test**

Create a loop HIR shape that is strictly broader than C5:

- still one loop header and one backedge
- but the body contains an extra dominated block or an in-loop branch fan-out before the latch
- the scalar local is read in both the header and a dominated in-loop block, then updated before the backedge

The test should assert that `previewMem2RegForTesting(func)` removes the candidate’s `Load/Store` traffic and keeps a header `Phi`.

- [x] **Step 2: Run the targeted test and verify it fails**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.<new_c6_loop_test>'
```

Expected: FAIL, proving C5’s narrow shortcut does not yet generalize to the next reducible-loop shape.

### Task 2: Introduce a More Reusable Loop Rename Skeleton

**Files:**
- Modify: `compiler/src/opt/pass_manager.cpp`
- Test: `compiler/tests/test_o1_optimizations.py`

- [x] **Step 1: Refactor the loop-aware path around a rename environment**

Replace or subsume the current narrow C5 loop shortcut with a more general internal shape:

- precompute chosen loop header `Phi` destinations
- carry a current SSA value per candidate through a conservative walk of the reducible loop region
- distinguish header incoming value, in-loop current value, and latch outgoing value explicitly

- [x] **Step 2: Keep conservative guards**

Still bail out on:

- multiple latches
- irreducible CFG
- address-escaping allocas
- multiple exits if the rename logic cannot yet represent them safely

- [x] **Step 3: Re-run the targeted test and verify it passes**

Run the new targeted C6 test and confirm the broader reducible-loop shape now promotes correctly.

### Task 3: Verify Production O1 and Update Phase Docs

**Files:**
- Modify: `compiler/tests/test_o1_optimizations.py`
- Modify: `reference/PHASE_C_PROGRESS.md`
- Modify: `docs/superpowers/plans/2026-05-13-phase-c6-loop-rename-foundation.md`

- [x] **Step 1: Add a production-path regression**

Mirror the preview test with a `PassManager::runO1(mod)` structural assertion so the production O1 path is verified, not just the preview helper.

- [x] **Step 2: Run sequential verification**

Run:

```bash
rtk proxy bash -lc 'cd compiler && cmake --build build'
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_harness.py'
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py'
rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/functional/26_while_test1.sy --compiler-arg -O1 --max-failures 1'
```

Expected: all commands exit 0.

- [x] **Step 3: Record outputs and create the next handoff**

Update `PHASE_C_PROGRESS.md`, record the exact verification outputs here, and immediately write the next-stage handoff plan after this C6 slice lands.

## Progress Log

- 2026-05-13: Added `test_preview_mem2reg_promotes_loop_with_intermediate_body_block` to prove C5 still failed on a reducible loop where `header` flows through an extra dominated body block before reaching the single latch.
- 2026-05-13: Red run:
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_preview_mem2reg_promotes_loop_with_intermediate_body_block'` -> `FAILED (failures=1)`
- 2026-05-13: Generalized `promoteSimpleLoopHeaderPhiAllocas` so the loop-aware path now accepts a small header-dominated, backedge-free body region ending in a single latch, instead of requiring `header` to jump directly to `latch`.
- 2026-05-13: Green runs:
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_preview_mem2reg_promotes_loop_with_intermediate_body_block'` -> `Ran 1 test ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_run_o1_promotes_loop_with_intermediate_body_block'` -> `Ran 1 test ... OK`
- 2026-05-13: Fresh sequential verification results:
  - `rtk proxy bash -lc 'cd compiler && cmake --build build'` -> `[100%] Built target compiler`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_harness.py'` -> `Ran 1 test ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py'` -> `Ran 39 tests ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/functional/26_while_test1.sy --compiler-arg -O1 --max-failures 1'` -> `summary: 1/1 passed`
- 2026-05-13: Following the team pattern, the next-stage handoff plan should be written immediately after this slice; that handoff is `docs/superpowers/plans/2026-05-13-phase-c7-branchy-loop-rename.md`.
