# Phase I4 Matrix Address Recurrence Slice 2 Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Broaden the current matrix/address recurrence block by saturating linear GEP rewrites across multiple loops and removing single-use GEP address stack round-trips for integer stores.

**Architecture:** Keep HIR recurrence logic in `compiler/src/opt/pass_manager.cpp`, using a bounded repeat loop around the existing single-loop transform. Keep target lowering changes in `compiler/src/lir/codegen.cpp`, fusing only immediate single-use `GEP -> Store` pairs.

**Tech Stack:** C++17 optimizer/codegen, Python unittest harness in `compiler/tests/test_o1_optimizations.py`, functional runner, quick benchmark runner.

---

### Task 1: Lock the next matrix block with tests

**Files:**
- Modify: `compiler/tests/test_o1_optimizations.py`

- [x] **Step 1: Add multi-loop recurrence red test**

Add a full-pipeline or analysis test with three sequential counted loops that each write `arr[i]`. Expect all three original linear body GEPs to be replaced by address phis.

- [x] **Step 2: Add GEP-store codegen red test**

Compile a small indexed global-array store. Expect O1 assembly to avoid spilling the single-use GEP address to the virtual-register stack before the store.

- [x] **Step 3: Add runtime preservation test**

Run a small indexed store/read program through qemu and check output.

### Task 2: Implement bounded recurrence saturation

**Files:**
- Modify: `compiler/src/opt/pass_manager.cpp`

- [x] **Step 1: Split single-loop transform result**

Change the current linear GEP pass so one internal helper reports whether it rewrote one loop.

- [x] **Step 2: Add bounded driver**

Run the helper until it returns false or reaches a small cap. Keep the function-level call guard.

- [x] **Step 3: Re-run targeted tests**

Run linear/affine/layered GEP tests plus the new multi-loop test.

### Task 3: Implement single-use GEP-store lowering

**Files:**
- Modify: `compiler/src/lir/codegen.cpp`

- [x] **Step 1: Detect immediate single-use integer `GEP -> Store`**

Require optimize mode, `useCount[gep.dest] == 1`, next instruction is `Store`, next address arg is the GEP dest, and store type is non-array int.

- [x] **Step 2: Emit direct address calculation and store**

Load base and index, shift index by 2, load the stored value, emit `str w8, [x9,x10]`, invalidate scalar forwarding, and skip the consumed store.

- [x] **Step 3: Re-run asm/runtime tests**

Run the new codegen asm test and runtime test.

### Task 4: Verify and document

**Files:**
- Modify: `reference/PHASE_I_PROGRESS.md`
- Modify: `docs/superpowers/plans/2026-05-15-phase-i4-matrix-address-recurrence-slice2.md`

- [x] **Step 1: Build**

Run `rtk proxy bash -lc 'cd compiler && cmake --build build'`.

- [x] **Step 2: Functional slices**

Run both public functional and h_functional under `-O1`.

- [x] **Step 3: Representative quick**

Run `01_mm1`, `matmul1`, `many_mat_cal-1`, `transpose0`, `sl1`, and `h-5-01` quick if time permits; at minimum rerun the matrix sample set used by the previous slice.

- [x] **Step 4: Record results**

Update Phase I progress and this plan with commands, outcome, performance direction, and residual risk.

## Execution Notes

Implemented:

- `reduceLinearLoopGeps` now uses a bounded saturation driver with an internal single-loop helper.
- Added a memory-index form for front-end output where the loop index remains in a scalar slot: `header Load(index_slot)`, body `GEP(base, loaded_index)`, and exactly one `index_slot = loaded_index + positive_const` update.
- Loop-local `GlobalAddr` bases can be cloned into the preheader when the address recurrence is otherwise proven.
- Codegen now fuses immediate single-use integer `GEP -> Store` pairs, avoiding the temporary address stack spill/load.

Fresh verification:

- New tests initially failed as intended:
  - `test_linear_gep_reduction_saturates_across_multiple_loops` reported remaining direct global-base GEPs.
  - `test_single_use_gep_store_does_not_spill_address_to_stack` saw two `str x8, [x17]` address spills.
- After implementation:
  - slice2 tests -> `Ran 3 tests ... OK`
  - linear/affine/layered/multi-address GEP slice -> `Ran 24 tests ... OK`
  - `optimization_scheduling1/2/3 -O1` -> `summary: 3/3 passed`
  - `functional/functional/*.sy -O1` -> `summary: 100/100 passed`
  - `functional/h_functional/*.sy -O1` -> `summary: 40/40 passed`

Build note:

- `cd compiler && cmake --build build` failed before compilation with `CMake Error: Cannot open file for write ... Read-only file system` in the existing build tree.
- Verified compilation with `cmake --build /tmp/arm_xjx_build` -> `[100%] Built target compiler`, then copied `/tmp/arm_xjx_build/compiler` to `compiler/build/compiler` so the existing Python harness used the updated binary.

Performance quick:

- `benchmarks/i4_slice2_quick` contains a repeat-1 `ours/O2/O3` triplet over `01_mm1`, `matmul1`, `many_mat_cal-1`, `transpose0`, `sl1`, `h-5-01`.
- Average score over the 5 scored cases: `15.968` vs O2, `15.523` vs O3.
- `many_mat_cal-1` remains an ours timeout at `65.017s`; O2/O3 complete.

| Case | Ours ms | O2 ms | O3 ms | Score vs O2 | Score vs O3 | Status |
|---|---:|---:|---:|---:|---:|---|
| `01_mm1` | 44950.946 | 5488.889 | 4872.023 | 12.211 | 10.839 | ok |
| `matmul1` | 53645.616 | 12052.050 | 12827.763 | 22.466 | 23.912 | ok |
| `many_mat_cal-1` | 65017.196 | 32216.847 | 38881.736 | - | - | ours timeout |
| `transpose0` | 12178.895 | 1321.871 | 813.568 | 10.854 | 6.680 | ok |
| `sl1` | 30181.698 | 2421.198 | 2136.242 | 8.022 | 7.078 | ok |
| `h-5-01` | 33492.478 | 8803.915 | 9747.992 | 26.286 | 29.105 | ok |

Conclusion:

- This slice improves structural coverage and removes a real address spill pattern, but it does not close the matrix-family gap by itself.
- The next larger block should move from address-only recurrence to loop-body value recurrence/zero-forwarding and reduction cleanup, especially the `01_mm` and `many_mat_cal` patterns described by `arm_136` and the first-place project.
