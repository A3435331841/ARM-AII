# Phase F4 Broader Pure Invariant Motion Design

**Context**

Phase F1 through F3 kept broadening the shared forward-loop guard entry so more forward loops can enter the existing O1 loop pipeline.

That pipeline already has two narrow consumers that matter here:

- zero-fill idiom recognition
- linear-address strength reduction

It also already has a narrow LICM slice:

- `hoistLoopInvariantGlobalAddrs`
- `hoistSimpleLoopInvariantComputations`

Phase E3 made LICM cooperate with the second LSR sweep: if a loop rebuilds an invariant row-base pointer inside the body, LICM can hoist that pure `GEP(base, invariant)` and the later LSR re-sweep can then reduce `GEP(row_base, i)`.

**Problem**

That cooperation is still one-sided.

Today `recognizeZeroFillLoops` only runs before LICM and still matches the loop body too literally:

- the zero value is expected to be materialized inside the body
- the `+1` step helper is expected to be materialized inside the body
- the base address is effectively expected to still be a direct `GlobalAddr` shape

So a loop like:

- rebuild invariant row base
- write `0` through `GEP(row_base, i)`
- advance `i`

can now be normalized well enough for LICM plus the second LSR pass, but still misses `MemZero` / `memset`.

**Approaches Considered**

1. Broaden the first zero-fill matcher to understand arbitrary body-local invariant address DAGs.
   This would duplicate narrow LICM reasoning inside zero-fill and make the pass harder to audit.

2. Move LICM earlier than the first zero-fill attempt.
   This reopens earlier pass-ordering risks and changes more of the existing pipeline than this slice needs.

3. Keep the first zero-fill attempt, then rerun zero-fill after LICM and accept loop helpers that are now available from the preheader.
   This reuses the existing narrow LICM output instead of re-implementing it inside zero-fill.

**Recommendation**

Use approach 3.

**Design**

Keep the current early zero-fill run unchanged in role: it should still catch the simplest direct loops before any later loop rewrites.

After the first:

- zero-fill attempt
- LSR attempt
- unreachable-block prune

run the existing narrow LICM pass as today, then do one more zero-fill attempt before the final LSR re-sweep.

Broaden `recognizeZeroFillLoops` conservatively so it can match the same zero-fill loop when:

- the stored zero value reg is body-local or preheader-foldable to integer `0`
- the induction step helper reg is body-local or preheader-foldable to integer `1`
- the store address is still `GEP(loop_invariant_base, induction)`
- the loop-invariant base reg is already available in the preheader, including a pure invariant `GEP` hoisted there by LICM

Preserve the existing narrow fallback for direct body-local `GlobalAddr`:

- if the base is still a body-local `GlobalAddr`, clone it into the preheader as today
- otherwise require the final base reg to already be defined in the preheader

Do not broaden this slice to:

- arbitrary multi-store memset grouping
- non-unit element sizes
- runtime trip counts without compile-time byte size
- generalized loop-invariant address reasoning beyond what current LICM already materializes

**Testing**

Add:

- one asm regression where a row-slice zero loop now lowers to `memset` after the invariant row-base is hoisted
- one runtime regression proving the widened zero-fill path preserves neighboring row contents

**Success Criteria**

- the new row-base zero-fill regression fails before implementation
- after implementation, the same loop lowers to `MemZero` / `memset` without keeping the element-by-element body
- the widened path still preserves runtime behavior
- sequential verification remains green
