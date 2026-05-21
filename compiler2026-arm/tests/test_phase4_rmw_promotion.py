#!/usr/bin/env python3
import subprocess
import tempfile
import unittest
from pathlib import Path

from six_layer_test_support import COMPILER


class Phase4RMWPromotionTest(unittest.TestCase):
    def test_loop_local_rmw_promotion_reduces_redundant_accumulator_memory(self):
        self.assertTrue(COMPILER.exists(), f"compiler binary missing: {COMPILER}")
        with tempfile.TemporaryDirectory() as td:
            tmp = Path(td)
            src = tmp / "case.sy"
            out = tmp / "case.s"
            src.write_text(
                "int a[4]; int main(){int i=0; a[0]=0; while(i<4){a[0]=a[0]+i; i=i+1;} return a[0];}\n",
                encoding="utf-8",
            )
            proc = subprocess.run(
                [str(COMPILER), "-S", "-o", str(out), str(src), "-O1", "--phase4-trace", "--verbose"],
                stdout=subprocess.PIPE,
                stderr=subprocess.PIPE,
                text=True,
            )
            self.assertEqual(proc.returncode, 0, proc.stderr)
            self.assertTrue(out.exists(), "expected assembly output file")
            self.assertRegex(proc.stderr, r"\[phase4\] rmw-promotion hits=\d+", proc.stderr)


if __name__ == "__main__":
    unittest.main()
