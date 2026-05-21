# Phase I Performance Audit Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Re-rank Phase I optimization priorities from full-suite evidence instead of single-hotspot intuition.

**Architecture:** Use one full `ours -O1` quick benchmark against cached `benchmarks/latest` baselines, then merge those results with existing family-level analysis notes and the old `arm_136` coverage/status material. The output is an audit: hotspot families, likely shared root causes, and a recommended next optimization cluster.

**Tech Stack:** Python benchmark harness in `compiler/tests/bench_cases.py`, markdown progress docs under `reference/` and `docs/superpowers/`, read-only reference material in `reference/analysis/` and `arm_136/arm/docs/`.

---

### Task 1: Collect Evidence

**Files:**
- Read: `reference/PHASE_I_PROGRESS.md`
- Read: `reference/analysis/*/analysis.md`
- Read: `arm_136/arm/docs/status/performance_coverage.md`

- [ ] **Step 1: Run full-suite ours-only quick benchmark**

Run one full quick sweep or an equivalent grouped full-suite sweep:

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/bench_cases.py --repeat 1 --modes ours --compiler-arg -O1 --baseline-dir ../benchmarks/latest --output-dir ../benchmarks/i_full_quick ../测试样例/performance/*.sy'
```

- [ ] **Step 2: Extract hotspot families**

Use the resulting scoreboard/case summary outputs to identify the worst families by both score and absolute runtime. If grouped temporary outputs are used, keep only the summarized audit conclusion and clean the transient directories afterward.

- [ ] **Step 3: Cross-check structural notes**

Map each hotspot family to:

- `reference/analysis/<family>/analysis.md`
- `arm_136/arm/docs/status/performance_coverage.md`

### Task 2: Produce Priority Ranking

**Files:**
- Modify: `reference/PHASE_I_PROGRESS.md`
- Optionally add: `docs/superpowers/specs/2026-05-15-phase-i-performance-audit-design.md`

- [ ] **Step 1: Group by optimization cluster**

Turn benchmark families into a smaller number of structural optimization clusters.

- [ ] **Step 2: Rank clusters**

Rank by:

- family count affected
- absolute runtime drag
- expected independence/coherence of the optimization unit
- interaction risk with existing O1 passes

- [ ] **Step 3: Pick next implementation target**

Choose one next cluster and record why it beats the alternatives.

### Task 3: Record The Audit

**Files:**
- Modify: `reference/PHASE_I_PROGRESS.md`

- [ ] **Step 1: Write audit findings**

Add a section summarizing:

- full-suite quick status
- top trailing families
- structural diagnosis
- which I4 direction should replace the rejected branch-local table-load experiment

- [ ] **Step 2: Set the next Phase I slice**

Update the “next step” section so the next coding turn starts from the chosen cluster rather than from generic “continue I4”.
