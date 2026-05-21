#!/usr/bin/env python3
import subprocess
import tempfile
import unittest
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
COMPILER = ROOT / "build" / "compiler"
RUNTIME = ROOT / "tests" / "sysy_runtime_stub.c"


def compile_link_run(source_text: str):
    with tempfile.TemporaryDirectory() as td:
        tmp = Path(td)
        src = tmp / "case.sy"
        asm = tmp / "case.s"
        exe = tmp / "case"
        src.write_text(source_text, encoding="utf-8")

        compiler = subprocess.run(
            [str(COMPILER), "-S", "-o", str(asm), str(src), "-O1"],
            stdout=subprocess.PIPE,
            stderr=subprocess.PIPE,
            text=True,
        )
        if compiler.returncode != 0:
            return compiler.returncode, compiler.stderr, None

        linker = subprocess.run(
            ["aarch64-linux-gnu-gcc", "-static", "-o", str(exe), str(asm), str(RUNTIME)],
            stdout=subprocess.PIPE,
            stderr=subprocess.PIPE,
            text=True,
        )
        if linker.returncode != 0:
            return linker.returncode, linker.stderr, None

        runner = subprocess.run(
            ["qemu-aarch64", str(exe)],
            stdout=subprocess.PIPE,
            stderr=subprocess.PIPE,
            text=True,
            timeout=20,
        )
        return runner.returncode, runner.stderr, runner.stdout


class PhaseELoopInterchangeRuntimeTest(unittest.TestCase):
    def test_perfect_nested_array_fill_still_runs_correctly_under_o1(self):
        source = (
            "int main(){int a[6]; int i=0,j=0;"
            "while(i<2){j=0;while(j<3){a[i*3+j]=i*10+j;j=j+1;}i=i+1;}"
            "return a[5];}\n"
        )
        code, stderr, stdout = compile_link_run(source)
        self.assertEqual(code, 12, f"stderr={stderr!r} stdout={stdout!r}")


if __name__ == "__main__":
    unittest.main()
