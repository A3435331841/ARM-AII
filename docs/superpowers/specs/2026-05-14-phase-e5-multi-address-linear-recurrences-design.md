# Phase E5 Multi-Address Linear Recurrences Design

**Context**

Phase E1 through E4 already gave the HIR O1 loop/scalar path a workable induction foundation:

- constant non-zero starts
- constant positive steps
- invariant row-base hoist plus recurrence resweep
- a narrow shared forward-loop-guard family

But the actual address recurrence rewrite still stops at the first useful address in the loop body.

**Problem**

Today `reduceLinearLoopGeps` assumes there is exactly one linear `GEP(base, induction)` worth rewriting in the loop body. As soon as the same induction drives a second address rebuild, the pass rejects the whole loop.

That leaves obvious loop shapes uncovered, such as:

- one induction writing two arrays in lockstep
- one induction loading from one array and storing to another
- one induction rebuilding several row/column-derived addresses that are all linear in the same index

This is now the next highest-value gap because the induction, guard, and hoisted-base groundwork is already in place.

**Approaches Considered**

1. Keep one-address recurrence and rely on later CSE or backend cleanup.
   This does not solve the main missed optimization and leaves common loops untouched.

2. Broaden the current recurrence rewrite from one candidate to a small vector of independent candidates under the same induction.
   This reuses the existing framework and keeps the change local.

3. Replace the current recurrence logic with a generalized scalar-evolution style framework.
   This is the long-term direction, but too large for the current Phase E slice.

**Recommendation**

Use approach 2.

**Design**

Broaden `reduceLinearLoopGeps` so one supported loop can carry several independent address recurrences at once, as long as all candidates share:

- the same induction register
- the same recognized step register / step constant
- the same loop body / header recurrence shape already supported today

For each supported `GEP(base_k, induction)` candidate:

- build the correct preheader start address
- insert one address `Phi` in the header
- insert one stepped `GEP(addr_phi_k, step)` in the latch path
- replace all uses of the original body-local `GEP` result with the corresponding address `Phi`

**Narrow Scope**

Keep this slice conservative:

- only independent `GEP(base_k, induction)` candidates
- all bases must already be defined in the preheader
- no nested address dependence between the recurrence candidates themselves
- no attempt to merge equivalent candidates
- no reverse loops
- no symbolic steps

**Testing**

Add:

- one hand-written HIR structural regression where two arrays are updated in the same loop body and both `GEP(base_k, i)` rebuilds should disappear
- one source-level runtime regression where two arrays are updated in lockstep under a constant positive-step loop

**Success Criteria**

- the new structural regression fails before implementation
- after implementation, the loop header contains one extra address `Phi` per supported address stream
- the loop body no longer rebuilds the original linear `GEP(base_k, induction)` candidates
- full sequential verification remains green
