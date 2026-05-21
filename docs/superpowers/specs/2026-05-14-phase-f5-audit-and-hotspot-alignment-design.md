# Phase F5 Audit And Hotspot Alignment Design

**Context**

Phase F1 through F4 already broadened the current HIR O1 pipeline in two directions:

- more forward-loop guard spellings can enter the shared loop matcher
- more narrow LICM output can feed the existing zero-fill and linear-recurrence consumers

The code now has enough loop-entry coverage that continuing to add another tiny compare family first would be the wrong next move unless the current boundary is audited against:

- fresh functional regressions
- recent correctness fixes
- representative performance hotspots

**Problem**

`reference/PHASE_F_PROGRESS.md` was still describing `F5` as planned work even though the code had already accumulated:

- a HIR terminator-tail cleanup fix that unblocked `break/continue`
- a loop-aware Mem2Reg phi-incoming repair that fixed `sortC`
- full fresh green O1 functional coverage across both functional suites

Without a real `F5` audit, the project would keep talking about “more guard canonicalization” while missing the fact that:

- the current HIR loop pipeline is now functionally much stronger than the old docs claim
- the remaining hotspots are starting to point at lower-level arithmetic/codegen work rather than another HIR guard-family expansion

**Approaches Considered**

1. Keep extending Phase F with another compare or invariant family first.
   This would hide the real current boundary and risk growing Phase F without a clean handoff.

2. Close Phase F only with functional regressions and skip performance evidence.
   This would leave the “next phase” choice too speculative.

3. Use `F5` as a true audit-and-handoff slice: refresh correctness evidence, refresh a curated hotspot benchmark set, document the real gains and remaining bottlenecks, then start the next major phase from that evidence.

**Recommendation**

Use approach 3.

**Design**

Treat `F5` as the closing audit for the whole Phase F family, not as another optimizer feature.

The audit should:

- record the two fresh correctness fixes that were needed after F4
- record fresh full O1 results for:
  - `functional`
  - `h_functional`
- record a curated hotspot benchmark comparison for:
  - `01_mm1`
  - `conv2d-1`
  - `fft0`
  - `huffman-01`
  - `matmul1`
  - `03_sort1`
  - `crypto-1`
  - `crc1`

The handoff should then make one explicit conclusion:

- Phase F is complete as a “HIR loop-entry broadening and pass-cooperation” phase
- the next major phase should pivot toward hotspot-guided low-level arithmetic/codegen strengthening

**Testing**

Use sequential verification only:

- build
- targeted regressions for the two fresh fixes
- full `h_functional` O1
- full `functional` O1
- curated hotspot O0/O1 benchmark comparison

**Success Criteria**

- `PHASE_F_PROGRESS` reflects the true current state instead of stale planned text
- Phase F is clearly marked complete through `F5`
- the audit captures both correctness gains and remaining hotspot bottlenecks
- the next major phase is chosen from fresh evidence rather than guesswork
