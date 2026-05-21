#!/usr/bin/env python3
import unittest

from six_layer_test_support import COMPILER, run_compiler_on_source


class SixLayerFlagTest(unittest.TestCase):
    def test_six_layer_demo_flag_emits_layer_trace(self):
        self.assertTrue(COMPILER.exists(), f"compiler binary missing: {COMPILER}")
        proc, output_exists = run_compiler_on_source("int main(){return 0;}\n")
        self.assertEqual(proc.returncode, 0, proc.stderr)
        self.assertTrue(output_exists, "expected assembly output file")
        self.assertIn("[six-layer-demo]", proc.stderr)


if __name__ == "__main__":
    unittest.main()
