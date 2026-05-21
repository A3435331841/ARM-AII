#!/usr/bin/env python3
import re
import unittest

from six_layer_test_support import COMPILER, run_compiler_on_source


class Phase4HelperInlineTest(unittest.TestCase):
    def test_tiny_idx_helper_is_inlined(self):
        self.assertTrue(COMPILER.exists(), f"compiler binary missing: {COMPILER}")
        proc, output_exists = run_compiler_on_source(
            "int idx(int r,int c,int n){return r*n+c;}"
            "int main(){int a[4]; int i=0; int s=0; while(i<4){s=s+idx(i,i,4); i=i+1;} return s;}\n",
            extra_args=["--phase4-trace"],
        )
        self.assertEqual(proc.returncode, 0, proc.stderr)
        self.assertTrue(output_exists, "expected assembly output file")
        self.assertRegex(proc.stderr, r"\[phase4\] helper-inline hits=\d+", proc.stderr)
        match = re.search(r"\[phase4\] helper-inline hits=(\d+)", proc.stderr)
        self.assertIsNotNone(match, proc.stderr)
        self.assertGreater(int(match.group(1)), 0, proc.stderr)


if __name__ == "__main__":
    unittest.main()
