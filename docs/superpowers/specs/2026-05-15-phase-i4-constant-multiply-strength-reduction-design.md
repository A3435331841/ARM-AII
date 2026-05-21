# Phase I4 Constant Multiply Strength Reduction Design

**Goal:** Lower scalar integer multiplication by common constants into cheaper AArch64 shift/add/sub sequences without depending on benchmark names.

## Reference Inputs

- `T202500000205464-2455/src/arm/StrengthReduct.cpp` rewrites `x * C` when `C` is a power of two, a two-bit constant, or one bit away from a power of two.
- `arm_136/arm/docs/asm-analysis/optimization-plans/matmul-plan.md` identifies row-major stride arithmetic, affine row recurrence, and backend instruction selection as matrix-family bottlenecks.
- Current P1 quick data still shows large gaps in `01_mm`, `matmul`, `many_mat_cal`, `transpose`, `sl`, and `h-5`; all naturally contain fixed stride or fixed scalar multipliers.

## Chosen Approach

Implement this as a codegen lowering, not a HIR rewrite:

- HIR already exposes integer `Mul` with constants after existing constant propagation.
- AArch64 codegen can emit the cheaper instruction sequence without adding new IR ops.
- Keeping it in codegen avoids changing middle-end legality for signed overflow. AArch64 `w` arithmetic already has the same 32-bit wraparound behavior as the previous `mul w`.

## Patterns

The lowering handles scalar integer `Mul(x, C)` and `Mul(C, x)` when `C` is known in the codegen constant table:

- `C == 0`, `C == 1`, `C == -1`
- positive or negative power of two: `lsl`, optional `neg`
- two set bits: two shifts plus `add`, optional `neg`
- `2^high - 2^low`: two shifts plus `sub`, optional `neg`

Everything else falls back to the old `mul`.

## Guards

- `-O1` only.
- Scalar integer only.
- The constant must be available structurally in codegen, not inferred from names or paths.
- `INT32_MIN` falls back to `mul` to avoid undefined host-side negation.
- The lowering must respect load-argument forwarding. If the first operand came from a fused preceding `Load`, the generated sequence must reuse the live `w8` value instead of reloading the virtual slot.

## Tests

- Assert `a * 64` uses `lsl` and no generic `mul`.
- Assert `a * 12` uses shift-add and no generic `mul`.
- Assert `a * 60` uses shift-sub and no generic `mul`.
- Runtime check negative input for all three shapes.

## Risk

This is a foundation block. It reduces generic multiply cost, but it does not by itself solve the larger matrix gap, which is still dominated by address/value recurrence and stack-backed virtual-register traffic.
