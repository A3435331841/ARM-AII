#!/usr/bin/env python3
import re
import unittest

from six_layer_test_support import COMPILER, run_compiler_on_source


class SixLayerLoopStructureTest(unittest.TestCase):
    def test_six_layer_demo_emits_nested_loop_depth_and_region_shape(self):
        self.assertTrue(COMPILER.exists(), f"compiler binary missing: {COMPILER}")
        proc, output_exists = run_compiler_on_source(
            "int main(){int i=0,j=0,sum=0;"
            "while(i<2){j=0;while(j<3){sum=sum+i+j;j=j+1;}i=i+1;}"
            "return sum;}\n"
        )
        self.assertEqual(proc.returncode, 0, proc.stderr)
        self.assertTrue(output_exists, "expected assembly output file")
        self.assertIn("LoopFunctionView(main) loops=2", proc.stderr)

        loop_lines = [
            line.strip()
            for line in proc.stderr.splitlines()
            if "loop header=" in line and "LoopFunctionView(main)" not in line
        ]
        self.assertGreaterEqual(len(loop_lines), 2, proc.stderr)

        depths = sorted(
            int(match.group(1))
            for line in loop_lines
            for match in [re.search(r"depth=(\d+)", line)]
            if match is not None
        )
        self.assertEqual(depths, [1, 2], proc.stderr)

        for line in loop_lines:
            self.assertRegex(line, r"blocks=\d+", proc.stderr)
            self.assertRegex(line, r"latches=\d+", proc.stderr)
            self.assertRegex(line, r"exits=\d+", proc.stderr)


if __name__ == "__main__":
    unittest.main()
