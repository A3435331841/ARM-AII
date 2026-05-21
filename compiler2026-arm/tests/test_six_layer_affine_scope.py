#!/usr/bin/env python3
import re
import unittest

from six_layer_test_support import COMPILER, run_compiler_on_source


class SixLayerAffineScopeTest(unittest.TestCase):
    def test_six_layer_demo_collects_only_loop_region_affine_accesses(self):
        self.assertTrue(COMPILER.exists(), f"compiler binary missing: {COMPILER}")
        proc, output_exists = run_compiler_on_source(
            "int a[4]; int main(){int i=0,sum=0;"
            "sum=sum+a[0];"
            "while(i<4){sum=sum+a[i];i=i+1;}"
            "return sum;}\n"
        )
        self.assertEqual(proc.returncode, 0, proc.stderr)
        self.assertTrue(output_exists, "expected assembly output file")
        match = re.search(r"AffineFunctionView\(main\) accesses=(\d+)", proc.stderr)
        self.assertIsNotNone(match, proc.stderr)
        self.assertEqual(int(match.group(1)), 1, proc.stderr)
        self.assertRegex(proc.stderr, r"access .*loop=\d+ .*block=\d+", proc.stderr)


if __name__ == "__main__":
    unittest.main()
