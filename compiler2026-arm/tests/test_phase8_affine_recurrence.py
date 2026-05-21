#!/usr/bin/env python3
import re
import unittest

from six_layer_test_support import COMPILER, run_compiler_on_source


class Phase8AffineRecurrenceTest(unittest.TestCase):
    def test_runtime_stride_affine_gep_is_factored_more_aggressively(self):
        self.assertTrue(COMPILER.exists(), f"compiler binary missing: {COMPILER}")
        proc, output_exists = run_compiler_on_source(
            "int sum(int a[], int n){int i=0; int j=0; int s=0;"
            "while(i<n){j=0; while(j<n){s=s+a[i*n+j]; j=j+1;} i=i+1;}"
            "return s;}"
            "int main(){int b[16]; int i=0; while(i<16){b[i]=i; i=i+1;} return sum(b,4);}\n",
            extra_args=["--phase4-trace"],
        )
        self.assertEqual(proc.returncode, 0, proc.stderr)
        self.assertTrue(output_exists, "expected assembly output file")
        self.assertRegex(proc.stderr, r"\[phase4\] address-recurrence hits=\d+", proc.stderr)
        hit = re.search(r"\[phase4\] address-recurrence hits=(\d+)", proc.stderr)
        self.assertIsNotNone(hit, proc.stderr)
        self.assertGreater(int(hit.group(1)), 0, proc.stderr)


if __name__ == "__main__":
    unittest.main()
