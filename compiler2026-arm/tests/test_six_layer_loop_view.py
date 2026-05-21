#!/usr/bin/env python3
import unittest

from six_layer_test_support import COMPILER, run_compiler_on_source


class SixLayerLoopViewTest(unittest.TestCase):
    def test_six_layer_demo_emits_real_loop_metadata(self):
        self.assertTrue(COMPILER.exists(), f"compiler binary missing: {COMPILER}")
        proc, output_exists = run_compiler_on_source(
            "int main(){int i=0,sum=0;while(i<4){sum=sum+i;i=i+1;}return sum;}\n"
        )
        self.assertEqual(proc.returncode, 0, proc.stderr)
        self.assertTrue(output_exists, "expected assembly output file")
        self.assertIn("LoopFunctionView(main) loops=1", proc.stderr)
        self.assertIn("counted=true", proc.stderr)
        self.assertIn("trip=4", proc.stderr)


if __name__ == "__main__":
    unittest.main()
