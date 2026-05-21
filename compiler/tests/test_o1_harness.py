#!/usr/bin/env python3
import subprocess
import unittest
from pathlib import Path


ROOT = Path(__file__).resolve().parents[2]
RUN_CASES = ROOT / "compiler" / "tests" / "run_cases.py"
CASE = ROOT / "测试样例" / "functional" / "functional" / "00_main.sy"


class RunCasesO1HarnessTest(unittest.TestCase):
    def test_can_pass_o1_to_compiler(self):
        proc = subprocess.run(
            [
                "python3",
                str(RUN_CASES),
                str(CASE),
                "--compiler-arg",
                "-O1",
                "--max-failures",
                "1",
            ],
            stdout=subprocess.PIPE,
            stderr=subprocess.PIPE,
            text=True,
            timeout=30,
        )
        self.assertEqual(proc.returncode, 0, proc.stdout + proc.stderr)
        self.assertIn("summary: 1/1 passed", proc.stdout)


if __name__ == "__main__":
    unittest.main()
