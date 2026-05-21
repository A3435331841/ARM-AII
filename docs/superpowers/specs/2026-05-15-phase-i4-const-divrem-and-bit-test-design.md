# Phase I4 Const DivRem And Bit-Test Design

**Goal:** Strengthen the P1 backend block by lowering general signed division/remainder by structural constants and by turning `% 2` branch tests into AArch64 bit-test branches.

## Reference Inputs

- `T202500000205464-2455/src/arm/StrengthReduct.cpp` and `src/rv/StrengthReduct.cpp` use the Granlund-Montgomery magic-multiply algorithm for signed constant division.
- `many_mat_cal-1` exposes a general fixed divisor `/ 3` after `val = val * val + 7`, and matrix/condition kernels commonly expose parity tests such as `x % 2 == 0`.
- Existing codegen only handled a small hand-written divisor set (`97`, `65535`, `998244353`, `19260817`) plus powers of two.

## Chosen Approach

Keep this slice in codegen:

- Use the existing constant table for immediate divisors.
- Generalize the existing `HotConstDivInfo` path to compute magic values for any positive non-power-of-two 32-bit divisor.
- Reuse the previous quotient emitter so `SDiv` and `SRem` share one implementation.
- Add a narrow branch-chain recognizer for `SRem(x, 2)` followed by `IEq/INe` against `0` or `1` and a single-use `CondBr`.

## Guard Conditions

- `-O1` only.
- Divisor must be structural constant and not `0`, `1`, or `INT32_MIN`.
- Power-of-two divisors keep the existing signed bias lowering.
- General magic lowering uses signed 32-bit semantics and preserves truncate-toward-zero behavior.
- `% 2` bit-test branch fires only for same-block, single-use `SRem -> compare -> CondBr`, optionally with one immediate constant instruction between rem and compare.
- If the remainder value has any other use, the normal remainder lowering remains.

## Expected Effect

For `/ 3`:

```asm
movz/movk magic
smull
asr
sub sign
```

For `% 2 == 0` used only by a branch:

```asm
tbnz w8,#0,odd_target
b even_target
```

This avoids materializing the signed remainder when only the low bit controls the branch.

## Tests

- Red/green asm test for `% 2 == 0` branch using `tbnz` and no signed remainder materialization.
- Red/green asm test for `/3`, `%3`, `/1000`, `%1000` avoiding `sdiv`.
- Runtime signed semantics for negative and positive `/3/%3` and `/1000/%1000`.

## Risk

Magic multiply is correctness-sensitive for negative dividends. Runtime tests include negative values, and the implementation follows the same algorithm family already used by the first-place reference project.
