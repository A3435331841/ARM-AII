# Phase 7 Verification Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Land the minimum long-term verification chain for `compiler2026-arm` by producing structured benchmark outputs, asm snapshots, and a reusable scoreboard summary.

**Architecture:** Extend the current `bench_cases.py` script rather than replacing it. Keep the output contract simple and filesystem-based: one benchmark run produces `summary.json`, `scoreboard.csv`, `scoreboard.md`, and `asm/{ours,o2,o3}` snapshots.

**Tech Stack:** Python 3, existing benchmark harness, JSON/CSV/Markdown output, filesystem snapshots

---

### Task 1: Add Phase 7 Regression Tests First

**Files:**
- Create: `tests/test_phase7_verification.py`

- [ ] **Step 1: Write the failing verification artifact test**

```python
#!/usr/bin/env python3
import json
import subprocess
import tempfile
import unittest
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
BENCH = ROOT / "tests" / "bench_cases.py"


class Phase7VerificationTest(unittest.TestCase):
    def test_benchmark_run_emits_structured_artifacts(self):
        with tempfile.TemporaryDirectory() as td:
            out_dir = Path(td) / "bench_out"
            proc = subprocess.run(
                [
                    "python3",
                    str(BENCH),
                    str(ROOT.parents[0] / "测试样例" / "performance" / "conv2d-1.sy"),
                    "--compiler-arg",
                    "-O1",
                    "--repeat",
                    "1",
                    "--modes",
                    "ours",
                    "o2",
                    "o3",
                    "--output-dir",
                    str(out_dir),
                ],
                stdout=subprocess.PIPE,
                stderr=subprocess.PIPE,
                text=True,
            )
            self.assertEqual(proc.returncode, 0, proc.stderr)
            self.assertTrue((out_dir / "summary.json").exists())
            self.assertTrue((out_dir / "scoreboard.csv").exists())
            self.assertTrue((out_dir / "scoreboard.md").exists())
            self.assertTrue((out_dir / "asm" / "ours").exists())
            payload = json.loads((out_dir / "summary.json").read_text(encoding="utf-8"))
            self.assertIn("scoreboard_rows", payload)


if __name__ == "__main__":
    unittest.main()
```

- [ ] **Step 2: Run the red baseline**

Run:
```bash
cd compiler2026-arm && python3 -m unittest discover -s tests -p "test_phase7_verification.py"
```

Expected: FAIL because one or more structured artifacts are missing.

### Task 2: Extend `bench_cases.py` Output Contract

**Files:**
- Modify: `tests/bench_cases.py`

- [ ] **Step 1: Add `--output-dir` contract**

The script should accept:

```bash
--output-dir <path>
```

and create the directory if missing.

- [ ] **Step 2: Emit `summary.json`**

Include at minimum:

```json
{
  "scoreboard_rows": [...],
  "summary": {...}
}
```

- [ ] **Step 3: Emit `scoreboard.csv`**

Write one flat row per case with:

- case
- ours_mean_ms
- o2_mean_ms
- o3_mean_ms
- score_vs_o2
- score_vs_o3

- [ ] **Step 4: Emit `scoreboard.md`**

Write a concise markdown summary with:

- average score vs o2
- average score vs o3
- hotspot list

- [ ] **Step 5: Emit asm snapshot directories**

Keep:

- `asm/ours/*.s`
- `asm/o2/*.s`
- `asm/o3/*.s`

### Task 3: Verify Phase 7 Artifacts

**Files:**
- Verify only

- [ ] **Step 1: Re-run the new Phase 7 test**

Run:
```bash
cd compiler2026-arm && python3 -m unittest discover -s tests -p "test_phase7_verification.py"
```

- [ ] **Step 2: Re-run the full regression set**

Run:
```bash
cd compiler2026-arm && ./build/compiler_internal_tests && python3 -m unittest discover -s tests -p "test_six_layer*.py" && python3 -m unittest discover -s tests -p "test_phase4_*.py" && python3 -m unittest discover -s tests -p "test_phase5_backend_*.py" && python3 -m unittest discover -s tests -p "test_phase6_advanced.py"
```
