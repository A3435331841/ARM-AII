#!/usr/bin/env python3
import unittest

from six_layer_test_support import COMPILER, run_compiler_on_source


class Phase4ConstTableTest(unittest.TestCase):
    def test_local_const_table_staticization_keeps_compile_success(self):
        self.assertTrue(COMPILER.exists(), f"compiler binary missing: {COMPILER}")
        proc, output_exists = run_compiler_on_source(
            "int build_and_sum(){int table[8];int i=0;while(i<8){"
            "if(i<4){table[i]=11;}else{table[i]=13;}i=i+1;}"
            "return table[0]+table[3]+table[4]+table[7];}"
            "int main(){return build_and_sum();}\n",
            extra_args=["--phase4-trace"],
        )
        self.assertEqual(proc.returncode, 0, proc.stderr)
        self.assertTrue(output_exists, "expected assembly output file")
        self.assertRegex(proc.stderr, r"\[phase4\] synth-const hits=\d+", proc.stderr)


if __name__ == "__main__":
    unittest.main()
