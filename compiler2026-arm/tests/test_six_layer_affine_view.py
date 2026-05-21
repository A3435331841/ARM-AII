#!/usr/bin/env python3
import re
import unittest

from six_layer_test_support import COMPILER, run_compiler_on_source


class SixLayerAffineViewTest(unittest.TestCase):
    def test_six_layer_demo_emits_nonempty_affine_metadata_for_array_loop(self):
        self.assertTrue(COMPILER.exists(), f"compiler binary missing: {COMPILER}")
        proc, output_exists = run_compiler_on_source(
            "int a[4][4]; int main(){int i=0,j=0,sum=0;"
            "while(i<4){j=0;while(j<4){a[i][j]=i+j;sum=sum+a[i][j];j=j+1;}i=i+1;}"
            "return sum;}\n"
        )
        self.assertEqual(proc.returncode, 0, proc.stderr)
        self.assertTrue(output_exists, "expected assembly output file")
        match = re.search(r"AffineFunctionView\(main\) accesses=(\d+)", proc.stderr)
        self.assertIsNotNone(match, proc.stderr)
        self.assertGreater(int(match.group(1)), 0, proc.stderr)


if __name__ == "__main__":
    unittest.main()
