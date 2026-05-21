#!/usr/bin/env python3
from __future__ import annotations

import re
import sys
from pathlib import Path


def normalize_line(line: str) -> str | None:
    stripped = line.rstrip()
    if not stripped:
        return None
    if stripped.startswith("//"):
        return None
    if stripped.startswith(".file") or stripped.startswith(".loc"):
        return None
    stripped = re.sub(r"[ \t]+", " ", stripped).strip()
    return stripped or None


def main() -> int:
    if len(sys.argv) != 3:
        print("usage: normalize_asm.py <input.s> <output.norm.s>", file=sys.stderr)
        return 1

    src = Path(sys.argv[1])
    dst = Path(sys.argv[2])
    lines = src.read_text(encoding="utf-8", errors="ignore").splitlines()
    out = []
    for line in lines:
        norm = normalize_line(line)
        if norm is not None:
            out.append(norm)
    dst.write_text("\n".join(out) + ("\n" if out else ""), encoding="utf-8")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
