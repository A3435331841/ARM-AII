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


class PhaseEMemCopyTest(unittest.TestCase):
    def test_runtime_bound_copy_uses_memcpy(self):
        asm = compile_to_asm(
            "int src[64]; int dst[64];"
            "int main(){int n=getint(); int i=0; while(i<n){dst[i]=src[i]; i=i+1;} return dst[0];}\n"
        )
        self.assertIn("\tbl memcpy\n", asm)


if __name__ == "__main__":
    unittest.main()
