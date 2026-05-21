# Phase F4 Broader Pure Invariant Motion Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Let the existing narrow LICM output feed zero-fill as well as LSR, so loops with hoisted invariant row-base addresses can collapse into `MemZero`.

**Architecture:** Keep Phase F focused on pass cooperation quality rather than a new generalized LICM framework. Reuse the current early zero-fill attempt, then rerun zero-fill after LICM and before the final LSR re-sweep. Broaden the zero-fill matcher only enough to accept preheader-provided invariant base addresses and foldable `0` / `1` helper regs.

**Tech Stack:** C++17 compiler implementation, Python 3 unittest regression harness, shared loop utilities in `compiler/src/opt/pass_manager.cpp`, docs in `reference/` and `docs/superpowers/`.

---

## File Structure

- Modify: `compiler/src/opt/pass_manager.cpp`
- Modify: `compiler/tests/test_o1_optimizations.py`
- Modify: `reference/PHASE_F_PROGRESS.md`
- Modify: `reference/architecture/ARCHITECTURE.md`
- Modify: `docs/superpowers/plans/2026-05-14-phase-f4-broader-pure-invariant-motion.md`

### Task 1: Add The Red Regressions For LICM-To-ZeroFill Cooperation

**Files:**
- Modify: `compiler/tests/test_o1_optimizations.py`
- Test: `compiler/tests/test_o1_optimizations.py`

- [ ] **Step 1: Add an asm regression for invariant row-base zero-fill**
- [x] **Step 1: Add an asm regression for invariant row-base zero-fill**

Compile a loop that writes `0` across `arr[row][i]` with a constant row index and assert O1 now lowers it to `memset` instead of keeping the element-by-element loop body.

- [ ] **Step 2: Add a runtime regression for the widened memset path**
- [x] **Step 2: Add a runtime regression for the widened memset path**

Check that zeroing one row leaves adjacent row contents unchanged.

- [ ] **Step 3: Run the targeted tests and verify they fail**
- [x] **Step 3: Run the targeted tests and verify they fail**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_invariant_row_base_zero_fill_avoids_element_by_element_stores O1OptimizationAsmTest.test_invariant_row_base_zero_fill_preserves_runtime'
```

Expected: FAIL.

### Task 2: Reuse Narrow LICM Output In Zero-Fill

**Files:**
- Modify: `compiler/src/opt/pass_manager.cpp`
- Test: `compiler/tests/test_o1_optimizations.py`

- [ ] **Step 1: Broaden the zero-fill matcher for preheader-provided helpers**
- [x] **Step 1: Broaden the zero-fill matcher for preheader-provided helpers**

Accept stored zero values and unit-step helpers when their regs fold to integer `0` / `1`, even if those defs were hoisted to the preheader.

- [ ] **Step 2: Accept preheader invariant base addresses**
- [x] **Step 2: Accept preheader invariant base addresses**

Allow the zero-fill data `GEP(base, induction)` to use a base reg already defined in the preheader, while keeping the existing body-local `GlobalAddr` clone path for the simple case.

- [ ] **Step 3: Rerun zero-fill after LICM and prune dead loops before the final LSR sweep**
- [x] **Step 3: Rerun zero-fill after LICM and prune dead loops before the final LSR sweep**

Keep the pipeline conservative and avoid letting later loop passes walk dead skeletons created by the second zero-fill attempt.

- [ ] **Step 4: Re-run the targeted tests and verify they pass**
- [x] **Step 4: Re-run the targeted tests and verify they pass**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_invariant_row_base_zero_fill_avoids_element_by_element_stores O1OptimizationAsmTest.test_invariant_row_base_zero_fill_preserves_runtime'
```

Expected: all listed tests pass.

### Task 3: Verify Sequentially And Update The Phase F Handoff

**Files:**
- Modify: `reference/PHASE_F_PROGRESS.md`
- Modify: `reference/architecture/ARCHITECTURE.md`
- Modify: `docs/superpowers/plans/2026-05-14-phase-f4-broader-pure-invariant-motion.md`
- Test: `compiler/tests/test_o1_harness.py`
- Test: `compiler/tests/test_o1_optimizations.py`
- Test: `compiler/tests/run_cases.py`

- [ ] **Step 1: Run sequential verification**
- [x] **Step 1: Run sequential verification**

Run:

```bash
rtk proxy bash -lc 'cd compiler && cmake --build build'
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_harness.py'
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py'
rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/functional/26_while_test1.sy --compiler-arg -O1 --max-failures 1'
```

