# Phase G2 Benchmark Scoring And ASM Evidence Design

**Context**

Phase G1 already moved Phase G into hotspot-oriented low-level optimization and proved that the project can land narrow backend wins with targeted evidence.

The next missing piece is not another isolated codegen tweak. The project still lacks a stable way to answer these questions with fresh data:

- how far current output is from a modern compiler `-O2` / `-O3`
- whether a new optimization actually improves hotspot runtime on average
- which cases are now the highest-value optimization targets
- which reference assembly patterns exist in `O2/O3` but are still absent from our own generated assembly

Current state:

- `compiler/tests/bench_cases.py` can time our compiler pipeline once per case, but only for one mode at a time
- existing `reference/performance/*_O2.s` and `*_O3.s` files provide static reference assembly, but there is no automatic capture of our latest generated assembly beside them
- there is no persisted five-run baseline, no scoring table, and no hotspot ranking derived from the gap to `O2/O3`

**Problem**

Without a repeatable baseline/reporting pipeline, optimization work is still guided partly by intuition and scattered one-off CSV files. That makes it hard to measure progress phase by phase and hard to explain why the next optimization slice should target a specific hotspot.

**Approaches Considered**

1. Keep using ad-hoc CSV runs and manual spreadsheet comparison.
   This is too fragile and does not match the project’s phase-based documentation style.

2. Extend the benchmark script into a reusable performance evidence pipeline with persisted artifacts, five-run means, scoring, and assembly capture.
   This directly addresses the user’s request and creates durable infrastructure for all later phases.

3. Skip infrastructure and jump straight to the next optimizer feature.
   This would likely produce more code without improving the project’s ability to judge whether optimizations matter.

**Recommendation**

Use approach 2.

**Design**

Treat this as `Phase G2`, a larger infrastructure slice that makes later Phase G optimization work measurable.

Scope for G2:

- extend `compiler/tests/bench_cases.py` so it can benchmark:
  - our compiler (`ours`)
  - modern baseline compiler `-O2`
  - modern baseline compiler `-O3`
- run each case five times and record:
  - raw per-run runtime samples
  - arithmetic mean runtime
  - compile/link timing for completeness
  - timeout / status information
- persist artifacts under `reference/analysis/benchmarks/` instead of temporary files
- produce a consolidated score table that compares our latest run to baseline means
- compute per-case scores as:
  - `score_vs_o2 = 100 * o2_mean_ms / ours_mean_ms`
  - `score_vs_o3 = 100 * o3_mean_ms / ours_mean_ms`
  - scores may exceed `100` if we are faster
- compute aggregate averages across all successful rows
- rank hotspots by absolute slowdown gap and low score so later optimization work has a data-driven priority list
- capture our latest generated assembly for measured cases and save it beside reference `O2/O3` assembly paths so analysis docs can compare:
  - `ours` latest asm
  - reference `O2`
  - reference `O3`

Implementation boundaries:

- reuse existing `reference/performance/*.cpp` as the modern-compiler source of truth instead of introducing a new `.sy -> .cpp` conversion path inside the benchmark runner
- keep the runtime/link path compatible with the current AArch64 + `qemu-aarch64` harness
- keep case execution sequential to avoid the known WSL `Text file busy` issue
- do not try to solve profile-guided benchmarking or statistical significance in G2; five-run mean is enough for this phase

Artifact layout:

- `benchmarks/latest/`
  - raw CSV/JSON results
  - consolidated scoreboard CSV/Markdown
  - copied latest `ours` assembly for benchmarked cases
- case-specific asm evidence can also be mirrored under:
  - `reference/analysis/<case-group>/ours_latest.s`
  if that mapping is straightforward for the chosen cases

**Testing**

Add Python unittest coverage for the new pure helpers first:

- reference source path resolution for a benchmark case
- score computation with `>100` support
- summary aggregation / hotspot ordering from synthetic data

Then run targeted script-level commands on a curated case subset to prove:

- `ours`, `o2`, and `o3` all execute
- five-run mean artifacts are written
- scoreboard output is generated
- our latest assembly is captured

**Success Criteria**

- fresh tests prove the new helper logic
- a benchmark slice produces persisted five-run baseline artifacts for `ours`, `O2`, and `O3`
- a consolidated scoreboard is generated with per-case and aggregate scores
- latest `ours` assembly is saved for measured cases and can be compared with reference `O2/O3`
- `reference/PHASE_G_PROGRESS.md` records G2 as completed infrastructure and clearly points the next optimizer slice at the hottest remaining gaps
