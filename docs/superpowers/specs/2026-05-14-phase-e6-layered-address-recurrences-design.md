# Phase E6 Layered Address Recurrences Design

**Context**

Phase E1 through E5 already let the HIR O1 loop path recognize and rewrite:

- constant-start / constant-step linear walks
- invariant row-base hoist plus recurrence resweep
- a narrow shared forward-loop-guard family
- multiple independent `GEP(base_k, induction)` streams in one loop

But the recurrence rewrite still treats each carried address as independent.

**Problem**

Today `reduceLinearLoopGeps` can rewrite:

- `addr0 = GEP(base, induction)`

and, after E5, several siblings of that same shape.

It still stops one layer too early when the loop body rebuilds a dependent address from an already-linear address, such as:

- `row = GEP(base, induction_like_stride_index)`
- `elem = GEP(row, invariant_column_offset)`

In that case the root address stream is carried, but the dependent address is still rebuilt every iteration inside the loop body.

**Approaches Considered**

1. Keep carrying only the root address stream and rely on later cleanup.
   This leaves the main layered recurrence gap open.

2. Broaden the current recurrence rewrite so it can carry a small layered family inside the same loop.
   This keeps the change local to `reduceLinearLoopGeps`.

3. Replace the recurrence rewrite with a generalized scalar-evolution framework.
   This is still too large for the current Phase E slice.

**Recommendation**

Use approach 2.

**Design**

Broaden `reduceLinearLoopGeps` so one supported loop can carry a small DAG of address recurrences instead of only independent roots.

Supported root candidates remain unchanged:

- `GEP(preheader_base, induction)`

New dependent candidates are allowed when they are built from an already-supported carried address:

- `GEP(parent_candidate, invariant_offset)`

where:

- `parent_candidate` is another supported recurrence candidate in the same loop body
- `invariant_offset` is already visible from the preheader
- the loop still has one recognized induction and one recognized positive constant step

For each dependent candidate:

- build its preheader start address from the parent candidate’s start address
- insert its own address `Phi` in the header
- advance it in the latch with the same recognized step as the parent stream
- replace all uses of the original body-local dependent `GEP`

This can be applied repeatedly in body order, so a small layered chain is supported as long as every layer depends on an already-supported carried address and uses a preheader-visible invariant offset.

**Narrow Scope**

Keep this slice conservative:

- one recognized induction and one recognized positive constant step
- root candidates still must start from preheader-defined bases
- dependent candidates must be `GEP(parent_candidate, invariant_offset)` only
- invariant offsets must already be visible from the preheader
- no reverse loops
- no symbolic step changes between layers
- no general candidate merging or alias reasoning

**Testing**

Add:

- one structural HIR regression where a root linear address and its dependent column-offset address are both expected to become carried addresses
- one runtime regression built from hand-written HIR plus backend execution to ensure the layered rewrite preserves generated code behavior

**Success Criteria**

- the structural regression fails before implementation because the dependent `GEP` still remains in the loop body
- after implementation, the header gains one extra address `Phi` for the dependent stream
- the loop body no longer rebuilds either the root or dependent supported `GEP`
- full sequential verification remains green