Expected: all commands exit 0.

- [ ] **Step 2: Update docs with the exact verified state and the next Phase F candidate**
- [x] **Step 2: Update docs with the exact verified state and the next Phase F candidate**

Record the fresh outputs, note the new LICM-to-zero-fill cooperation boundary, and leave the next handoff aimed at the remaining Phase F audit / hotspot alignment work.

---

## Progress Log

- 2026-05-14: Phase F4 is scoped as pass-cooperation work, not a generalized LICM rewrite.
- 2026-05-14: The concrete target is to let hoisted invariant row-base addresses feed zero-fill, not only the second LSR sweep.
- 2026-05-14: Added `test_invariant_row_base_zero_fill_avoids_element_by_element_stores` and `test_invariant_row_base_zero_fill_preserves_runtime` to lock the missing LICM-to-zero-fill cooperation boundary.
- 2026-05-14: Red verification ran first and failed as expected:

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_invariant_row_base_zero_fill_avoids_element_by_element_stores O1OptimizationAsmTest.test_invariant_row_base_zero_fill_preserves_runtime'
```

Observed result:

- `F.` with the asm regression failing because the loop still lowered to an element-by-element body instead of `memset`

- 2026-05-14: Broadened `recognizeZeroFillLoops` so it now accepts:
  - stored zero regs that fold to integer `0`
  - step helpers that fold to integer `1`
  - invariant base regs already materialized in the preheader, including LICM-hoisted row-base `GEP`
- 2026-05-14: Kept the existing direct `GlobalAddr` clone path for the simple case, but no longer require all supported bases to still be body-local `GlobalAddr`.
- 2026-05-14: Re-ran `recognizeZeroFillLoops(func)` after narrow LICM, then pruned unreachable blocks before the final LSR sweep so the newly recognized `MemZero` path does not leave dead loop skeletons for later passes.
- 2026-05-14: Root-cause debugging during implementation found two concrete issues:
  - the old zero-fill matcher still had a hardcoded body-length gate that rejected the smaller post-LICM loop body
  - targeted test runs before rebuilding were accidentally still exercising the previously built compiler binary, so the fix cycle was validated only after a fresh sequential build
- 2026-05-14: Targeted green verification after implementation:

```bash
rtk proxy bash -lc 'cd compiler && cmake --build build'
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_invariant_row_base_zero_fill_avoids_element_by_element_stores O1OptimizationAsmTest.test_invariant_row_base_zero_fill_preserves_runtime'
```

Observed result:

- build: `[100%] Built target compiler`
- targeted tests: `Ran 2 tests in 0.435s ... OK`

- 2026-05-14: Neighbor regression sweep after the F4 change:

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_zero_fill_loop_avoids_element_by_element_stores O1OptimizationAsmTest.test_zero_fill_loop_with_inclusive_bound_avoids_element_by_element_stores O1OptimizationAsmTest.test_negated_forward_guard_zero_fill_avoids_element_by_element_stores O1OptimizationAsmTest.test_preheader_bound_expr_zero_fill_avoids_element_by_element_stores O1OptimizationAsmTest.test_invariant_row_base_zero_fill_avoids_element_by_element_stores O1OptimizationAsmTest.test_linear_gep_is_strength_reduced_into_address_phi O1OptimizationAsmTest.test_invariant_row_base_gep_is_hoisted_and_then_strength_reduced O1OptimizationAsmTest.test_preheader_bound_copy_linear_gep_is_strength_reduced_into_address_phi O1OptimizationAsmTest.test_branch_inverted_forward_guard_linear_gep_is_strength_reduced_into_address_phi'
```

Observed result:

- `Ran 9 tests in 47.300s ... OK`

- 2026-05-14: Fresh sequential verification that closed F4:

```bash
rtk proxy bash -lc 'cd compiler && cmake --build build'
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_harness.py'
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py'
rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/functional/26_while_test1.sy --compiler-arg -O1 --max-failures 1'
```

Observed result:

- build: `[100%] Built target compiler`
- harness: `Ran 1 test in 2.918s ... OK`
- optimization suite: `Ran 87 tests in 658.447s ... OK`
- functional spot check: `summary: 1/1 passed`

- 2026-05-14: Next handoff is now `F5: Phase F Audit And Hotspot Alignment`, with `Phase F` implementation work complete through `F4`.
