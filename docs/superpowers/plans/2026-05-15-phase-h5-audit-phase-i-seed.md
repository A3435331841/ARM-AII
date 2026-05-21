# Phase H5 Audit And Phase I Seed Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Close Phase H with evidence, distinguish real regressions from quick-run noise, and seed Phase I around the remaining `crypto-1` hotspot.

**Architecture:** H5 is an audit and planning phase, not a broad feature phase. It reuses the fixed `benchmarks/latest` O2/O3 baselines, runs fresh compiler verification, probes `crypto-1` and `crc1` with quick repeated ours-only runs, and records a Phase I plan only if the evidence points to a stable next target.

**Tech Stack:** Python unittest and benchmark harnesses under `compiler/tests`, existing AArch64 compiler binary under `compiler/build/compiler`, documentation in `reference/PHASE_H_PROGRESS.md` and `docs/superpowers/plans`.

---

### Task 1: Full Compiler Regression

**Files:**
- Read: `compiler/tests/test_o1_optimizations.py`
- Modify: `reference/PHASE_H_PROGRESS.md`

- [x] **Step 1: Run full O1 unittest suite**

Run: `rtk proxy bash -lc 'cd compiler && python3 -m unittest tests.test_o1_optimizations.O1OptimizationAsmTest'`

Expected: all tests pass.

Observed: `Ran 122 tests in 431.525s ... OK` after correcting one stale assertion in `test_invariant_bound_phi_linear_gep_is_strength_reduced_into_address_phi`; the folded invariant self-Phi is now safely gone, and the original GEP absence check still enforces the intended LSR behavior.

- [x] **Step 2: Confirm build still passes**

Run: `rtk proxy bash -lc 'cd compiler && cmake --build build'`

Expected: `[100%] Built target compiler`.

Observed: `[100%] Built target compiler`.

### Task 2: Quick-Run Stability Probe

**Files:**
- Read: `benchmarks/quick/scoreboard.md`
- Modify: `reference/PHASE_H_PROGRESS.md`

- [x] **Step 1: Probe current hotspots with repeat 3**

Run: `rtk proxy bash -lc 'cd compiler && python3 tests/bench_cases.py --repeat 3 --modes ours --compiler-arg -O1 --baseline-dir ../benchmarks/latest --output-dir ../benchmarks/h5_probe ../测试样例/performance/crypto-1.sy ../测试样例/performance/crc1.sy'`

Expected: both cases status `ok`; results show whether `crc1` is true regression or single-run noise.

Observed: both cases status `ok`.

- [x] **Step 2: Inspect scoreboard**

Read `benchmarks/h5_probe/scoreboard.md` and `benchmarks/h5_probe/case_summary.csv`; record average scores and hotspots.

Observed:

- `crypto-1`: `691.361 ms`, score vs O2 `18.416`, score vs O3 `21.138`.
- `crc1`: `36.310 ms`, score vs O2 `81.860`, score vs O3 `81.002`.
- Conclusion: `crypto-1` is the stable main hotspot; `crc1` H4 single-run `65 ms` was noise rather than a stable regression.

### Task 3: Crypto Evidence Gathering

**Files:**
- Read: `测试样例/performance/crypto-1.sy`
- Read: `benchmarks/latest/asm/o2/crypto-1.s`
- Read: `benchmarks/latest/asm/o3/crypto-1.s`
- Create/Modify: `docs/superpowers/plans/2026-05-15-phase-i1-crypto-structural-optimization.md`

- [x] **Step 1: Inspect source and asm hotspot evidence**

Compare current structural opportunities: pseudo-bitwise helpers, rotate expressions, fixed-size local array initialization, 64/80-round loops, and message schedule loops.

Observed: after H4, the source-level remaining pressure is `crypto-1`'s `get_random` global state helper and the `pseudo_md5`/`pseudo_sha1` fixed-round loops. The immediate high-confidence target is a structural single-block helper inliner extension for helpers with scalar global state loads/stores, followed by local scalar cleanup after helper expansion.

- [x] **Step 2: Seed Phase I1 plan**

Write a plan that targets one high-confidence, general `crypto-1` optimization family with TDD steps and explicit non-compliance guardrails.

Observed: Phase I starts with conservative single-block global-state helper inlining, then block-local scalar expression convergence. Dedicated plans are:

- `docs/superpowers/plans/2026-05-15-phase-i1-global-state-helper-inlining.md`
- `docs/superpowers/plans/2026-05-15-phase-i2-block-local-scalar-convergence.md`

### Task 4: Final H5 Documentation

**Files:**
- Modify: `reference/PHASE_H_PROGRESS.md`
- Modify: `reference/architecture/ARCHITECTURE.md` if current boundary changes

- [x] **Step 1: Record audit evidence**

Add H5 verification commands, h5_probe scores, and current true progress.

- [x] **Step 2: Mark Phase H closed or identify carry-over**

If no blocker remains, mark Phase H complete and Phase I next; otherwise document exact carry-over risk.

Observed: Phase H closed. Carry-over is intentionally moved to Phase I: continue reducing `crypto-1` using structural, semantic optimizations only.
