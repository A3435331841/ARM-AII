#!/usr/bin/env python3
import re
import unittest

from six_layer_test_support import COMPILER, run_compiler_on_source


class Phase4FillIdiomTest(unittest.TestCase):
    def test_fixed_trip_fill_reduces_loop_stores_shape(self):
        self.assertTrue(COMPILER.exists(), f"compiler binary missing: {COMPILER}")
        proc, output_exists = run_compiler_on_source(
            "int a[4]; int main(){int i=0; while(i<4){a[i]=0;i=i+1;} return a[0];}\n",
            extra_args=["--phase4-trace"],
        )
        self.assertEqual(proc.returncode, 0, proc.stderr)
        self.assertTrue(output_exists, "expected assembly output file")
        self.assertIn("trip=4", proc.stderr)
        self.assertIn("writes=true", proc.stderr)
        self.assertRegex(proc.stderr, r"\[phase4\] fixed-trip-fill hits=\d+", proc.stderr)
        match = re.search(r"\[phase4\] fixed-trip-fill hits=(\d+)", proc.stderr)
        self.assertIsNotNone(match, proc.stderr)
        self.assertGreater(int(match.group(1)), 0, proc.stderr)


if __name__ == "__main__":
    unittest.main()
