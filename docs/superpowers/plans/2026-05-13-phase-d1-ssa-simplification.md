# Phase D1 SSA Simplification And Cleanup Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Start the first post-Phase-C construction slice by turning the current Mem2Reg/loop-rename foundation into a cleaner SSA optimization substrate: broader phi simplification, trivial branch-fold propagation through phi users, and stronger cleanup before codegen.

**Architecture:** Phase C finished the basic ability to construct and preserve `Phi` across a wide set of scalar and loop-carried shapes. The next major step is to make that SSA form pay rent: simplify trivial or degenerate `Phi` nodes more aggressively, eliminate dead phi/copy fallout earlier, and reduce the amount of avoidable SSA noise that later scalar and loop passes would otherwise have to work around. Keep the slice conservative and local: improve SSA simplification quality first, before attempting a larger scalar optimization pass such as LICM or generalized loop strength reduction.

**Tech Stack:** C++17 compiler implementation, Python 3 unittest regression harness, HIR/SSA utilities in `compiler/src/opt/pass_manager.cpp`, progress/docs in `reference/` and `docs/superpowers/plans/`.

---

## File Structure

- Modify: `compiler/src/opt/pass_manager.cpp`
- Modify: `compiler/tests/test_o1_optimizations.py`
- Modify: `reference/architecture/ARCHITECTURE.md`
- Modify: `reference/PHASE_C_PROGRESS.md`
- Modify: `docs/superpowers/plans/2026-05-13-phase-d1-ssa-simplification.md`

### Task 1: Add the Red Test for Phi-of-Phi Simplification

**Files:**
- Modify: `compiler/tests/test_o1_optimizations.py`
- Test: `compiler/tests/test_o1_optimizations.py`

- [x] **Step 1: Add a failing preview regression**

Create a hand-written HIR shape where:

- one merge creates `phi0`
- a later merge consumes `phi0` and one equivalent incoming value
- the later `Phi` is semantically trivial after substitutions but currently survives

The test should assert that `previewMem2RegForTesting(func)` no longer leaves the later redundant `Phi` in the resulting HIR.

- [x] **Step 2: Run the targeted test and verify it fails**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.<new_phi_of_phi_test>'
```

Expected: FAIL, proving the current simplifier still misses a broader trivial-phi case.

### Task 2: Add the Red Test for Dead Exit-Only Phi/Copy Debris

**Files:**
- Modify: `compiler/tests/test_o1_optimizations.py`
- Test: `compiler/tests/test_o1_optimizations.py`

- [x] **Step 1: Add a failing preview/lowering regression**

Create a shape where a `Phi` becomes dead after constant branch folding or after a return value rewrite, but the current preview/lowering path still leaves an avoidable `Phi` or `Copy` artifact behind.

- [x] **Step 2: Run the targeted test and verify it fails**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.<new_dead_phi_copy_test>'
```

Expected: FAIL.

### Task 3: Implement Broader SSA Simplification

**Files:**
- Modify: `compiler/src/opt/pass_manager.cpp`
- Test: `compiler/tests/test_o1_optimizations.py`

- [x] **Step 1: Broaden phi simplification**

Extend the current trivial-phi simplifier so it can collapse:

- phi-of-same-value after transitive substitution
- phi-of-phi cases that reduce to a single incoming value
- simple same-value cases after earlier replacement propagation

- [x] **Step 2: Strengthen cleanup after simplification**

Make sure dead `Phi` / `Copy` artifacts are removed after the broader simplification pass, both in preview and the production `runO1` path.

- [x] **Step 3: Re-run targeted tests and verify they pass**

Run the new targeted SSA simplification regressions and confirm they pass.

### Task 4: Verify Sequentially And Update The Phase Handoff

**Files:**
- Modify: `reference/architecture/ARCHITECTURE.md`
- Modify: `docs/superpowers/plans/2026-05-13-phase-d1-ssa-simplification.md`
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

- [x] **Step 2: Update phase handoff docs**

Record the exact outputs here and update `reference/architecture/ARCHITECTURE.md` / progress notes so the project has a clear “post-Phase-C” execution story.

## Progress Log

- 2026-05-13: Added `test_phi_of_phi_is_simplified_in_preview`; the red run failed, confirming the current simplifier still left a later redundant `Phi` after upstream substitutions had collapsed the earlier merge.
- 2026-05-13: Added an initial dead-phi/copy-debris regression and then tightened it to the real design boundary: lowering is still allowed to emit the two necessary predecessor `Copy` instructions, but should not keep a redundant copy chain or extra debris beyond that.
- 2026-05-13: Broadened the SSA simplification path by:
  - letting `promoteAcyclicScalarAllocas` carry outgoing alias replacements into single-predecessor successor blocks
  - extending `simplifyTrivialPhiNodes` with transitive replacement resolution and a broader same-simplified-value fold
  - running `eliminateDeadPhiNodes` after preview phi lowering cleanup so lowering tests observe the reduced debris state
- 2026-05-13: Targeted results:
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_phi_of_phi_is_simplified_in_preview'` -> `Ran 1 test ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_dead_phi_copy_chain_debris_is_removed_after_preview_lowering'` -> `Ran 1 test ... OK`
- 2026-05-13: Fresh sequential verification results:
  - `rtk proxy bash -lc 'cd compiler && cmake --build build'` -> `[100%] Built target compiler`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_harness.py'` -> `Ran 1 test ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py'` -> `Ran 55 tests ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/functional/26_while_test1.sy --compiler-arg -O1 --max-failures 1'` -> `summary: 1/1 passed`
