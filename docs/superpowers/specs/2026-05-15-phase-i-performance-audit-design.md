# Phase I Performance Audit Design

**Goal:** Re-rank optimization work using a full `ours -O1` performance sweep instead of continuing to optimize against a single hotspot in isolation.

**Why now:** I1-I3 proved useful on `crypto-1`, but the failed I4 experiment showed that locally plausible changes can still be globally wrong. The next step should be driven by a whole-suite view of where runtime and score are actually being lost.

**Approach:**

1. Run a full performance quick sweep for `ours -O1` only, using cached `benchmarks/latest` O2/O3 baselines.
2. Group results by benchmark family, not by single case, so priorities reflect repeatable structural problems rather than one sample.
3. Combine three evidence layers for each hotspot family:
   - full-suite scoreboard data
   - existing `reference/analysis/*/analysis.md`
   - read-only `arm_136` coverage/status material
4. Rank optimization work by **combined value**, not just worst single score:
   - total family drag on average score
   - absolute runtime cost
   - likelihood that one structural optimization helps multiple families
5. Use the audit to choose the next optimization cluster, even if that means pausing `crypto` temporarily.

**Likely optimization clusters to compare:**

- scalar/bit-idiom recovery (`crypto`, `crc`, `huffman`)
- loop-carried scalar and fixed-trip loop cleanup (`crypto`, `h-4`, `h-5`)
- address-strength reduction / array recurrence cleanup (`01_mm`, `matmul`, `sl`, `transpose`, `conv2d`)
- recursive or function-shape cleanup (`fft`, `h-1`)

**Decision rule:** prefer the next change set that is both structurally broad and independent enough to land as a coherent optimization unit, rather than continuing with tiny isolated rewrites.
