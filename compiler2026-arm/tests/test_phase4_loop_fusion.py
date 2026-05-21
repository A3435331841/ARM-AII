#!/usr/bin/env python3
import re
import unittest

from six_layer_test_support import COMPILER, run_compiler_on_source


class Phase4LoopFusionTest(unittest.TestCase):
    def test_adjacent_same_bound_disjoint_loops_are_fused(self):
        self.assertTrue(COMPILER.exists(), f"compiler binary missing: {COMPILER}")
        proc, output_exists = run_compiler_on_source(
            "int a[8]; int b[8]; int main(){int i=0;"
            "while(i<8){a[i]=3;i=i+1;}"
            "i=0;"
            "while(i<8){b[i]=5;i=i+1;}"
            "return 0;}\n",
            extra_args=["--phase4-trace"],
        )
        self.assertEqual(proc.returncode, 0, proc.stderr)
        self.assertTrue(output_exists, "expected assembly output file")
        self.assertRegex(proc.stderr, r"\[phase4\] loop-fusion hits=\d+", proc.stderr)
        match = re.search(r"\[phase4\] loop-fusion hits=(\d+)", proc.stderr)
        self.assertIsNotNone(match, proc.stderr)
        self.assertGreater(int(match.group(1)), 0, proc.stderr)
        self.assertIn("post-cf AffineFunctionView(main) accesses=2", proc.stderr)
        self.assertIn("access addr=20 loop=1", proc.stderr)


if __name__ == "__main__":
    unittest.main()
