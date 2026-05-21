# Phase I4 Direct Memory Lowering Design

**Goal:** Reduce matrix-family loop-body overhead by eliminating temporary address stack round-trips for immediate single-use memory operations.

## Reference Inputs

- `T202500000205464-2455` has ARM-side post-increment and strength-reduction passes that keep loop addresses in machine registers and fold them into memory ops.
- Current compiler lowers HIR directly to assembly with virtual registers stored in stack slots, so a full backend post-increment pass is not available.
- `01_mm1` O1 assembly still contains many sequences where a `GEP` computes an address, spills it to the virtual-register stack, and the immediately following `Load` reads that address back before the actual `ldr`.

## Chosen Block

Extend the slice2 `GEP -> Store` direct lowering into a symmetric direct memory lowering block:

- `GEP -> Store`: already implemented for immediate single-use integer stores.
- `GEP -> Load`: new direct lowering for immediate single-use integer loads.

This is not sample-specific. It is an AArch64 lowering improvement for any HIR pattern where the address value is only used by the immediately following memory operation.

## Guard Conditions

- `-O1` only.
- `GEP` result has exactly one use.
- The next instruction is `Load` using the GEP result as address.
- The load type is a non-array integer scalar.
- Keep existing pointer/float/array lowering paths unchanged.

## Expected Effect

Before:

```asm
; GEP
load base from vreg slot
load index from vreg slot
lsl/add address
store address to vreg slot

; Load
load address from vreg slot
ldr value, [address]
store value to vreg slot
```

After:

```asm
load base from vreg slot
load index from vreg slot
lsl index by 2
ldr value, [base, index]
store value to load result slot
```

The load result is still stored in the stack-backed virtual register model, but the address temporary is removed and the existing small register cache can forward the loaded value to the next scalar consumer.

## Tests

- Add an asm-shape test for indexed global-array load showing one fewer pointer spill.
- Add a runtime test for indexed stores followed by indexed loads.
- Re-run the existing direct GEP-store tests and linear GEP regression slice.

## Risks

- Indexed addressing must preserve the existing zero-extension behavior. Use the same `lsl w10, w10, #2` style as current `GEP` lowering and address with `x10`.
- Do not fuse when the address value is reused elsewhere.
