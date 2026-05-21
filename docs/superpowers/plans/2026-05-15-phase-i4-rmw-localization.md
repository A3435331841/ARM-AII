# Phase I4 RMW Localization Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Make block-local RMW and store-load memory chains feed existing direct memory lowering by forwarding precise same-address loads and cloning multi-use GEP addresses before local memory operations.

**Architecture:** Keep the change in `compiler/src/opt/pass_manager.cpp`. Extend the existing block-local scalar convergence with precise latest-store forwarding, then run a HIR cleanup that localizes multi-use local-memory `GEP`s after forwarding.

**Tech Stack:** C++17 HIR optimizer, Python unittest harness in `compiler/tests/test_o1_optimizations.py`, qemu-backed runtime tests, `bench_cases.py` triplet quick.

---

### Task 1: Lock the RMW localization behavior

**Files:**
- Modify: `compiler/tests/test_o1_optimizations.py`

- [x] **Step 1: Add RMW GEP split analysis test**

Check that a same-block `GEP -> Load -> Add -> Store same GEP` becomes separate load/store address GEPs.

- [x] **Step 2: Add precise store-load forwarding test**

Check that `Store(addr, 0); Load(addr); Add(load, 7)` folds the load through the latest store and then scalar cleanup reaches constant `7`.

- [x] **Step 3: Add multi-use local memory GEP localization test**

Check that after store-load forwarding, remaining multi-use local memory GEPs are cloned so every surviving GEP address has one memory use.

- [x] **Step 4: Add runtime preservation test**

Run a loop with `arr[i] = 0; arr[i] = arr[i] + i + 1` and verify the final sum.

### Task 2: Implement store-load forwarding and GEP localization

**Files:**
- Modify: `compiler/src/opt/pass_manager.cpp`

- [x] **Step 1: Add memory-barrier helper**

Treat scalar stores, array stores, `MemZero`, `Call`, and `SysYCall` as block-local memory barriers.

- [x] **Step 2: Extend block-local scalar convergence**

Track only the latest scalar integer store by exact address, clear facts on every store first, and rewrite following exact-address integer loads to `Copy`.

- [x] **Step 3: Add multi-use GEP localizer**

Find block-local `GEP`s whose uses are all same-block scalar integer load/store address operands. Remove the shared original and insert cloned `GEP`s immediately before each memory operation.

- [x] **Step 4: Order the passes**

Run store-load forwarding first through `simplifyBlockLocalScalarComputations`, then run GEP localization so forwarding does not lose same-address facts.

### Task 3: Verify and benchmark

**Files:**
- Modify: `reference/PHASE_I_PROGRESS.md`
- Create: `benchmarks/i4_rmw_quick/*`

- [x] **Step 1: Build**

`cmake --build /tmp/arm_xjx_build && cp /tmp/arm_xjx_build/compiler compiler/build/compiler` -> `[100%] Built target compiler`.

- [x] **Step 2: Targeted tests**

New RMW/localization tests -> `Ran 4 tests ... OK`.

- [x] **Step 3: Related regression slice**

Linear/affine/layered/direct-memory/RMW slice -> `Ran 21 tests ... OK`.

- [x] **Step 4: Full O1 unit tests**

`python3 -m unittest tests.test_o1_optimizations.O1OptimizationAsmTest` -> `Ran 144 tests in 482.370s ... OK`.

- [x] **Step 5: Correctness slices**

`optimization_scheduling1/2/3 -O1` -> `summary: 3/3 passed`.

`functional/functional/*.sy -O1` -> `summary: 100/100 passed`.

`functional/h_functional/*.sy -O1` -> `summary: 40/40 passed`.

- [x] **Step 6: P1 representative quick**

`benchmarks/i4_rmw_quick` repeat-1 triplet:

| Case | Ours ms | O2 ms | O3 ms | Score vs O2 | Score vs O3 | Status |
|---|---:|---:|---:|---:|---:|---|
| `01_mm1` | 42246.985 | 6193.452 | 5929.361 | 14.660 | 14.035 | ok |
| `matmul1` | 55083.549 | 13577.993 | 14000.042 | 24.650 | 25.416 | ok |
| `many_mat_cal-1` | 60062.720 | 31418.382 | 37273.231 | - | - | ours timeout |
| `transpose0` | 10964.863 | 1333.700 | 877.604 | 12.163 | 8.004 | ok |
| `sl1` | 27872.124 | 2487.475 | 1972.690 | 8.925 | 7.078 | ok |
| `h-5-01` | 32895.583 | 11770.108 | 13379.234 | 35.780 | 40.672 | ok |

## Execution Notes

- This block is retained as a safe foundation: it improves IR/codegen consumability and helps several P1 cases versus slice2, but it does not close `01_mm/matmul/many_mat_cal`.
- The next higher-leverage step should follow the first-place project's `StrengthReduct` direction: lower integer constant multiplies into shift/add/sub forms in AArch64 codegen, so row-major strides and stencil offsets stop using generic `mul`.
