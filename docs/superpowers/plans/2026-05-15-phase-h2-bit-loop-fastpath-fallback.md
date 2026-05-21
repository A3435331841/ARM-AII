# Phase H2 Bit Loop Fastpath Fallback Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Make G5 bit-loop optimization contest-compliant and semantically safe for negative inputs by adding a guarded non-negative fast path with an original-loop fallback.

**Architecture:** Keep the structural bit-loop recognizer, but stop replacing the whole helper body unconditionally. For matched helpers, prepend a branch that checks both scalar parameters are `>= 0`; the true path returns native `And/Or/Xor`, while the false path branches to the original entry block, preserving exact `%2` and `/2` loop semantics for negative inputs.

**Tech Stack:** C++ HIR pass manager, existing Python unittest runtime harness, existing AArch64 codegen.

---

### Task 1: Lock Negative Input Semantics

**Files:**
- Modify: `compiler/tests/test_o1_optimizations.py`

- [x] **Step 1: Add failing runtime test**

Add a bit-loop helper test with `a = -3`, `b = 1`, expecting original loop results `_and = 1`, `_xor = 0`.

- [x] **Step 2: Run the test and confirm red**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 -m unittest tests.test_o1_optimizations.O1OptimizationAsmTest.test_bit_loop_helper_rewrite_preserves_negative_runtime'
```

Observed red cause: `_xor(-3, 1)` returned `-4`, proving unconditional native xor was unsafe.

### Task 2: Implement Guarded Fast Path

**Files:**
- Modify: `compiler/src/opt/pass_manager.cpp`

- [x] **Step 1: Preserve original blocks**

When rewriting a matched helper, move the original blocks behind a new entry/fast-path pair instead of clearing them.

- [x] **Step 2: Insert non-negative guard**

Generate HIR that loads both parameters, checks `a >= 0` and `b >= 0`, and only then branches to the native bit-op fast path.

- [x] **Step 3: Keep fallback exact**

If either parameter is negative, branch to the original first block and execute the original loop unchanged.

### Task 3: Verify Semantics And Performance Shape

**Files:**
- Modify: `compiler/tests/test_o1_optimizations.py`
- Modify: `compiler/src/opt/pass_manager.cpp`

- [x] **Step 1: Re-run negative runtime test**

Run the H2 red test and require `OK`.

- [x] **Step 2: Re-run positive bit-loop tests**

Run the existing bit-loop asm/runtime tests and require native `and/eor/orr` still appear.

- [x] **Step 3: Build compiler**

Run:

```bash
rtk proxy bash -lc 'cd compiler && cmake --build build'
```

### Task 4: Update Progress Docs

**Files:**
- Modify: `reference/PHASE_H_PROGRESS.md`
- Modify: `docs/superpowers/plans/2026-05-15-phase-h2-bit-loop-fastpath-fallback.md`

- [x] **Step 1: Mark H2 result**

Record that bit-loop optimization is now structural plus guarded by non-negative fast path.

- [x] **Step 2: Seed H3**

State that the next large optimization target remains `fft0` structural recursive/helper optimization.

Observed:

- `cmake --build build` completed with `[100%] Built target compiler`.
- The new negative runtime test first failed with `_xor(-3, 1) = -4`, then passed after guarded fallback.
- Bit-loop focused tests ran `Ran 4 tests in 0.970s ... OK`.
- H1/H2 combined targeted tests ran `Ran 7 tests in 0.633s ... OK`.
- Quick `crc1` score after guarded fallback: ours `26.449 ms`, cached O2 `29.724 ms`, cached O3 `29.412 ms`, scores `112.384 / 111.206`.
