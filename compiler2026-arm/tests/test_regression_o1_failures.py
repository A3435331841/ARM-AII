#!/usr/bin/env python3
import subprocess
import tempfile
import unittest
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
COMPILER = ROOT / "build" / "compiler"
RUNTIME = ROOT / "tests" / "sysy_runtime_stub.c"


def compile_link_run(case: Path):
    with tempfile.TemporaryDirectory() as td:
        tmp = Path(td)
        asm = tmp / f"{case.stem}.s"
        exe = tmp / case.stem
        compiler = subprocess.run(
            [str(COMPILER), "-S", "-o", str(asm), str(case), "-O1"],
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

        stdin_path = case.with_suffix(".in")
        stdin = stdin_path.open("rb") if stdin_path.exists() else None
        try:
            runner = subprocess.run(
                ["qemu-aarch64", str(exe)],
                stdin=stdin,
                stdout=subprocess.PIPE,
                stderr=subprocess.PIPE,
                text=True,
                timeout=20,
            )
        finally:
            if stdin is not None:
                stdin.close()
        return runner.returncode, runner.stderr, runner.stdout


class O1RegressionTest(unittest.TestCase):
    def test_const_add_still_returns_expected_value(self):
        case = ROOT.parent / "测试样例" / "functional" / "functional" / "12_addc.sy"
        code, stderr, stdout = compile_link_run(case)
        self.assertEqual(code, 15, f"stderr={stderr!r} stdout={stdout!r}")

    def test_branch_heavy_case_compiles_and_runs_under_o1(self):
        case = ROOT.parent / "测试样例" / "functional" / "h_functional" / "03_branch.sy"
        code, stderr, stdout = compile_link_run(case)
        self.assertEqual(code, 10, f"stderr={stderr!r} stdout={stdout!r}")


if __name__ == "__main__":
    unittest.main()
