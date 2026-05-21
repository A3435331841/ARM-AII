# Phase G3 Hot Constant Div/Rem Lowering Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Replace hotspot non-power-of-two signed constant div/rem by narrow magic-multiply lowering in the AArch64 backend.

**Architecture:** Extend the existing codegen-time constant-div/rem lowering beside the current power-of-two fast path. Use a small table of precomputed patterns for the benchmark-proven hotspot constants, emit quotient code directly in `lir/codegen.cpp`, and reconstruct remainder with `msub`.

**Tech Stack:** C++17 AArch64 codegen in `compiler/src/lir/codegen.cpp`, Python 3 unittest regression harness, Phase G progress/docs under `reference/` and `docs/superpowers/`.

---

## File Structure

- Create: `docs/superpowers/specs/2026-05-14-phase-g3-hot-const-divrem-lowering-design.md`
- Create: `docs/superpowers/plans/2026-05-14-phase-g3-hot-const-divrem-lowering.md`
- Modify: `compiler/src/lir/codegen.cpp`
- Modify: `compiler/tests/test_o1_optimizations.py`
- Modify: `reference/PHASE_G_PROGRESS.md`
- Modify: `reference/architecture/ARCHITECTURE.md`
- Create/Refresh: `benchmarks/latest/*` via benchmark output

### Task 1: Add Red Regressions For Hot Constant Div/Rem

**Files:**
- Modify: `compiler/tests/test_o1_optimizations.py`
- Test: `compiler/tests/test_o1_optimizations.py`

- [ ] **Step 1: Add an asm regression for hotspot non-power-of-two constants**

Compile a small program containing div/rem by `97`, `65535`, `998244353`, and `19260817`, then assert O1 assembly no longer contains `sdiv` and does contain `smull`.

- [ ] **Step 2: Add a runtime regression for signed semantics**

Use representative positive and negative inputs to verify quotient/remainder behavior still matches C-style signed truncation.

- [ ] **Step 3: Run the new targeted tests and verify they fail**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 -m unittest tests.test_o1_optimizations.O1OptimizationAsmTest.test_hot_non_power_of_two_divrem_avoid_sdiv tests.test_o1_optimizations.O1OptimizationAsmTest.test_hot_non_power_of_two_divrem_preserve_signed_semantics'
```

Expected: the new asm regression fails before implementation because `sdiv` is still emitted.

### Task 2: Emit Narrow Magic-Multiply Lowering In Codegen

**Files:**
- Modify: `compiler/src/lir/codegen.cpp`
- Test: `compiler/tests/test_o1_optimizations.py`

- [ ] **Step 1: Add a narrow hotspot constant table**

Encode the first supported constants and their lowering shape:

- direct arithmetic-shift quotient form
- high-half-plus-dividend quotient form

- [ ] **Step 2: Extend `SDiv` and `SRem` lowering**

When O1 sees a supported integer constant divisor:

- reuse the new quotient builder
- negate the quotient only for signed division by a negative constant
- rebuild remainder with `msub` and the absolute divisor

- [ ] **Step 3: Re-run the targeted tests and verify they pass**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 -m unittest tests.test_o1_optimizations.O1OptimizationAsmTest.test_hot_non_power_of_two_divrem_avoid_sdiv tests.test_o1_optimizations.O1OptimizationAsmTest.test_hot_non_power_of_two_divrem_preserve_signed_semantics'
```

Expected: all listed tests pass.

### Task 3: Re-benchmark And Record The New Phase State

**Files:**
- Modify: `reference/PHASE_G_PROGRESS.md`
- Modify: `reference/architecture/ARCHITECTURE.md`
- Create/Refresh: `benchmarks/latest/*` via benchmark output

- [ ] **Step 1: Rebuild the compiler**

Run:

```bash
rtk proxy bash -lc 'cd compiler && cmake --build build'
```

Expected: build succeeds.

- [ ] **Step 2: Re-run the curated benchmark slice**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/bench_cases.py --repeat 5 --modes ours o2 o3 --compiler-arg -O1 --emit-asm-artifacts --output-dir ../benchmarks/latest ../测试样例/performance/conv2d-1.sy ../测试样例/performance/fft0.sy ../测试样例/performance/crypto-1.sy ../测试样例/performance/crc1.sy'
```

Expected: updated `latest` artifacts are written.

- [ ] **Step 3: Run a broader targeted verification slice**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 -m unittest tests.test_o1_optimizations.O1OptimizationAsmTest.test_mul_add_is_emitted_as_madd tests.test_o1_optimizations.O1OptimizationAsmTest.test_mul_sub_is_emitted_as_msub tests.test_o1_optimizations.O1OptimizationAsmTest.test_mul_accumulate_fusion_preserves_runtime tests.test_o1_optimizations.O1OptimizationAsmTest.test_benchmark_reference_cpp_resolution tests.test_o1_optimizations.O1OptimizationAsmTest.test_benchmark_score_can_exceed_hundred tests.test_o1_optimizations.O1OptimizationAsmTest.test_benchmark_summary_ranks_hotspots tests.test_o1_optimizations.O1OptimizationAsmTest.test_hot_non_power_of_two_divrem_avoid_sdiv tests.test_o1_optimizations.O1OptimizationAsmTest.test_hot_non_power_of_two_divrem_preserve_signed_semantics'
```

Expected: all listed tests pass.

- [ ] **Step 4: Update Phase G docs with exact G2/G3 status and next handoff**

Record:

- G2 is completed benchmark/scoring/asm-evidence infrastructure
- G3 is completed narrow hotspot constant div/rem lowering
- the refreshed scoreboard location and fresh key numbers
- the next highest-value follow-up after G3
