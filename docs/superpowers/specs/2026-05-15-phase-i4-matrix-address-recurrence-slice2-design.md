# Phase I4 Matrix Address Recurrence Slice 2 Design

**Goal:** Continue the P1 matrix/address block by making the existing linear-address recurrence saturate across multiple loops and by lowering single-use GEP addresses without stack round-trips.

## Reference Inputs

- `arm_136/arm/docs/asm-analysis/optimization-plans/matmul-plan.md` points to affine row recurrence, loop unroll, and address/induction cleanup as the matrix-family route.
- `T202500000205464-2455` uses a stronger linked stack: loop canonicalization, LICM, SCEV, strength reduction, and ARM post-increment cleanup.
- Current compiler does not have a full SCEV or register allocator framework. The practical next step is a narrow SCEV subset inside existing HIR/codegen infrastructure.

## Options Considered

1. Implement full loop unroll or vectorization now.
   - Higher theoretical upside.
   - Too broad for the current HIR/stack-based codegen shape and likely to create correctness/debug debt.

2. Copy a post-increment backend pass from the reference project.
   - Good direction, but current codegen emits direct assembly from HIR instead of a rich ARM IR with loop analysis.
   - Needs a larger backend restructuring first.

3. Extend the current matrix block in two linked places.
   - Chosen.
   - HIR side: repeat linear GEP recurrence until no more loops in the function match, with a small cap to avoid compile-time runaway.
   - Codegen side: when a `GEP` result is used exactly once by the immediately following integer `Store`, generate the store from the computed address directly and skip spilling the temporary address.

## Planned Behavior

### A. Saturating Linear GEP Recurrence

The current `reduceLinearLoopGeps` rewrites only the first matching loop per call, and `runO1` calls it twice. Matrix-family functions can contain more than two independent hot loops, so several loops still keep scalar index-to-address recomputation.

Slice 2 will wrap the existing single-loop rewrite in a bounded saturation driver:

- no functions with calls, preserving the compile-time guard added after `graph_coloring`
- recompute CFG/dominators after each successful rewrite
- stop when no rewrite happens or after a small fixed cap
- preserve existing direct, affine, layered, multi-address tests

### B. Single-Use GEP Store Fusion

The current codegen emits:

```asm
; GEP
load base from vreg slot
load index from vreg slot
lsl/add address
store address to vreg slot

; Store
load address from vreg slot
load value
str value, [address]
```

For `GEP` immediately followed by integer `Store` and the GEP result has one use, codegen can emit the same address calculation and store directly:

```asm
load base
load index
lsl index by 2
load value
str value, [base, index]
```

This is target-generic within AArch64 addressing and does not depend on sample names. It intentionally starts with integer stores only; loads and float stores can be added after measuring interactions with existing load-consumer fusion.

## Tests

- Add an analysis test where three sequential loops all use linear `GEP(base, i)` stores; before saturation, only two are handled by the two existing `reduceLinearLoopGeps` calls.
- Add an asm-shape test for `arr[i] = value` ensuring the single-use GEP address spill disappears.
- Add a runtime test with indexed stores and reads to guard semantics.

## Risks

- Repeated loop rewriting can increase compile time if the cap is too high or analysis is recomputed excessively. Keep the cap small and retain the no-call guard.
- GEP/store fusion must not affect cases where the address value is reused. Require single-use and immediate consumer.
