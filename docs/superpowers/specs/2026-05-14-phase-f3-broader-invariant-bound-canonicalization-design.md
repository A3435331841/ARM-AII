# Phase F3 Broader Invariant Bound Canonicalization Design

**Context**

Phase F2 already broadened the shared forward-loop guard matcher to normalize:

- ordered forward compares
- exact-trip forward `!=`
- branch-inverted `CondBr` polarity
- a narrow `!cmp` compare-to-zero wrapper

Those normalized guard facts currently feed:

- zero-fill idiom recognition
- linear address recurrence rewriting

**Problem**

The current matcher still requires the compare bound to be an immediate integer constant accepted by `getConstIntImm`, which today only recognizes the narrow literal form:

- `Add` with no operands

That leaves out a common invariant-bound family where the bound is still compile-time constant, but is spelled through preheader SSA plumbing such as:

- `Copy(const)`
- `Add(const_a, const_b)`
- `Sub(const_a, const_b)`
- `Mul(const_a, const_b)`

These loops are still semantically inside the same forward-entry family, but the current matcher rejects them before downstream consumers can benefit.

**Approaches Considered**

1. Broaden directly to arbitrary loop-invariant runtime bounds.
   This would break the current zero-fill consumer, which still needs a compile-time byte count.

2. Keep requiring only literal immediates.
   This leaves a real family of preheader constant-bound loops outside the shared entry for no semantic reason.

3. Broaden only to loop-invariant bounds that can be recursively folded to an integer constant from SSA defs.
   This preserves the compile-time constant property that both current consumers already rely on.

**Recommendation**

Use approach 3.

**Design**

Replace the current literal-only constant query with a small recursive constant-int evaluator for SSA regs used by the shared matcher.

For this slice, the evaluator should conservatively support:

- `Copy(x)` where `x` folds to an integer constant
- `Add` literal form
- `Add(lhs, rhs)` when both operands fold to integer constants
- `Sub(arg)` unary negation when operand folds to an integer constant
- `Sub(lhs, rhs)` when both operands fold to integer constants
- `Mul(lhs, rhs)` when both operands fold to integer constants

Use the folded result only where the current matcher already requires a compile-time constant:

- compare bound extraction
- exact-trip `!=` step proof
- positive-step detection for linear address recurrence
- compare-to-zero wrapper recognition

Keep the scope narrow:

- no symbolic bounds
- no runtime-only invariant bounds
- no general SCCP replacement
- no interprocedural constant reasoning

**Testing**

Add:

- one structural regression showing a branch/compare bound defined via preheader `Copy` still enables address-`Phi` strength reduction
- one zero-fill regression showing a preheader arithmetic constant bound still collapses into `memset`
- one runtime regression showing a preheader constant-expression bound preserves the optimized loop result

**Success Criteria**

- the new regressions fail before implementation
- after implementation, the shared matcher accepts preheader constant-expression bounds while still materializing the same constant `exclusiveUpperBound`
- zero-fill and linear-address recurrence both benefit without custom per-pass handling
- sequential verification remains green
