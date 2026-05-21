# Phase H1 Cached Baseline Scoring Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Add a quick benchmark path that runs only our compiler while reusing cached five-run `O2/O3` baselines for scoring.

**Architecture:** Extend `compiler/tests/bench_cases.py` instead of adding a parallel scorer. The harness will load baseline rows from an existing `summary.json`, merge only missing `O2/O3` values into fresh current rows, then reuse the existing scoreboard normalization and artifact writers.

**Tech Stack:** Python standard library, existing unittest suite, existing AArch64/qemu benchmark harness.

---

### Task 1: Lock Cached Baseline Merge Behavior

**Files:**
- Modify: `compiler/tests/test_o1_optimizations.py`
- Modify: `compiler/tests/bench_cases.py`

- [x] **Step 1: Add failing tests**

Add tests that create a synthetic baseline `summary.json`, merge it into an `ours`-only scoreboard row, and verify scores are computed from cached `O2/O3` means.

- [x] **Step 2: Run tests and confirm red**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 -m unittest tests.test_o1_optimizations.O1OptimizationAsmTest.test_cached_baseline_rows_merge_into_ours_scoreboard tests.test_o1_optimizations.O1OptimizationAsmTest.test_cached_baseline_does_not_override_fresh_baseline_modes'
```

Expected red cause: `bench_cases_module` has no `load_cached_baseline_rows`.

### Task 2: Implement Cached Baseline Loading

**Files:**
- Modify: `compiler/tests/bench_cases.py`

- [x] **Step 1: Add `load_cached_baseline_rows(path)`**

Read `path/summary.json`, load `scoreboard_rows`, and return a map keyed by case name.

- [x] **Step 2: Add `merge_cached_baselines(rows, baseline_rows, baseline_dir)`**

For each current row, fill only missing `o2_*` / `o3_*` fields from the cached row. Do not override a freshly measured `o2_mean_ms` or `o3_mean_ms`.

- [x] **Step 3: Re-run targeted tests**

Run the two H1 tests again and require `OK`.

### Task 3: Add CLI And Artifact Metadata

**Files:**
- Modify: `compiler/tests/bench_cases.py`

- [x] **Step 1: Add `--baseline-dir`**

When provided, load cached baseline rows after the current modes finish and before scoreboard summary generation.

- [x] **Step 2: Persist metadata**

Add `baseline_dir` to `summary.json` config and a per-row `baseline_source` column in `scoreboard.csv` so quick runs are distinguishable from full refreshes.

- [x] **Step 3: Run a quick benchmark smoke test**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/bench_cases.py --repeat 1 --modes ours --compiler-arg -O1 --baseline-dir ../benchmarks/latest --output-dir ../benchmarks/quick ../测试样例/performance/crc1.sy'
```

Expected: output artifacts under `benchmarks/quick`, with cached O2/O3 columns populated.

### Task 4: Update Project Documentation

**Files:**
- Modify: `reference/PHASE_G_PROGRESS.md`
- Create: `reference/PHASE_H_PROGRESS.md`
- Modify: `reference/architecture/ARCHITECTURE.md`

- [x] **Step 1: Close Phase G with audit state**

Mark G6 as complete and note that Phase H begins from fixed-baseline workflow plus compliance tightening.

- [x] **Step 2: Add Phase H progress**

Record H1 as the current subphase, with exact quick-run command and the current true project position.

- [x] **Step 3: Update architecture benchmark section**

Distinguish “refresh baseline” from “quick iteration”.

### Task 5: Verify H1

**Files:**
- Modify: all H1 touched files

- [x] **Step 1: Run targeted H1 tests**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 -m unittest tests.test_o1_optimizations.O1OptimizationAsmTest.test_cached_baseline_rows_merge_into_ours_scoreboard tests.test_o1_optimizations.O1OptimizationAsmTest.test_cached_baseline_does_not_override_fresh_baseline_modes tests.test_o1_optimizations.O1OptimizationAsmTest.test_benchmark_summary_ranks_hotspots'
```

- [x] **Step 2: Run the full O1 optimization unittest slice**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 -m unittest tests.test_o1_optimizations.O1OptimizationAsmTest'
```

- [x] **Step 3: Record next subphase**

Update Phase H progress to make H2 the next optimization step: compliance audit and semantic tightening before any new helper rewrite.

Observed:

- `Ran 3 tests in 0.002s ... OK` for targeted H1 tests.
- `benchmarks/quick/scoreboard.csv` populated cached `O2/O3` values from `/mnt/c/users/34353/desktop/arm_xjx/benchmarks/latest`.
- `Ran 110 tests in 401.174s ... OK` for the full O1 optimization unittest slice.
