# Phase F1 Forward `!=` Guard Canonicalization Design

**Context**

Phase E already gave the HIR O1 path a shared narrow forward-loop guard matcher for:

- `i < C`
- `i <= C`
- `C > i`
- `C >= i`

That matcher now feeds both zero-fill idiom recognition and linear address recurrence rewriting.

**Problem**

There is still a common forward-loop family that remains outside the shared entry:

- `i != C`
- `C != i`

When these loops are exact-trip forward walks under a constant positive step, they are semantically just another spelling of the same canonical induction family. Today the current matcher rejects them entirely, so all downstream consumers miss them.

**Approaches Considered**

1. Keep `!=` loops unsupported and wait for a generalized loop framework.
   This leaves a useful and still-conservative entry gap open.

2. Extend the current shared forward-loop guard matcher with a narrow exact-trip `!=` proof.
   This keeps the change local and reusable by all current consumers.

3. Add ad-hoc `!=` handling separately to each pass.
   This repeats logic and recreates the drift Phase E4 was specifically trying to remove.

**Recommendation**

Use approach 2.

**Design**

Broaden `matchForwardLoopGuard` so it can also recognize:

- `phi != const_bound`
- `const_bound != phi`

but only when the loop can be proven to be an exact-trip forward walk.

For this slice, require:

- the induction init is an explicit integer constant
- the backedge update is `next = current + const_step`
- `const_step` is a positive constant
- `const_bound` is an explicit integer constant
- `init < const_bound`
- `(const_bound - init)` is divisible by `const_step`

When those facts hold, normalize the loop to the same guard facts current consumers already expect:

- identified induction `Phi`
- preheader incoming
- body backedge incoming
- body label
- exit label
- normalized exclusive upper bound = `const_bound`

**Narrow Scope**

Keep this slice conservative:

- constant init only
- constant positive step only
- constant bound only
- no reverse loops
- no symbolic step or symbolic exact-trip proof
- no branch inversion yet

**Testing**

Add:

- one structural regression showing a `!=`-guarded linear `GEP` loop now produces an address `Phi`
- one runtime regression showing a `!=`-guarded zero-fill or linear walk preserves execution

**Success Criteria**

- the structural regression fails before implementation
- after implementation, the shared guard matcher accepts the exact-trip `!=` family
- downstream zero-fill / LSR consumers benefit without duplicate guard logic
- sequential verification remains green
