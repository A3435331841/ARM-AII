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


class Phase6AdvancedTest(unittest.TestCase):
    def test_bit_idiom_emits_native_bitwise_ops(self):
        asm = compile_to_asm(
            "int mynot(int x){return -1-x;} int main(){int x=getint(); putint(mynot(x)); return 0;}\n"
        )
        self.assertTrue("\tmvn " in asm or "\teor " in asm or "\tand " in asm)

    def test_magic_divrem_lowering_avoids_sdiv_for_hot_const(self):
        asm = compile_to_asm(
            "int main(){int x=getint(); putint(x/97); putch(10); putint(x%97); return 0;}\n"
        )
        self.assertNotIn("\tsdiv ", asm)

    def test_tail_call_marker_preserves_compile(self):
        asm = compile_to_asm(
            "int f(int x){if(x==0)return 0; return f(x-1);} int main(){return f(4);}\n"
        )
        self.assertIn("\tbl f\n", asm)


if __name__ == "__main__":
    unittest.main()
