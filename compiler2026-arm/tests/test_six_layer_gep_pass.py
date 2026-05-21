#!/usr/bin/env python3
import re
import unittest

from six_layer_test_support import COMPILER, run_compiler_on_source


class SixLayerGEPPassTest(unittest.TestCase):
    def test_six_layer_demo_reduces_loop_gep_accesses_after_cf_passes(self):
        self.assertTrue(COMPILER.exists(), f"compiler binary missing: {COMPILER}")
        proc, output_exists = run_compiler_on_source(
            "int a[4]; int main(){int i=0,sum=0;"
            "while(i<4){sum=sum+a[i]+a[i];i=i+1;}"
            "return sum;}\n"
        )
        self.assertEqual(proc.returncode, 0, proc.stderr)
        self.assertTrue(output_exists, "expected assembly output file")

        pre = re.search(r"\[six-layer-demo\] AffineFunctionView\(main\) accesses=(\d+)", proc.stderr)
        post = re.search(
            r"\[six-layer-demo\] post-cf AffineFunctionView\(main\) accesses=(\d+)",
            proc.stderr,
        )
        self.assertIsNotNone(pre, proc.stderr)
        self.assertIsNotNone(post, proc.stderr)
        self.assertGreater(int(pre.group(1)), int(post.group(1)), proc.stderr)


if __name__ == "__main__":
    unittest.main()
