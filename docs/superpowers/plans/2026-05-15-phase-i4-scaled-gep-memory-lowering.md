# Phase I4 Scaled GEP Memory Lowering Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Fold scalar integer GEP scale operations into AArch64 memory/address operands and use the zero register for known-zero stores.

**Architecture:** Keep this as a backend-only continuation of I4 direct-memory lowering. Reuse the existing adjacent `GEP -> Load/Store` matching and block-local integer constant map; emit shorter AArch64 forms without adding new IR.

**Tech Stack:** C++17 AArch64 text emitter in `compiler/src/lir/codegen.cpp`, Python unittest harness in `compiler/tests/test_o1_optimizations.py`, qemu-backed runtime tests.

---

### Task 1: Add red tests

**Files:**
- Modify: `compiler/tests/test_o1_optimizations.py`

- [ ] **Step 1: Add scaled GEP load/store asm test**

Compile a dynamic local array index store/load and require `uxtw #2`, with no separate `lsl w10, w10, #2`.

- [ ] **Step 2: Add zero-store asm test**

Compile `a[i] = 0` and require `str wzr, [x9, w10, uxtw #2]`.

- [ ] **Step 3: Add runtime preservation test**

Run a small dynamic-index local array program and check the result.

### Task 2: Implement shorter lowering

**Files:**
- Modify: `compiler/src/lir/codegen.cpp`

- [ ] **Step 1: Replace direct GEP load/store scale sequence**

Use `[x9, w10, uxtw #2]` instead of `lsl w10; [x9,x10]` for scalar integer direct memory paths.

- [ ] **Step 2: Replace non-fused scalar GEP address arithmetic**

Use `add x8, x9, w10, uxtw #2` instead of `lsl w10; add x8,x9,x10`.

- [ ] **Step 3: Emit `str wzr` for known-zero int stores**

When the stored scalar value is a block-local integer constant zero, emit `str wzr` directly. For other known integer constants, materialize with `loadIntValue` rather than reloading the virtual slot.

### Task 3: Verify and document

**Files:**
- Modify: `reference/PHASE_I_PROGRESS.md`
- Modify: `docs/superpowers/plans/2026-05-15-phase-i4-scaled-gep-memory-lowering.md`

- [ ] **Step 1: Run targeted tests**

Run the new tests plus existing direct-memory/RMW/backend tests.

- [ ] **Step 2: Build**

Run `/tmp/arm_xjx_build` build and copy the compiler into `compiler/build/compiler`.

- [ ] **Step 3: Run functional slices**

Run public and hidden/enhanced functional suites with `-O1`.

- [ ] **Step 4: Run P1 representative quick**

Create `benchmarks/i4_scaled_gep_quick` with repeat-1 `ours/o2/o3` for the matrix/address representative set.

- [ ] **Step 5: Record results**

Update Phase I and this plan with actual commands, results, asm evidence, and any residual risk.
