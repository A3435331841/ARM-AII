#!/usr/bin/env python3
import re
import unittest

from six_layer_test_support import COMPILER, run_compiler_on_source


class Phase4ZeroFillMemZeroTest(unittest.TestCase):
    def test_zero_fill_loop_is_lowered_to_memzero(self):
        self.assertTrue(COMPILER.exists(), f"compiler binary missing: {COMPILER}")
        proc, output_exists = run_compiler_on_source(
            "int a[8]; int main(){int i=0; while(i<8){a[i]=0;i=i+1;} return 0;}\n",
            extra_args=["--phase4-trace"],
        )
        self.assertEqual(proc.returncode, 0, proc.stderr)
        self.assertTrue(output_exists, "expected assembly output file")
        self.assertRegex(proc.stderr, r"\[phase4\] zero-fill-memzero hits=\d+", proc.stderr)
        match = re.search(r"\[phase4\] zero-fill-memzero hits=(\d+)", proc.stderr)
        self.assertIsNotNone(match, proc.stderr)
        self.assertGreater(int(match.group(1)), 0, proc.stderr)
        asm = open(proc.args[3], "r", encoding="utf-8").read() if False else None


if __name__ == "__main__":
    unittest.main()
