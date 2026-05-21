#!/usr/bin/env python3
import subprocess
import tempfile
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
COMPILER = ROOT / "build" / "compiler"


def run_compiler_on_source(source_text: str, extra_args=None):
    with tempfile.TemporaryDirectory() as td:
        tmp = Path(td)
        src = tmp / "demo.sy"
        out = tmp / "demo.s"
        src.write_text(source_text, encoding="utf-8")
        if extra_args is None:
            extra_args = []
        proc = subprocess.run(
            [
                str(COMPILER),
                "-S",
                "-o",
                str(out),
                str(src),
                "-O1",
                "--six-layer-demo",
                "--verbose",
                *extra_args,
            ],
            stdout=subprocess.PIPE,
            stderr=subprocess.PIPE,
            text=True,
        )
        return proc, out.exists()
