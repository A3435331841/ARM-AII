# Phase I4 Dynamic Zero-Fill Loop Idiom Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Lower proven dynamic-bound integer zero-fill loops to `memset` without relying on sample names.

**Architecture:** Extend the existing zero-fill loop recognizer in `compiler/src/opt/pass_manager.cpp` and the existing `MemZero` lowering in `compiler/src/lir/codegen.cpp`. Use `MemZero(args={base, byteCount})` for dynamic lengths and keep the old `imm` form for fixed lengths.

**Tech Stack:** C++17 HIR optimizer, AArch64 text emitter, Python unittest harness, qemu-backed runtime tests.

---

### Task 1: Add red tests

**Files:**
- Modify: `compiler/tests/test_o1_optimizations.py`

- [ ] **Step 1: Add dynamic zero-fill asm test**

Compile `while (i < n) arr[i] = 0` and require `bl memset`, no `while.body` clear loop.

- [ ] **Step 2: Add dynamic zero-fill runtime test**

Run with positive and zero bounds to ensure the memset path preserves runtime semantics.

### Task 2: Implement dynamic MemZero

**Files:**
- Modify: `compiler/src/lir/codegen.cpp`
- Modify: `compiler/src/opt/pass_manager.cpp`

- [ ] **Step 1: Teach codegen dynamic MemZero**

If `MemZero` has two args, load `args[1]` as the byte count into `w2`/`x2` and call `memset`; otherwise use the existing `imm` length path.

- [ ] **Step 2: Match dynamic zero-fill loops safely**

Recognize the same body shape as fixed zero-fill, but allow the loop upper bound to be a register. Insert a runtime guard so `bound <= 0` skips the memset exactly like the original loop.

- [ ] **Step 3: Emit byte-count computation in the guarded preheader**

Insert `byteCount = bound * 4` before `MemZero`. Reuse existing constant multiply lowering downstream.

### Task 3: Verify and document

**Files:**
- Modify: `reference/PHASE_I_PROGRESS.md`
- Modify: `docs/superpowers/plans/2026-05-15-phase-i4-dynamic-zero-fill-loop-idiom.md`

- [ ] **Step 1: Run targeted tests**

Run the new dynamic tests and existing zero-fill/direct-memory/RMW slices.

- [ ] **Step 2: Build and functional tests**

Build through `/tmp/arm_xjx_build`, copy compiler, then run public and hidden functional suites.

- [ ] **Step 3: P1 quick**

Run `benchmarks/i4_dynamic_zero_quick` repeat-1 triplet for the representative matrix/address set.

- [ ] **Step 4: Record results**

Update Phase I and this plan with commands, results, performance table, and residual risks.
