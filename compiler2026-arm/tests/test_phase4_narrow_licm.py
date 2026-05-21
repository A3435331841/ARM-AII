#!/usr/bin/env python3
import unittest

from six_layer_test_support import COMPILER, run_compiler_on_source


class Phase4NarrowLICMTest(unittest.TestCase):
    def test_scalar_invariant_expression_is_hoisted_to_preheader(self):
        self.assertTrue(COMPILER.exists(), f"compiler binary missing: {COMPILER}")
        proc, output_exists = run_compiler_on_source(
            "int main(){int i=0; int a=3; int b=5; int s=0;"
            "while(i<4){s=s+a*b; i=i+1;}"
            "return s;}\n",
            extra_args=["--phase4-trace"],
        )
        self.assertEqual(proc.returncode, 0, proc.stderr)
        self.assertTrue(output_exists, "expected assembly output file")
        self.assertRegex(proc.stderr, r"\[phase4\] narrow-licm hits=\d+", proc.stderr)
        self.assertIn("trip=4", proc.stderr)


if __name__ == "__main__":
    unittest.main()
