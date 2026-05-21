# Phase F5 Audit And Hotspot Alignment Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Close Phase F with a real audit that captures fresh correctness evidence, representative hotspot behavior, and the right next major phase.

**Architecture:** Do not add another HIR loop-entry family inside F5. Refresh the verified state sequentially, summarize the two correctness fixes that landed after F4, compare curated hotspot O0/O1 behavior, then update the phase handoff so Phase F closes cleanly and Phase G starts from evidence.

**Tech Stack:** C++17 compiler implementation, Python 3 unittest and benchmark harnesses, markdown progress docs in `reference/` and `docs/superpowers/`.

---

## File Structure

- Create: `docs/superpowers/specs/2026-05-14-phase-f5-audit-and-hotspot-alignment-design.md`
- Create: `docs/superpowers/plans/2026-05-14-phase-f5-audit-and-hotspot-alignment.md`
- Modify: `reference/PHASE_F_PROGRESS.md`
- Modify: `reference/architecture/ARCHITECTURE.md`
- Create: `reference/PHASE_G_PROGRESS.md`

### Task 1: Refresh The Phase F Correctness State

**Files:**
- Modify: `reference/PHASE_F_PROGRESS.md`
- Test: `compiler/tests/test_o1_optimizations.py`
- Test: `compiler/tests/run_cases.py`

- [ ] **Step 1: Re-run the two fresh targeted regressions**
- [x] **Step 1: Re-run the two fresh targeted regressions**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 -m unittest tests.test_o1_optimizations.O1OptimizationAsmTest.test_continue_discards_dead_tail_before_loop_recheck tests.test_o1_optimizations.O1OptimizationAsmTest.test_selection_sort_conditional_loop_carried_index_preserves_runtime'
```

Expected: both tests pass.

- [ ] **Step 2: Re-run full O1 functional verification sequentially**
- [x] **Step 2: Re-run full O1 functional verification sequentially**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/h_functional/*.sy --compiler-arg -O1 --max-failures 25'
rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/functional/*.sy --compiler-arg -O1 --max-failures 25'
```

Expected: `summary: 40/40 passed` and `summary: 100/100 passed`.

### Task 2: Refresh Curated Hotspot Evidence

**Files:**
- Modify: `reference/PHASE_F_PROGRESS.md`
- Modify: `reference/PHASE_G_PROGRESS.md`
- Test: `compiler/tests/bench_cases.py`

- [ ] **Step 1: Build once before the hotspot sweep**
- [x] **Step 1: Build once before the hotspot sweep**

Run:

```bash
rtk proxy bash -lc 'cd compiler && cmake --build build'
```

Expected: build succeeds.

- [ ] **Step 2: Capture fresh curated O0 and O1 hotspot CSVs**
- [x] **Step 2: Capture fresh curated O0 and O1 hotspot CSVs**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/bench_cases.py ../测试样例/performance/01_mm1.sy ../测试样例/performance/conv2d-1.sy ../测试样例/performance/fft0.sy ../测试样例/performance/huffman-01.sy ../测试样例/performance/matmul1.sy ../测试样例/performance/03_sort1.sy ../测试样例/performance/crypto-1.sy ../测试样例/performance/crc1.sy > /tmp/perf_hot_o0_fresh.csv'
rtk proxy bash -lc 'cd compiler && python3 tests/bench_cases.py --allow-failures --compiler-arg -O1 ../测试样例/performance/01_mm1.sy ../测试样例/performance/conv2d-1.sy ../测试样例/performance/fft0.sy ../测试样例/performance/huffman-01.sy ../测试样例/performance/matmul1.sy ../测试样例/performance/03_sort1.sy ../测试样例/performance/crypto-1.sy ../测试样例/performance/crc1.sy > /tmp/perf_hot_o1_fresh.csv'
```

Expected: CSVs are written even when some hotspot cases hit the 60 second budget.

### Task 3: Close Phase F And Seed Phase G

**Files:**
- Modify: `reference/PHASE_F_PROGRESS.md`
- Modify: `reference/architecture/ARCHITECTURE.md`
- Create: `reference/PHASE_G_PROGRESS.md`

- [ ] **Step 1: Update Phase F progress with the exact fresh audit result**
- [x] **Step 1: Update Phase F progress with the exact fresh audit result**

Record:

- the two correctness fixes that landed after F4
- fresh `40/40` and `100/100` O1 results
- the curated hotspot O0/O1 comparison
- the explicit conclusion that Phase F is complete through `F5`

- [ ] **Step 2: Start the next major phase from the audit conclusion**
- [x] **Step 2: Start the next major phase from the audit conclusion**

Create the next phase handoff around hotspot-guided low-level arithmetic/codegen strengthening instead of another HIR loop-entry family.

---

## Progress Log

- 2026-05-14: F5 is scoped as a closing audit and hotspot-alignment slice, not as another compare-family feature.
- 2026-05-14: Fresh targeted regression verification passed:

```bash
rtk proxy bash -lc 'cd compiler && python3 -m unittest tests.test_o1_optimizations.O1OptimizationAsmTest.test_continue_discards_dead_tail_before_loop_recheck tests.test_o1_optimizations.O1OptimizationAsmTest.test_selection_sort_conditional_loop_carried_index_preserves_runtime'
```

Observed result:

- `Ran 2 tests in 0.454s ... OK`

- 2026-05-14: Fresh full O1 functional verification passed sequentially:

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/h_functional/*.sy --compiler-arg -O1 --max-failures 25'
rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/functional/*.sy --compiler-arg -O1 --max-failures 25'
```

Observed result:

- `summary: 40/40 passed`
- `summary: 100/100 passed`

- 2026-05-14: Fresh curated hotspot benchmark evidence was refreshed into `/tmp/perf_hot_o0_fresh.csv` and `/tmp/perf_hot_o1_fresh.csv`.
- 2026-05-14: The audit conclusion is that Phase F should now be treated as complete through `F5`, and the next major phase should pivot to hotspot-guided low-level arithmetic/codegen strengthening.
