#!/usr/bin/env python3
import unittest

from six_layer_test_support import COMPILER, run_compiler_on_source


class SixLayerLoopEffectsTest(unittest.TestCase):
    def test_six_layer_demo_emits_loop_effect_summary(self):
        self.assertTrue(COMPILER.exists(), f"compiler binary missing: {COMPILER}")
        proc, output_exists = run_compiler_on_source(
            "int a[4]; int main(){int i=0;"
            "while(i<4){a[i]=i;putint(i);i=i+1;}"
            "return 0;}\n"
        )
        self.assertEqual(proc.returncode, 0, proc.stderr)
        self.assertTrue(output_exists, "expected assembly output file")
        self.assertIn("writes=true", proc.stderr)
        self.assertIn("calls=true", proc.stderr)


if __name__ == "__main__":
    unittest.main()
