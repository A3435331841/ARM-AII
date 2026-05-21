# Phase E4 Forward Loop Guard Canonicalization Design

**Context**

Phase E1 through E3 already broadened the current HIR O1 loop/scalar path from zero-start `i += 1` array walks to constant-start, constant positive-step, and invariant row-base plus linear element-walk compositions. The next highest-value blocker is not another isolated rewrite. It is the fact that the loop header guard is still consumed in a very rigid spelling, which prevents the existing zero-fill and linear-address recurrence passes from recognizing several equivalent forward-loop forms.

**Problem**

Today the relevant passes still assume a narrow loop header shape:

- the compare must already be the exact shape the pass expects
- the induction `Phi` is assumed to be the first useful header `Phi`
- the forward upper bound is assumed to already be in exclusive `<` form

That leaves real gaps even when the loop is still semantically the same forward constant-bound family, for example:

- `while (i <= 31)` instead of `while (i < 32)`
- `while (8 > i)` instead of `while (i < 8)`
- headers containing more than one `Phi`, where the compare uses the real induction `Phi` but it is not the first header `Phi`

**Approaches Considered**

1. Broaden each pass independently.
   This is the smallest edit count, but it duplicates guard reasoning and keeps zero-fill and LSR drifting apart.

2. Add one shared narrow forward-loop-guard matcher and keep the rest of the passes conservative.
   This keeps the scope small while letting multiple passes consume the same canonical loop facts.

3. Start a generalized loop canonicalization framework now.
   This is the long-term direction, but it is too large for the current Phase E slice and would blur correctness boundaries.

**Recommendation**

Use approach 2.

**Design**

Add one shared helper in `compiler/src/opt/pass_manager.cpp` that matches a narrow forward integer loop guard from the existing header block and exposes:

- which header `Phi` is the actual induction `Phi`
- the induction backedge value and preheader incoming value
- the loop body label chosen by the current `CondBr`
- the loop exit label
- the canonical exclusive upper bound for the supported forward family

The helper should only accept the following true-means-continue compare forms:

- `i < C`
- `i <= C`
- `C > i`
- `C >= i`

and canonicalize them to the same internal notion of a forward loop with an exclusive upper bound.

This helper is intentionally narrow:

- constant integer upper bounds only
- two-input integer induction `Phi` only
- no branch inversion
- no `!=`
- no negative-step or reverse-direction loops
- no dynamic or symbolic bound canonicalization

**Consumers**

- `recognizeZeroFillLoops` should use the shared helper so `<=`/commuted forward guards still fold to `MemZero`/`memset`.
- `reduceLinearLoopGeps` should use the shared helper so it picks the induction `Phi` used by the compare instead of blindly taking the first header `Phi`, while also accepting the same commuted/inclusive forward-guard family.

**Testing**

Add three regressions:

- source-level zero-fill loop with `i <= 31`, asserting the optimized assembly still uses `memset`
- hand-written HIR structural regression with multiple header `Phi`s and a commuted `8 > i` compare, asserting linear-address recurrence still creates the extra address `Phi`
- source-level runtime regression using `while (8 > i)` to ensure the broader guard family preserves semantics end-to-end

**Out Of Scope**

- full loop canonicalization
- generalized compare normalization
- branch inversion support
- reverse loops and negative steps
- non-constant bounds

**Success Criteria**

- the new regressions fail before implementation
- the new regressions pass after the shared matcher is wired in
- existing Phase D/Phase E O1 regressions remain green under sequential verification
