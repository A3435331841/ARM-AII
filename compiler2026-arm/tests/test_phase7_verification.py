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
                    str(ROOT.parents[0] / "测试样例" / "functional" / "functional" / "00_main.sy"),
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
                    "--emit-asm-artifacts",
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
