# Phase G1 Integer `madd/msub` Fusion Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Emit narrow integer `madd/msub` for adjacent `Mul -> Add/Sub` idioms in the AArch64 backend.

**Architecture:** Keep the first slice of Phase G tightly local to codegen. Recognize only adjacent scalar integer `Mul -> Add/Sub` pairs with a single-use multiply result, emit `madd` or `msub`, write the fused result to the second instruction's destination, and skip the consumed second instruction.

**Tech Stack:** C++17 backend codegen in `compiler/src/lir/codegen.cpp`, Python 3 unittest regression harness, Phase G docs in `reference/` and `docs/superpowers/`.

---

## File Structure

- Create: `docs/superpowers/specs/2026-05-14-phase-g1-integer-madd-msub-fusion-design.md`
- Create: `docs/superpowers/plans/2026-05-14-phase-g1-integer-madd-msub-fusion.md`
- Modify: `compiler/tests/test_o1_optimizations.py`
- Modify: `compiler/src/lir/codegen.cpp`
- Modify: `reference/PHASE_G_PROGRESS.md`
- Modify: `reference/architecture/ARCHITECTURE.md`

### Task 1: Add Red Regressions For Narrow Multiply-Accumulate Fusion

**Files:**
- Modify: `compiler/tests/test_o1_optimizations.py`
- Test: `compiler/tests/test_o1_optimizations.py`

- [ ] **Step 1: Add an asm regression for `madd`**

Use a small integer expression that lowers to `a * b + c` and assert the O1 assembly contains `madd`.

- [ ] **Step 2: Add an asm regression for `msub`**

Use a small integer expression that lowers to `c - a * b` and assert the O1 assembly contains `msub`.

- [ ] **Step 3: Add a runtime regression for the fused integer path**

Use runtime inputs with no overflow and assert the compiled program still prints the expected integer result.

- [ ] **Step 4: Run the new targeted tests and verify they fail**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 -m unittest tests.test_o1_optimizations.O1OptimizationAsmTest.test_mul_add_is_emitted_as_madd tests.test_o1_optimizations.O1OptimizationAsmTest.test_mul_sub_is_emitted_as_msub tests.test_o1_optimizations.O1OptimizationAsmTest.test_mul_accumulate_fusion_preserves_runtime'
```

Expected: the new asm checks fail before implementation.

### Task 2: Emit Narrow `madd/msub` In Codegen

**Files:**
- Modify: `compiler/src/lir/codegen.cpp`
- Test: `compiler/tests/test_o1_optimizations.py`

- [ ] **Step 1: Detect adjacent scalar integer `Mul -> Add/Sub` pairs**

Restrict matching to:

- same basic block
- immediate adjacency
- scalar integer types
- single-use multiply result
- `Add(mul, other)` / `Add(other, mul)` / `Sub(other, mul)`

- [ ] **Step 2: Emit fused `madd/msub` and skip the consumed second instruction**

Load the multiply operands and the third input, emit `madd` or `msub`, store the fused result into the second instruction destination slot, and advance past the consumed add/sub instruction.

- [ ] **Step 3: Re-run the targeted tests and verify they pass**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 -m unittest tests.test_o1_optimizations.O1OptimizationAsmTest.test_mul_add_is_emitted_as_madd tests.test_o1_optimizations.O1OptimizationAsmTest.test_mul_sub_is_emitted_as_msub tests.test_o1_optimizations.O1OptimizationAsmTest.test_mul_accumulate_fusion_preserves_runtime'
```

Expected: all listed tests pass.

### Task 3: Verify And Record The New Phase State

**Files:**
- Modify: `reference/PHASE_G_PROGRESS.md`
- Modify: `reference/architecture/ARCHITECTURE.md`
- Test: `compiler/tests/test_o1_optimizations.py`

- [ ] **Step 1: Run a slightly broader targeted verification slice**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 -m unittest tests.test_o1_optimizations.O1OptimizationAsmTest.test_mul_add_is_emitted_as_madd tests.test_o1_optimizations.O1OptimizationAsmTest.test_mul_sub_is_emitted_as_msub tests.test_o1_optimizations.O1OptimizationAsmTest.test_mul_accumulate_fusion_preserves_runtime tests.test_o1_optimizations.O1OptimizationAsmTest.test_small_constant_add_sub_use_immediates tests.test_o1_optimizations.O1OptimizationAsmTest.test_power_of_two_divrem_avoids_sdiv'
```

Expected: all listed tests pass.

- [ ] **Step 2: Update docs with the exact G1 status and the next G-phase candidates**

Record the new fused arithmetic boundary and leave the next handoff aimed at helper inlining, non-power-of-two constant div/rem lowering, or bitwise idiom recognition.
