#!/usr/bin/env python3
import subprocess
import tempfile
import unittest
from pathlib import Path

from six_layer_test_support import COMPILER


def compile_to_asm(source_text: str) -> str:
    with tempfile.TemporaryDirectory() as td:
        tmp = Path(td)
        src = tmp / "case.sy"
        out = tmp / "case.s"
        src.write_text(source_text, encoding="utf-8")
        proc = subprocess.run(
            [str(COMPILER), "-S", "-o", str(out), str(src), "-O1"],
            stdout=subprocess.PIPE,
            stderr=subprocess.PIPE,
            text=True,
        )
        if proc.returncode != 0:
            raise AssertionError(proc.stderr)
        return out.read_text(encoding="utf-8")


class Phase8FillIdiomTest(unittest.TestCase):
    def test_constant_bound_zero_fill_loop_uses_memset(self):
        asm = compile_to_asm(
            "int arr[16]; int main(){int i=0; while(i<16){arr[i]=0; i=i+1;} return arr[0];}\n"
        )
        self.assertIn("\tbl memset\n", asm)

    def test_constant_bound_row_zero_fill_loop_uses_memset(self):
        asm = compile_to_asm(
            "int arr[4][16]; int main(){int row=getint(); int i=0; while(i<16){arr[row][i]=0; i=i+1;} return arr[row][0];}\n"
        )
        self.assertIn("\tbl memset\n", asm)


if __name__ == "__main__":
    unittest.main()
