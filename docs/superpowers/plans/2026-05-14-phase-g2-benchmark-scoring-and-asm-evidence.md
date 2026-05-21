# Phase G2 Benchmark Scoring And ASM Evidence Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Build a repeatable five-run benchmarking, scoring, and assembly-evidence pipeline that compares our compiler against modern `-O2` / `-O3` baselines.

**Architecture:** Extend the existing benchmark harness instead of creating a parallel tool. Keep execution sequential, reuse `reference/performance/*.cpp` for modern baseline compilation, persist benchmark artifacts under `benchmarks/latest/`, and generate both machine-readable data and a human-readable scoreboard that later optimization phases can consume directly.

**Tech Stack:** Python 3 benchmark/test harnesses, existing AArch64 cross toolchain + `qemu-aarch64`, C++ compiler binary already built under `compiler/build`, Phase G docs under `reference/` and `docs/superpowers/`.

---

## File Structure

- Create: `docs/superpowers/specs/2026-05-14-phase-g2-benchmark-scoring-and-asm-evidence-design.md`
- Create: `docs/superpowers/plans/2026-05-14-phase-g2-benchmark-scoring-and-asm-evidence.md`
- Modify: `compiler/tests/bench_cases.py`
- Modify: `compiler/tests/test_o1_optimizations.py`
- Modify: `reference/PHASE_G_PROGRESS.md`
- Modify: `reference/architecture/ARCHITECTURE.md`
- Create: `benchmarks/latest/` runtime artifacts via the benchmark script

### Task 1: Add Red Tests For Benchmark Helper Logic

**Files:**
- Modify: `compiler/tests/test_o1_optimizations.py`
- Test: `compiler/tests/test_o1_optimizations.py`

- [ ] **Step 1: Add a test for reference-source resolution**

Load the benchmark helper module and assert that a performance case such as `conv2d-1.sy` resolves to `reference/performance/conv2d-1.cpp`.

- [ ] **Step 2: Add a score-computation test**

Use synthetic timings and assert the helper returns `100 * baseline / ours`, including a case where the result is greater than `100`.

- [ ] **Step 3: Add an aggregate/hotspot summary test**

Use a synthetic result set and assert the summary orders the worst gaps first and computes the average score correctly.

- [ ] **Step 4: Run the targeted benchmark-helper tests and verify they fail**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 -m unittest tests.test_o1_optimizations.O1OptimizationAsmTest.test_benchmark_reference_cpp_resolution tests.test_o1_optimizations.O1OptimizationAsmTest.test_benchmark_score_can_exceed_hundred tests.test_o1_optimizations.O1OptimizationAsmTest.test_benchmark_summary_ranks_hotspots'
```

Expected: the new tests fail before implementation because the helper APIs do not exist yet.

### Task 2: Implement Five-Run Baselines, Scoreboard, And ASM Capture

**Files:**
- Modify: `compiler/tests/bench_cases.py`
- Test: `compiler/tests/test_o1_optimizations.py`

- [ ] **Step 1: Add reusable helper functions**

Implement helpers for:

- resolving modern reference `.cpp` source from a `.sy` case path
- compiling and running either `ours`, `o2`, or `o3`
- repeating timed runs and computing arithmetic means
- computing per-case scores and aggregate summaries
- copying generated assembly into the latest benchmark artifact directory

- [ ] **Step 2: Extend the CLI to produce persisted artifacts**

Support arguments for:

- benchmark modes (`ours`, `o2`, `o3`)
- repeat count (default `5`)
- artifact output directory
- optional markdown scoreboard output
- optional `--emit-asm-artifacts`

Persist:

- raw rows CSV
- summary JSON
- scoreboard CSV
- scoreboard Markdown

- [ ] **Step 3: Re-run the targeted benchmark-helper tests and verify they pass**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 -m unittest tests.test_o1_optimizations.O1OptimizationAsmTest.test_benchmark_reference_cpp_resolution tests.test_o1_optimizations.O1OptimizationAsmTest.test_benchmark_score_can_exceed_hundred tests.test_o1_optimizations.O1OptimizationAsmTest.test_benchmark_summary_ranks_hotspots'
```

Expected: all listed tests pass.

### Task 3: Produce Fresh G2 Evidence And Update Phase Docs

**Files:**
- Modify: `reference/PHASE_G_PROGRESS.md`
- Modify: `reference/architecture/ARCHITECTURE.md`
- Create: `benchmarks/latest/*` via script output

- [ ] **Step 1: Build the compiler fresh**

Run:

```bash
rtk proxy bash -lc 'cd compiler && cmake --build build'
```

Expected: build succeeds.

- [ ] **Step 2: Run a curated fresh benchmark slice**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/bench_cases.py --repeat 5 --modes ours o2 o3 --emit-asm-artifacts --output-dir ../benchmarks/latest ../测试样例/performance/conv2d-1.sy ../测试样例/performance/fft0.sy ../测试样例/performance/crypto-1.sy ../测试样例/performance/crc1.sy'
```

Expected: benchmark artifacts are written and the command exits successfully.

- [ ] **Step 3: Run a broader targeted verification slice**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 -m unittest tests.test_o1_optimizations.O1OptimizationAsmTest.test_mul_add_is_emitted_as_madd tests.test_o1_optimizations.O1OptimizationAsmTest.test_mul_sub_is_emitted_as_msub tests.test_o1_optimizations.O1OptimizationAsmTest.test_mul_accumulate_fusion_preserves_runtime tests.test_o1_optimizations.O1OptimizationAsmTest.test_benchmark_reference_cpp_resolution tests.test_o1_optimizations.O1OptimizationAsmTest.test_benchmark_score_can_exceed_hundred tests.test_o1_optimizations.O1OptimizationAsmTest.test_benchmark_summary_ranks_hotspots'
```

Expected: all listed tests pass.

- [ ] **Step 4: Update Phase G docs with exact G2 status and next optimization handoff**

Record:

- G2 is the new evidence/baseline infrastructure milestone
- where baseline and scoreboard artifacts live
- what the fresh scoreboard says about the current hottest remaining gaps
- which next G-phase optimization should consume that evidence first
