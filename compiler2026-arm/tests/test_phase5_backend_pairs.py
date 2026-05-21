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


class Phase5BackendPairsTest(unittest.TestCase):
    def test_adjacent_stack_load_store_are_combined(self):
        asm = compile_to_asm(
            "int main(){int a=getint(); int b=getint(); putint(a); putint(b); return 0;}\n"
        )
        self.assertTrue("\tldp " in asm or "\tstp " in asm)


if __name__ == "__main__":
    unittest.main()
