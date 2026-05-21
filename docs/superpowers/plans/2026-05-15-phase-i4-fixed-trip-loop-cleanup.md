# Phase I4 Fixed-Trip Loop Cleanup Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Fold branch-local loads from uniform read-only constant tables so fixed-trip loop bodies stop reloading values that are already implied by the control-flow path.

**Architecture:** Extend O1 with a narrow CFG-aware constant-table load fold before the later scalar cleanup passes. The pass recognizes initialized read-only global `int` tables, derives exact or interval constraints for the index from a unique predecessor branch chain, folds only uniform intervals, and leaves non-uniform or merge-heavy shapes untouched.

**Tech Stack:** C++17 HIR optimizer in `compiler/src/opt/pass_manager.cpp`, Python unittest harness in `compiler/tests/test_o1_optimizations.py`, functional runner in `compiler/tests/run_cases.py`, benchmark harness in `compiler/tests/bench_cases.py`.

---

**Execution note (2026-05-15):** The first I4 experiment on branch-local uniform const-table load folding was made correct and regression-tested, but it was not kept on the mainline because `crypto-1` quick performance regressed materially. The current landed compiler state therefore remains the I3 baseline, and this plan now serves as a recorded rejected direction rather than an active landed slice.

### Task 1: Lock I4 Behavior

**Files:**
- Modify: `compiler/tests/test_o1_optimizations.py`

- [ ] **Step 1: Add branch-local uniform interval red test**

Add an analysis test with a read-only initialized global table and an `if/else` branch chain where `idx` is proven to be in `[0,4)` or `[4,8)`. Expect the branch-local `Load(GEP(table, idx))` to fold to constants `11` and `13`.

- [ ] **Step 2: Add non-uniform guard test**

Add a second analysis test where the proven interval is not uniform. Expect the load to remain.

- [ ] **Step 3: Add runtime-facing source test**

Add a source-level runtime/asm regression showing that an I3-staticized local table can feed I4 folding without changing behavior.

### Task 2: Implement Branch-Local Uniform Table Folding

**Files:**
- Modify: `compiler/src/opt/pass_manager.cpp`

- [ ] **Step 1: Collect read-only initialized global int tables**

Reuse `module.globalInits`, filter to integer arrays, and reject any global whose address (or derived GEP) is ever stored through.

- [ ] **Step 2: Infer branch-local index ranges**

Walk a block's unique predecessor chain, collect compare-vs-constant constraints for the same scalar source, and derive an interval `[lo, hi)`.

- [ ] **Step 3: Fold exact or interval-uniform loads**

For `Load(GEP(base, idx))`, if `base` is a read-only initialized table and either:

- `idx` is an exact constant, or
- `idx`'s proven interval is fully inside the table and every element in that interval is the same

replace the load with an integer constant and rely on existing cleanup passes for the rest.

### Task 3: Verify And Record I4 Slice

**Files:**
- Modify: `reference/PHASE_I_PROGRESS.md`
- Modify: `reference/architecture/ARCHITECTURE.md`

- [ ] **Step 1: Run targeted O1 tests**

Run the new I4 tests together with the recent I1-I4 O1 slice.

- [ ] **Step 2: Fresh build**

Build with the same `/tmp/arm_xjx_build` fallback if the old `compiler/build` dependency state still misbehaves.

- [ ] **Step 3: Functional correctness**

Run both functional suites under `-O1`.

- [ ] **Step 4: Quick benchmark**

Run `crypto-1` and `crc1` quick again into a temporary output dir and compare against `i3_quick`. If the experiment is rejected, clean the temporary benchmark output afterward.
