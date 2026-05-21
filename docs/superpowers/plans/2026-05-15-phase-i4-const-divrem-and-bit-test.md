# Phase I4 Const DivRem And Bit-Test Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Replace general constant signed div/rem with magic-multiply lowering and fold `%2` branch tests into AArch64 `tbz/tbnz`.

**Architecture:** Extend `compiler/src/lir/codegen.cpp` without introducing new HIR ops. Keep matching structural and local: constants come from codegen's constant map, register definitions are precomputed once per function, and branch-chain matching only consumes single-use same-block instructions.

**Tech Stack:** C++17 AArch64 codegen, Python unittest harness in `compiler/tests/test_o1_optimizations.py`, qemu-backed runtime tests, triplet quick benchmark runner.

---

### Task 1: Add red tests

**Files:**
- Modify: `compiler/tests/test_o1_optimizations.py`

- [x] **Step 1: Add `%2` branch lowering asm test**

Compile `if (x % 2 == 0)` and require `tbnz w8,#0`, no `sdiv`, no `cset`, and no signed remainder materialization sequence.

- [x] **Step 2: Add general constant div/rem asm test**

Compile `/3`, `%3`, `/1000`, `%1000` and require no `sdiv` plus at least one `smull`.

- [x] **Step 3: Add signed runtime test**

Run negative and positive inputs through `/3/%3` and `/1000/%1000`.

### Task 2: Implement general constant div/rem

**Files:**
- Modify: `compiler/src/lir/codegen.cpp`

- [x] **Step 1: Add computed divisor info**

Use the same Granlund-Montgomery multiplier selection family as the reference project and encode shifts in the existing `HotConstDivInfo` format.

- [x] **Step 2: Replace hotspot-only lookup**

Use computed divisor info for any supported non-power-of-two constant divisor, while preserving the old hotspot table values.

- [x] **Step 3: Reuse quotient lowering for remainder**

For `SRem`, compute quotient with the magic path and finish with `msub`.

### Task 3: Implement `%2` branch-chain lowering

**Files:**
- Modify: `compiler/src/lir/codegen.cpp`

- [x] **Step 1: Precompute function-local register definitions**

Build `regDefs` and `directIntConsts` once per function before block lowering to avoid full-function scans in the inner instruction loop.

- [x] **Step 2: Match `SRem(x,2) -> IEq/INe -> CondBr`**

Require single-use rem and compare results, same block adjacency, and structural compare against `0` or `1`.

- [x] **Step 3: Allow one inserted immediate constant**

Handle the frontend shape where `SRem` is followed by `Add imm 0/1`, then the compare and branch.

- [x] **Step 4: Emit bit-test branch and skip consumed ops**

Emit `tbz` or `tbnz` from the original dividend register and skip rem/constant/compare/branch materialization.

### Task 4: Verify and benchmark

**Files:**
- Modify: `reference/PHASE_I_PROGRESS.md`
- Create: `benchmarks/i4_divbit_quick/*`

- [x] **Step 1: Build**

`cmake --build /tmp/arm_xjx_build && cp /tmp/arm_xjx_build/compiler compiler/build/compiler` -> `[100%] Built target compiler`.

- [x] **Step 2: Targeted red/green**

New tests initially failed on missing `tbnz`, lingering signed remainder materialization, and `/3/%3` `sdiv`; after implementation they pass.

- [x] **Step 3: Related backend slice**

Compare/divrem/multiply/backend slice -> `Ran 14 tests ... OK`.

- [x] **Step 4: Functional slices**

Run public and hidden functional tests after documentation is updated.

- [x] **Step 5: P1 representative quick**

Run `benchmarks/i4_divbit_quick` as a fresh repeat-1 triplet and record results.

## Execution Notes

- Synthetic `%2` branch now emits direct `tbnz` and no longer materializes the signed remainder.
- `many_mat_cal-1` current asm no longer contains `sdiv`; its `/3` is lowered with `smull`. The current optimized asm does not retain a visible `%2` branch-chain for this specific benchmark, so the bit-test win is recorded as structural coverage rather than measured sample-specific evidence.
- 2026-05-16 fresh closeout:
  - Targeted div/rem/bit tests: `Ran 3 tests in 1.212s ... OK`.
  - Writable build tree: `cmake --build /tmp/arm_xjx_build && cp /tmp/arm_xjx_build/compiler compiler/build/compiler` -> `[100%] Built target compiler`.
  - `functional/functional/*.sy -O1` -> `summary: 100/100 passed`.
  - `functional/h_functional/*.sy -O1` -> `summary: 40/40 passed`.
  - P1 representative quick was recorded in `benchmarks/j0_divbit_audit` rather than `benchmarks/i4_divbit_quick`, to keep this closeout tied to the new Phase J baseline. The bench command exited non-zero because `many_mat_cal-1` timed out under ours, but O2/O3 completed; `scoreboard.md` and `case_summary.csv` were generated successfully.
  - `benchmarks/j0_divbit_audit` summary: `01_mm1` 48723.625 ms vs O2 6559.850 / O3 5636.724, `matmul1` 52149.044 vs 13745.386 / 14262.992, `many_mat_cal-1` ours timeout at 60007.120 while O2/O3 passed, `transpose0` 11270.356 vs 1334.699 / 854.031, `sl1` 27871.902 vs 2289.953 / 2072.412, `h-5-01` 34282.386 vs 10047.929 / 11533.830.
