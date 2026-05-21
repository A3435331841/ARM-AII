# Phase I4 Direct Memory Lowering Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Remove stack round-trips for immediate single-use `GEP -> Load` integer memory operations, completing the direct memory lowering pair started by `GEP -> Store`.

**Architecture:** Keep the change inside `compiler/src/lir/codegen.cpp`. Detect the pattern while lowering the `GEP` instruction, emit the load directly, cache/store the load result, and skip the consumed `Load` instruction.

**Tech Stack:** C++17 codegen, Python unittest harness in `compiler/tests/test_o1_optimizations.py`, qemu-backed runtime tests, quick benchmark runner.

---

### Task 1: Add red tests

**Files:**
- Modify: `compiler/tests/test_o1_optimizations.py`

- [x] **Step 1: Add indexed load asm-shape test**

Compile a small global array indexed load under `-O1` and assert that the GEP address is not spilled as a temporary stack value before the load.

- [x] **Step 2: Add runtime preservation test**

Run a program that stores through indexed GEPs and later reads through indexed GEPs.

### Task 2: Implement direct GEP-load lowering

**Files:**
- Modify: `compiler/src/lir/codegen.cpp`

- [x] **Step 1: Detect immediate single-use `GEP -> Load`**

Require optimize mode, one use of the GEP result, next instruction is a scalar integer `Load`, and the next instruction uses the GEP dest as its address.

- [x] **Step 2: Emit direct indexed load**

Load base/index, shift index by 2, emit `ldr w8, [x9,x10]`, store/cache the load result slot, and skip the consumed load.

### Task 3: Verify and document

**Files:**
- Modify: `reference/PHASE_I_PROGRESS.md`
- Modify: `docs/superpowers/plans/2026-05-15-phase-i4-direct-memory-lowering.md`

- [x] **Step 1: Run direct-memory tests**

Run new GEP-load tests and existing GEP-store tests.

- [x] **Step 2: Run regression slice**

Run the linear/affine/layered GEP tests most likely to interact with address lowering.

- [x] **Step 3: Build and functional**

Build with the working `/tmp/arm_xjx_build` path if `compiler/build` remains write-problematic, then run public and hidden functional slices.

- [x] **Step 4: Quick benchmark**

Run a representative matrix quick with `01_mm1`, `transpose0`, `sl1`, and `h-5-01`, and record direction.

## Execution Notes

Implemented:

- Added direct lowering for immediate single-use integer `GEP -> Load`.
- Kept guard narrow: O1 only, scalar integer load only, next instruction only, GEP dest one use.
- Used the same zero-extension style as existing GEP lowering: `lsl w10, w10, #2` then `ldr w8, [x9,x10]`.
- Reused the existing stack-backed virtual-register model by storing/caching the load result slot and skipping only the consumed address temporary.

Tests:

- `test_single_use_gep_load_does_not_spill_address_to_stack`
- `test_single_use_gep_load_fusion_preserves_runtime`
- Existing store pair:
  - `test_single_use_gep_store_does_not_spill_address_to_stack`
  - `test_single_use_gep_store_fusion_preserves_runtime`

Fresh verification:

- Direct-memory tests -> `Ran 4 tests ... OK`
- Linear/affine/layered/multi-address/direct-memory slice -> `Ran 26 tests ... OK`
- `optimization_scheduling1/2/3 -O1` -> `summary: 3/3 passed`
- `functional/functional/*.sy -O1` -> `summary: 100/100 passed`
- `functional/h_functional/*.sy -O1` -> `summary: 40/40 passed`
- Build via `/tmp/arm_xjx_build` -> `[100%] Built target compiler`; copied the binary to `compiler/build/compiler` for the Python harness.

Performance quick:

`benchmarks/i4_direct_memory_quick` repeat-1 triplet:

| Case | Ours ms | O2 ms | O3 ms | Score vs O2 | Score vs O3 | Direction vs slice2 |
|---|---:|---:|---:|---:|---:|---:|
| `01_mm1` | 40435.879 | 5536.870 | 4922.063 | 13.693 | 12.173 | about -4515 ms |
| `transpose0` | 11696.229 | 1352.448 | 869.040 | 11.563 | 7.430 | about -483 ms |
| `sl1` | 27244.754 | 2211.741 | 1946.484 | 8.118 | 7.144 | about -2937 ms |
| `h-5-01` | 30922.465 | 8295.789 | 9815.401 | 26.828 | 31.742 | about -2570 ms |

Conclusion:

- Direct memory lowering is a real shared win for matrix/address families.
- It is still not enough: the largest gaps now clearly sit in loop-body value recurrence, repeated RMW loads, and reduction shape cleanup.
