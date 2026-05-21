#!/usr/bin/env python3
import argparse
import os
import subprocess
import sys
import tempfile
from pathlib import Path


ROOT = Path(__file__).resolve().parents[2]
COMPILER = ROOT / "compiler" / "build" / "compiler"
RUNTIME = Path(__file__).resolve().parent / "sysy_runtime_stub.c"


def normalize_compiler_args(argv):
    normalized = []
    i = 0
    while i < len(argv):
        if argv[i] == "--compiler-arg" and i + 1 < len(argv):
            normalized.append(f"--compiler-arg={argv[i + 1]}")
            i += 2
        else:
            normalized.append(argv[i])
            i += 1
    return normalized


def run(cmd, *, stdin_path=None, timeout=20):
    stdin = None
    if stdin_path and stdin_path.exists():
        stdin = stdin_path.open("rb")
    try:
        return subprocess.run(
            cmd,
            stdin=stdin,
            stdout=subprocess.PIPE,
            stderr=subprocess.PIPE,
            timeout=timeout,
        )
    finally:
        if stdin:
            stdin.close()


def expected_output(case: Path) -> bytes:
    out = case.with_suffix(".out")
    return out.read_bytes() if out.exists() else b""


def actual_observable(proc: subprocess.CompletedProcess) -> bytes:
    if proc.stdout:
        sep = b"" if proc.stdout.endswith(b"\n") else b"\n"
        return proc.stdout + sep + f"{proc.returncode}\n".encode()
    return f"{proc.returncode}\n".encode()


def compile_runtime(tmp: Path) -> Path:
    obj = tmp / "sysy_runtime_stub.o"
    proc = run(["aarch64-linux-gnu-gcc", "-c", "-O2", "-o", str(obj), str(RUNTIME)])
    if proc.returncode != 0:
        sys.stderr.write(proc.stderr.decode(errors="replace"))
        raise RuntimeError("failed to compile runtime stub")
    return obj


def check_case(case: Path, tmp: Path, runtime_obj: Path, compiler_args):
    asm = tmp / f"{case.stem}.s"
    exe = tmp / case.stem
    proc = run([str(COMPILER), "-S", "-o", str(asm), str(case), *compiler_args])
    if proc.returncode != 0:
        return False, "compile", proc.stderr.decode(errors="replace").strip()

    proc = run(["aarch64-linux-gnu-gcc", "-static", "-o", str(exe), str(asm), str(runtime_obj)])
    if proc.returncode != 0:
        return False, "link", proc.stderr.decode(errors="replace").strip()

    proc = run(["qemu-aarch64", str(exe)], stdin_path=case.with_suffix(".in"))
    got = actual_observable(proc)
    want = expected_output(case)
    if got != want:
        msg = f"expected {want!r}, got {got!r}, stderr {proc.stderr[:200]!r}"
        return False, "run", msg
    return True, "ok", ""


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("cases", nargs="+", type=Path)
    parser.add_argument("--compiler-arg", action="append", default=[])
    parser.add_argument("--max-failures", type=int, default=10)
    args = parser.parse_args(normalize_compiler_args(sys.argv[1:]))

    failures = []
    with tempfile.TemporaryDirectory() as td:
        tmp = Path(td)
        runtime_obj = compile_runtime(tmp)
        for case in args.cases:
            ok, stage, msg = check_case(case.resolve(), tmp, runtime_obj, args.compiler_arg)
            if ok:
                print(f"PASS {case}")
            else:
                print(f"FAIL {case} [{stage}] {msg}")
                failures.append(case)
                if len(failures) >= args.max_failures:
                    break

    print(f"summary: {len(args.cases) - len(failures)}/{len(args.cases)} passed")
    return 1 if failures else 0


if __name__ == "__main__":
    raise SystemExit(main())
