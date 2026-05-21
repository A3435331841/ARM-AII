# Phase I4 RMW Localization Design

**Goal:** Reduce loop-body memory overhead after address recurrence/direct-memory lowering by making read-modify-write address uses and local store-load chains easier for existing passes and codegen to consume.

## Reference Inputs

- `arm_136/arm/docs/asm-analysis/optimization-plans/matmul-plan.md` identifies matrix-family gaps around affine row recurrence, zero forwarding, induction cleanup, and backend instruction selection.
- `T202500000205464-2455/src/arm/PostIncr.cpp` keeps loop addresses close to memory operations before register allocation.
- `T202500000205464-2455/src/pre-opt/ArrayAccess.cpp` tracks affine array subscripts structurally rather than by sample names.

The current compiler has no full machine IR post-increment pass, but HIR already exposes a useful shared shape: one `GEP` address may feed a load and a later store in the same block, preventing the existing single-use `GEP -> Load` and `GEP -> Store` direct lowering from firing.

## Chosen Block

Implement two cooperating HIR cleanups:

1. **Block-local store-load forwarding**
   - In a single basic block, remember only the most recent scalar integer `Store(addr, value)`.
   - Rewrite a following `Load(addr)` to `Copy(value)` when no other store, call, or memory clear intervenes.
   - Clear memory facts on every store before recording the current precise address, so unknown aliasing cannot be misused.

2. **Multi-use GEP memory localization**
   - For a block-local `GEP` whose uses are all scalar integer load/store address operands in the same block, clone the `GEP` immediately before each memory operation.
   - Remove the shared original `GEP` when it has two or more local memory uses.
   - This does not change memory ordering; it only changes address temporary def-use shape so direct memory lowering can consume each operation.

## Guard Conditions

- Only operate inside a basic block.
- Only scalar integer memory operations are forwarded/localized.
- Do not cross calls, `SysYCall`, `MemZero`, or any intervening store.
- Do not localize a `GEP` if it is used outside its defining block or as a non-memory value.
- Do not depend on sample names, function names, variable names, or paths.

## Expected Effect

Before, a shared RMW address may keep the `GEP` use-count above one:

```text
%addr = GEP %base, %i
%old = Load %addr
%new = Add %old, %x
Store %addr, %new
```

After localization:

```text
%addr.load = GEP %base, %i
%old = Load %addr.load
%new = Add %old, %x
%addr.store = GEP %base, %i
Store %addr.store, %new
```

The later codegen pass can then emit direct indexed memory operations without spilling a shared address temporary.

## Risks

- Store-load forwarding must stay precise; it records only one latest scalar store and clears on every memory barrier.
- GEP cloning can increase IR size, so it is limited to local memory-only uses and depends on existing dead-scalar cleanup to remove unused scalar noise.
- This is a foundation block, not a complete matrix solution; `01_mm` and `many_mat_cal` still need stronger loop-body value recurrence, constant-stride lowering, and backend strength reduction.
