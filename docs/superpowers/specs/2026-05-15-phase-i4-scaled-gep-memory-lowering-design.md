# Phase I4 Scaled GEP Memory Lowering Design

## Context

The P1 matrix/address cluster still spends too many instructions around indexed memory operations. Previous I4 work localized `GEP -> Load/Store` chains and removed address temporary stack traffic, but the direct lowering still emits a separate `lsl w10, w10, #2` before every scalar int array memory operation.

Reference inputs point in the same direction:

- `reference/analysis/01_mm/analysis.md` identifies repeated address arithmetic as a main matrix gap.
- `T202500000205464-2455/src/arm/PostIncr.cpp` keeps address updates close to memory operations so the backend can fold them.
- `arm_136/arm/docs/asm-analysis/optimization-plans/matmul-plan.md` emphasizes address recurrence and local zero forwarding for matrix kernels.

## Design

Use AArch64 scaled register-offset addressing in the current low-level emitter:

- `GEP -> Load`: emit `ldr w8, [x9, w10, uxtw #2]`.
- `GEP -> Store`: emit `str ..., [x9, w10, uxtw #2]`.
- non-fused scalar `GEP`: emit `add x8, x9, w10, uxtw #2`.

This preserves the current unsigned 32-bit index extension behavior of `lsl w10; [x9,x10]`, while deleting one instruction per indexed access.

Also teach integer stores fed by a known zero constant to use AArch64 `wzr` directly. This targets general zero stores, including matrix clear loops, without recognizing any sample, function, or variable name.

## Boundaries

- Only scalar integer array elements in the existing `GEP` lowering path.
- No float array change in this slice.
- No new HIR op or CFG rewrite.
- No change to aliasing, loop structure, or index signedness.

## Validation

- Add asm tests for scaled GEP memory operands and zero-register stores.
- Add a runtime test with valid dynamic indices.
- Run the existing direct-memory/RMW/backend slice, build, functional slices, and a P1 representative quick.
