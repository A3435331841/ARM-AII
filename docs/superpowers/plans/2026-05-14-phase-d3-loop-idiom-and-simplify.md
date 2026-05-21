# Phase D3 Loop Simplification And Loop Idiom Entry Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Start the first higher-value post-SSA optimization slice by simplifying loop structure further and recognizing the easiest profitable loop idiom already exposed by the cleaned-up HIR CFG.

**Architecture:** Phase C and the early D slices have now made the HIR CFG and SSA/value flow substantially cleaner. The next leverage point is no longer more local cleanup; it is to turn that cleaner CFG into simpler loops. This slice should stay focused and pragmatic: normalize obvious loop structure and recognize the easiest low-risk loop idiom already mentioned in the architecture notes, such as a straightforward zero-initialization loop that can be represented more compactly. Do not jump straight to full LICM or generalized strength reduction yet.

**Tech Stack:** C++17 compiler implementation, Python 3 unittest regression harness, HIR/SSA/CFG utilities in `compiler/src/opt/pass_manager.cpp`, docs in `reference/` and `docs/superpowers/plans/`.

---

## File Structure

- Modify: `compiler/src/opt/pass_manager.cpp`
- Modify: `compiler/tests/test_o1_optimizations.py`
- Modify: `reference/architecture/ARCHITECTURE.md`
- Modify: `docs/superpowers/plans/2026-05-14-phase-d3-loop-idiom-and-simplify.md`

### Task 1: Add the Red Test for a Simple Loop Idiom

**Files:**
- Modify: `compiler/tests/test_o1_optimizations.py`
- Test: `compiler/tests/test_o1_optimizations.py`

- [x] **Step 1: Add a failing regression**

Create the simplest loop-shaped HIR or source-level case that repeatedly stores zero through a straightforward scalar/array iteration pattern, and assert that the O1 path simplifies the loop body representation compared with the current instruction-by-instruction form.

- [x] **Step 2: Run the targeted test and verify it fails**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.<new_loop_idiom_test>'
```

Expected: FAIL.

### Task 2: Add the Red Test for Basic Loop-Structure Simplification

**Files:**
- Modify: `compiler/tests/test_o1_optimizations.py`
- Test: `compiler/tests/test_o1_optimizations.py`

- [x] **Step 1: Add a failing regression**

Create a loop shape where a newly-collapsed CFG still leaves an avoidable loop-side trampoline or structurally redundant block, and assert that the O1 loop-cleanup pass removes or bypasses it.

- [x] **Step 2: Run the targeted test and verify it fails**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.<new_loop_structure_cleanup_test>'
```

Expected: FAIL.

### Task 3: Implement The Minimal Loop Simplification Slice

**Files:**
- Modify: `compiler/src/opt/pass_manager.cpp`
- Test: `compiler/tests/test_o1_optimizations.py`

- [x] **Step 1: Add loop-structure cleanup**

Implement the smallest safe loop-side CFG cleanup needed by the new regressions.

- [x] **Step 2: Add the first loop-idiom recognition**

Implement the narrowest profitable loop idiom supported by the chosen red test, keeping the scope intentionally small.

- [x] **Step 3: Re-run targeted tests and verify they pass**

Run the new loop simplification / idiom regressions and confirm they pass.

### Task 4: Verify Sequentially And Update The Handoff

**Files:**
- Modify: `reference/architecture/ARCHITECTURE.md`
- Modify: `docs/superpowers/plans/2026-05-14-phase-d3-loop-idiom-and-simplify.md`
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

- [x] **Step 2: Update docs for the next D slice**

Record the exact outputs here and leave the next handoff aimed at the next highest-value scalar/loop optimization after the first loop simplification slice.

## Progress Log

- 2026-05-14: Added `test_empty_loop_trampoline_is_collapsed`; this exposed a real D3 gap, because the current O1 path would fold branches and prune unreachable blocks but still leave an empty loop-side trampoline block in place.
- 2026-05-14: Added `test_zero_fill_loop_avoids_element_by_element_stores`; this exposed the first real loop idiom gap, because O1 still emitted element-by-element stores for a trivial zero-fill loop over a global `int` array.
- 2026-05-14: Implemented `collapseSelfLoopTrampolineBlocks(func)` for the narrow loop-side trampoline shape, and narrowed `collapseTrivialBranchOnlyBlocks(func)` so it no longer accidentally erases loop headers/latches that existing loop-rename tests still need to observe.
- 2026-05-14: Added a narrow HIR-side zero-fill loop recognizer that rewrites `i=0; while (i<N) arr[i]=0; i=i+1;` on a global `int` array to `GlobalAddr + MemZero + Br end`, which codegen already lowers to `memset`.
- 2026-05-14: While landing the D3 CFG cleanup, a couple of older `runO1` structural tests had to be made more robust by locating blocks by `label` instead of by fixed vector position, because CFG cleanup legitimately changes block layout.
- 2026-05-14: Fresh sequential verification results:
  - `rtk proxy bash -lc 'cd compiler && cmake --build build'` -> `[100%] Built target compiler`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_harness.py'` -> `Ran 1 test ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py'` -> `Ran 61 tests ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/functional/26_while_test1.sy --compiler-arg -O1 --max-failures 1'` -> `summary: 1/1 passed`
