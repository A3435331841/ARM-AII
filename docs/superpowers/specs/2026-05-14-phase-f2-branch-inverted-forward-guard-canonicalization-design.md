# Phase F2 Branch-Inverted Forward Guard Canonicalization Design

**Context**

Phase F1 already broadened the shared forward-loop guard matcher from a narrow ordered-compare family to a conservative exact-trip `!=` family. Downstream consumers still depend on that same centralized matcher:

- zero-fill idiom recognition
- linear address recurrence rewriting

**Problem**

There is still a common shape gap: some forward loops express the same entry condition through the opposite branch orientation, or through a frontend-visible negated condition that wraps the compare.

Typical equivalent spellings now missing include:

- direct inverted branch shape: `condbr (i >= C), exit, body`
- frontend negated shape: `while (!(i >= C))`
- exact-trip negated shape: `while (!(i == C))`

These are still semantically forward loops, but the current matcher assumes:

- body is always the true branch target
- the compared predicate itself is already the “enter body” predicate

**Approaches Considered**

1. Keep branch-inverted loops unsupported and wait for a generalized loop framework.
   This leaves another high-frequency spelling gap around the exact families we already support.

2. Teach each consumer how to interpret branch inversion or `!cmp`.
   This repeats logic and recreates the drift that Phase E4/F1 were removing.

3. Broaden the shared matcher so it can normalize branch polarity and a narrow compare-to-zero wrapper.
   This keeps the change local and preserves the single-entry design.

**Recommendation**

Use approach 3.

**Design**

Broaden `matchForwardLoopGuard` in two layers:

1. Parse more raw compare spellings into a normalized “phi compared to constant bound” relation.
   This should cover:
   - `phi < C`
   - `phi <= C`
   - `phi > C`
   - `phi >= C`
   - `phi == C`
   - `phi != C`
   and their commuted constant-on-left forms.

2. Normalize branch polarity before deciding whether the loop is a supported forward family.
   The matcher should identify which `CondBr` target is the real loop body by checking the matched induction `Phi` backedge label, not by assuming the true edge is always the body edge.

Additionally, accept one narrow frontend-visible wrapper:

- `IEq(inner_cmp, 0)` meaning `!inner_cmp`
- `INe(inner_cmp, 0)` meaning truth-preserving compare-to-zero

This keeps `while (!(i >= C))` and similar spellings inside the same centralized matcher without needing a separate pre-pass.

After polarity normalization, keep the supported forward-entry families narrow:

- `phi < bound`
- `phi <= bound`
- `phi != bound` when exact-trip proof succeeds

Keep the same exact-trip proof from F1 for normalized `!=`.

**Narrow Scope**

This slice still does not attempt:

- reverse loops
- symbolic bounds
- symbolic steps
- generalized boolean simplification
- arbitrary compare DAG peeling

**Testing**

Add:

- one hand-written HIR structural regression with a direct branch-inverted `CondBr` shape proving linear `GEP` recurrence still becomes an address `Phi`
- one source-level regression with a negated forward guard spelling proving runtime behavior remains correct
- one source-level or assembly-facing regression showing negated forward zero-fill still collapses into `memset`

**Success Criteria**

- the new regressions fail before implementation
- after implementation, the shared matcher accepts direct branch-inverted and narrow negated-guard spellings of already-supported forward families
- zero-fill and linear recurrence consumers benefit without duplicate guard logic
- sequential verification remains green
