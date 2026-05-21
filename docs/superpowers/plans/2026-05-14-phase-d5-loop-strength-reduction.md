# Phase D5 Loop Strength Reduction Entry Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Continue Phase D by reducing repeated loop-body address arithmetic, starting with the narrowest profitable induction/address update shape that can be rewritten into a carried pointer or incremented address form.

**Architecture:** Phase D3 and D4 already shrank loop CFG noise and hoisted obvious invariant setup. The next profitable loop slice is to stop recomputing the same base+scaled-index address from scratch each iteration when the address can be advanced incrementally. Keep the scope intentionally narrow: start with a simple single-index linear array walk and reduce its repeated `GEP` / shift-add pattern into a cheaper carried address/update shape. Do not jump straight to full generalized LSR yet.

**Tech Stack:** C++17 compiler implementation, Python 3 unittest regression harness, HIR/loop utilities in `compiler/src/opt/pass_manager.cpp`, docs in `reference/` and `docs/superpowers/plans/`.

---

## File Structure

- Modify: `compiler/src/opt/pass_manager.cpp`
- Modify: `compiler/tests/test_o1_optimizations.py`
- Modify: `reference/architecture/ARCHITECTURE.md`
- Modify: `docs/superpowers/plans/2026-05-14-phase-d5-loop-strength-reduction.md`

### Task 1: Add the Red Test for Repeated Linear GEP Computation

**Files:**
- Modify: `compiler/tests/test_o1_optimizations.py`
- Test: `compiler/tests/test_o1_optimizations.py`

- [x] **Step 1: Add a failing regression**

Create a loop-shaped HIR or source-level case where each iteration recomputes the same `base + i*4` style array address from scratch, and assert that O1 should no longer leave the full repeated address computation pattern inside the loop body.

- [x] **Step 2: Run the targeted test and verify it fails**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.<new_loop_strength_reduction_test>'
```

Expected: FAIL.

### Task 2: Implement The Narrowest Strength Reduction Slice

**Files:**
- Modify: `compiler/src/opt/pass_manager.cpp`
- Test: `compiler/tests/test_o1_optimizations.py`

- [x] **Step 1: Reduce repeated linear address setup**

Implement the smallest safe transformation that carries or incrementally updates the address instead of rebuilding it from base + scaled index every iteration.

- [x] **Step 2: Re-run the targeted test and verify it passes**

Run the new targeted test and confirm the repeated linear GEP computation has been reduced.

### Task 3: Verify Sequentially And Leave The Next Handoff

**Files:**
- Modify: `reference/architecture/ARCHITECTURE.md`
- Modify: `docs/superpowers/plans/2026-05-14-phase-d5-loop-strength-reduction.md`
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

Record the exact outputs here and leave the next handoff aimed at the next highest-value loop/scalar optimization after the first strength-reduction slice.

## Progress Log

- 2026-05-14: Added `test_linear_gep_is_strength_reduced_into_address_phi`; this exposed the real D5 gap, because the current O1 path still rebuilt `GEP(base, i)` inside the loop body every iteration.
- 2026-05-14: Implemented a narrow `reduceLinearLoopGeps(func)` pass for the simplest supported shape: a linear single-index array walk with `i = i + 1`, where the repeated address computation can become an address `Phi` plus incremental `GEP(addr, 1)`.
- 2026-05-14: While landing D5, zero-fill loop recognition briefly regressed because it still assumed the original body-local `GlobalAddr + GEP(base, i)` shape; the pass ordering and pattern matching were adjusted so the more specific zero-fill idiom still fires before generic strength reduction.
- 2026-05-14: Targeted results:
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_linear_gep_is_strength_reduced_into_address_phi'` -> `Ran 1 test ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_zero_fill_loop_avoids_element_by_element_stores'` -> `Ran 1 test ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_loop_invariant_globaladdr_is_hoisted_out_of_loop'` -> `Ran 1 test ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_empty_loop_trampoline_is_collapsed'` -> `Ran 1 test ... OK`
- 2026-05-14: Fresh sequential verification results:
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_harness.py && python3 tests/test_o1_optimizations.py && python3 tests/run_cases.py ../测试样例/functional/functional/26_while_test1.sy --compiler-arg -O1 --max-failures 1'` -> `Ran 1 test ... OK`, `Ran 63 tests ... OK`, `summary: 1/1 passed`
