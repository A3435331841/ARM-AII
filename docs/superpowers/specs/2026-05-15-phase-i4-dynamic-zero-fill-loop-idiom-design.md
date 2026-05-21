# Phase I4 Dynamic Zero-Fill Loop Idiom Design

## Context

The existing O1 pipeline recognizes several constant-bound zero-fill loops and lowers them to `MemZero` / `memset`. The matrix/address P1 benchmarks still contain dynamic-bound clears, for example row clears shaped like `while (j < n) C[i][j] = 0; j = j + 1`. Current assembly still emits element-by-element stores for those loops.

Reference inputs all point to this as a main matrix gap:

- `reference/analysis/01_mm/analysis.md`: O2 replaces zero initialization loops with `memset`.
- `arm_136/arm/docs/asm-analysis/optimization-plans/matmul-plan.md`: matrix kernels rely on zero-forwarding and row-recursive memory lowering.
- `T202500000205464-2455` uses loop canonicalization / loop idioms before backend strength reduction.

## Design

Extend the existing zero-fill recognizer rather than building a separate loop pass:

- Keep the existing fixed-size `MemZero(args={base}, imm=bytes)` behavior.
- Allow a dynamic-byte form: `MemZero(args={base, byteCount}, imm=0)`.
- Recognize `i = 0; while (i < bound) { base[i] = 0; i = i + 1; }` when:
  - the induction starts at constant zero;
  - the step is exactly positive one;
  - the body has exactly the existing narrow zero-store/GEP/update shape;
  - the bound is an integer SSA value, not an address or array;
  - the loop body has no calls and no other stores.
- Insert `byteCount = bound * 4` in the preheader and emit dynamic `memset(base, 0, byteCount)`.

This is structural, not sample-specific. If any proof fails, the loop remains unchanged.

## Boundaries

- Only one-dimensional element-walk over 4-byte int elements.
- Only zero start and step one in this slice.
- No attempt to prove non-negative dynamic bounds beyond the existing source loop guard. If runtime `bound <= 0`, the original loop does zero iterations; the recognizer must preserve that by guarding the dynamic `memset` with the same condition or by only firing where the guard makes the preheader call safe.

## Validation

- Add red asm and runtime tests for dynamic-bound zero-fill.
- Re-run existing constant-bound zero-fill, linear GEP, direct-memory/RMW tests.
- Run build, public/h_functional suites, and P1 quick.
