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
            [str(COMPILER), "-S", "-o", str(out), str(src), "-O1", "--six-layer-demo", "--verbose"],
            stdout=subprocess.PIPE,
            stderr=subprocess.PIPE,
            text=True,
        )
        if proc.returncode != 0:
            raise AssertionError(proc.stderr)
        return out.read_text(encoding="utf-8")


class PhaseFIfConversionTest(unittest.TestCase):
    def test_simple_if_else_assignment_lowers_to_csel(self):
        asm = compile_to_asm(
            "int main(){int a=1; int b=2; int x=0; if(a>b) x=a; else x=b; return x;}\n"
        )
        self.assertIn("\tcsel ", asm)


if __name__ == "__main__":
    unittest.main()
