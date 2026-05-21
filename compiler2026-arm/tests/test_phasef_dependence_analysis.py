#!/usr/bin/env python3
import re
import unittest

from six_layer_test_support import COMPILER, run_compiler_on_source


class PhaseFDependenceAnalysisTest(unittest.TestCase):
    def test_six_layer_demo_emits_basic_dependence_summary(self):
        self.assertTrue(COMPILER.exists(), f"compiler binary missing: {COMPILER}")
        proc, output_exists = run_compiler_on_source(
            "int a[8], b[8], c[8]; int main(){int i=0;"
            "while(i<8){a[i]=b[i]+c[i]; i=i+1;}"
            "return a[0];}\n"
        )
        self.assertEqual(proc.returncode, 0, proc.stderr)
        self.assertTrue(output_exists, "expected assembly output file")
        match = re.search(r"DependenceAnalysis\(main\) edges=(\d+)", proc.stderr)
        self.assertIsNotNone(match, proc.stderr)
        self.assertGreater(int(match.group(1)), 0, proc.stderr)
        self.assertIn("independent=true", proc.stderr)


if __name__ == "__main__":
    unittest.main()
