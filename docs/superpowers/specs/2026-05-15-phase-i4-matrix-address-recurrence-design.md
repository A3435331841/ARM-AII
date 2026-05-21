# Phase I4 Matrix Address Recurrence Design

**Goal:** Start Phase I4 with a broad matrix-family optimization block instead of another single-hotspot tweak.

**Chosen block:** read-only array-parameter base promotion plus affine row-major address recurrence.

## Why this block

The full triplet audit showed the largest shared drag is no longer `crypto` alone, but the matrix/address-recurrence family:

- `01_mm`
- `matmul`
- `many_mat_cal`
- `h-5`
- `h-8`
- `transpose`
- `sl`

Current O1 still spends too much work on:

1. repeatedly loading array parameter bases from parameter slots inside loops
2. recomputing flattened row-major indices as `row * stride + col`
3. missing the chance to turn those indices into stable row-base + inner address recurrence form

## Options considered

1. **Only extend existing linear GEP recurrence for a tiny new pattern**  
   Too narrow. It would still miss the repeated parameter-base reloads that block many real loops.

2. **Front-end rewrite array parameters into raw pointer SSA values**  
   High leverage, but broader than necessary and touches ABI/lowering assumptions.

3. **O1-side read-only array-param load promotion + affine GEP factoring**  
   Chosen. It is large enough to cover multiple families, but still stays inside the current HIR optimizer and existing codegen model.

## Planned shape

### A. Read-only array-parameter base promotion

Recognize parameter allocas whose uses are only array-typed loads and never stores after entry. Insert one entry load and replace later loads with that SSA pointer value.

Effect:

- removes repeated parameter-slot loads
- gives later loop passes stable loop-invariant bases to work with

### B. Affine row-major GEP recurrence

Extend the current `reduceLinearLoopGeps` logic from:

- `GEP(base, i)`

to:

- `GEP(base, invariant + i)`
- commuted `GEP(base, i + invariant)`

where `invariant` is preheader-available and loop-invariant in the current loop.

Effect:

- convert flattened row-major inner-loop addressing into:
  - preheader/outer-loop row base
  - header address phi
  - body `GEP(addr_phi, step)`

This is the first matrix-family I4 slice because it is a coherent optimization unit that can improve several benchmark families at once.
