#!/usr/bin/env python3
import re
import unittest

from six_layer_test_support import COMPILER, run_compiler_on_source


class Phase4ReadonlyBasePromotionTest(unittest.TestCase):
    def test_readonly_array_param_base_is_promoted_in_counted_loop(self):
        self.assertTrue(COMPILER.exists(), f"compiler binary missing: {COMPILER}")
        proc, output_exists = run_compiler_on_source(
            "int sum(int a[]){int i=0; int s=0; while(i<4){s=s+a[i]+a[i]; i=i+1;} return s;}"
            "int main(){int b[4]; b[0]=1; b[1]=2; b[2]=3; b[3]=4; return sum(b);}\n",
            extra_args=["--phase4-trace"],
        )
        self.assertEqual(proc.returncode, 0, proc.stderr)
        self.assertTrue(output_exists, "expected assembly output file")
        self.assertRegex(proc.stderr, r"\[phase4\] readonly-base-promotion hits=\d+", proc.stderr)
        match = re.search(r"\[phase4\] readonly-base-promotion hits=(\d+)", proc.stderr)
        self.assertIsNotNone(match, proc.stderr)
        self.assertGreater(int(match.group(1)), 0, proc.stderr)


if __name__ == "__main__":
    unittest.main()
