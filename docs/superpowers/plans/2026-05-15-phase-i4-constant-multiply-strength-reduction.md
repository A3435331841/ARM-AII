# Phase I4 Constant Multiply Strength Reduction Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Emit AArch64 shift/add/sub sequences for scalar integer multiplication by structural constants.

**Architecture:** Keep the implementation in `compiler/src/lir/codegen.cpp`, inside `Op::Mul` lowering. Use the existing codegen constant table, preserve the existing fused-load and fused-store behavior, and fall back to `mul` outside the proven patterns.

**Tech Stack:** C++17 AArch64 codegen, Python unittest harness in `compiler/tests/test_o1_optimizations.py`, qemu-backed runtime tests, triplet quick benchmark runner.

---

### Task 1: Add red tests

**Files:**
- Modify: `compiler/tests/test_o1_optimizations.py`

- [x] **Step 1: Add power-of-two multiply asm test**

Compile `a * 64` and check for `lsl w8,w8,#6` and absence of generic `mul w8,w8,w9`.

- [x] **Step 2: Add two-bit multiply asm test**

Compile `a * 12` and check for two shifts plus `add`.

- [x] **Step 3: Add near-power multiply asm test**

Compile `a * 60` and check for two shifts plus `sub`.

- [x] **Step 4: Add runtime preservation test**

Run negative input through `*64`, `*12`, and `*60`.

### Task 2: Implement codegen lowering

**Files:**
- Modify: `compiler/src/lir/codegen.cpp`

- [x] **Step 1: Add `positivePowerOfTwo32` helper**

Detect positive powers of two without host-side signed overflow.

- [x] **Step 2: Add `emitConstMul` local lowering helper**

Handle `0`, `1`, `-1`, powers of two, two-bit constants, and `2^high - 2^low`.

- [x] **Step 3: Integrate with `Op::Mul`**

When one operand is structurally constant in codegen, try the helper before falling back to generic `mul`.

- [x] **Step 4: Preserve fused-load correctness**

If a preceding `Load` has already produced argument 0 in `w8`, do not reload that argument from an uninitialized virtual slot.

### Task 3: Verify and benchmark

**Files:**
- Modify: `reference/PHASE_I_PROGRESS.md`
- Create: `benchmarks/i4_constmul_quick/*`

- [x] **Step 1: Build**

`cmake --build /tmp/arm_xjx_build && cp /tmp/arm_xjx_build/compiler compiler/build/compiler` -> `[100%] Built target compiler`.

- [x] **Step 2: Run targeted and related backend tests**

Constant-multiply/direct-memory/backend slice -> `Ran 15 tests ... OK`.

- [x] **Step 3: Run full O1 unit tests**

`python3 -m unittest tests.test_o1_optimizations.O1OptimizationAsmTest` -> `Ran 148 tests in 493.068s ... OK`.

- [x] **Step 4: Run correctness slices**

`optimization_scheduling1/2/3 -O1` -> `summary: 3/3 passed`.

`functional/functional/*.sy -O1` -> `summary: 100/100 passed`.

`functional/h_functional/*.sy -O1` -> `summary: 40/40 passed`.

- [x] **Step 5: Run P1 representative quick**

`benchmarks/i4_constmul_quick` repeat-1 triplet:

| Case | Ours ms | O2 ms | O3 ms | Score vs O2 | Score vs O3 | Status |
|---|---:|---:|---:|---:|---:|---|
| `01_mm1` | 43163.145 | 6378.734 | 5975.941 | 14.778 | 13.845 | ok |
| `matmul1` | 55479.617 | 14378.550 | 14853.239 | 25.917 | 26.772 | ok |
| `many_mat_cal-1` | 60063.332 | 31165.934 | 37426.477 | - | - | ours timeout |
| `transpose0` | 10845.750 | 1261.380 | 875.371 | 11.630 | 8.071 | ok |
| `sl1` | 29328.492 | 2956.920 | 2390.389 | 10.082 | 8.150 | ok |
| `h-5-01` | 34963.337 | 12138.086 | 12731.701 | 34.717 | 36.414 | ok |

## Execution Notes

- This block is retained as a correct backend foundation despite mixed quick timing. It removes avoidable generic multiplies and supports later address/value recurrence work.
- The measured matrix gap remains dominated by stack traffic, loop-body value recurrence, and missing vector/unroll/fusion-like transformations.
