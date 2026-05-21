#!/usr/bin/env python3
"""Convert .sy files to .cpp and compile to ARMv8 assembly at O0/O2/O3."""

import subprocess
import os
import re
import sys
from pathlib import Path

CROSS_COMPILER = "aarch64-linux-gnu-g++"
INCLUDE_DIR = Path(__file__).resolve().parent
BASE_DIR = INCLUDE_DIR.parent
CASES_DIR = BASE_DIR / "测试样例"

TEST_GROUPS = [
    ("functional", CASES_DIR / "functional" / "functional"),
    ("h_functional", CASES_DIR / "functional" / "h_functional"),
    ("performance", CASES_DIR / "performance"),
]

OPT_LEVELS = [("O0", "-O0"), ("O2", "-O2"), ("O3", "-O3")]

# .sy files that need identifier renaming to avoid C++ keyword conflicts
# (replace, then re-replace in function calls)
KEYWORD_FIXES = {
    "11_BST": [("delete", "_delete")],
    "32_many_params3": [(" or,", " _or,"), (" or)", " _or)")],
}

def fix_keywords(name, content):
    if name in KEYWORD_FIXES:
        for old, new in KEYWORD_FIXES[name]:
            content = content.replace(old, new)
    return content

def generate_and_compile():
    total = 0
    errors = []
    changed = []

    for group_name, src_dir in TEST_GROUPS:
        out_dir = INCLUDE_DIR / group_name
        out_dir.mkdir(parents=True, exist_ok=True)

        sy_files = sorted(src_dir.glob("*.sy"))
        if not sy_files:
            print(f"WARNING: No .sy files in {src_dir}")
            continue

        for sy_file in sy_files:
            name = sy_file.stem
            total += 1

            # Step 1: Create .cpp file
            cpp_file = out_dir / f"{name}.cpp"
            sy_content = sy_file.read_text(encoding="utf-8")
            fixed_content = fix_keywords(name, sy_content)
            cpp_content = f'#include "../sysy_runtime.h"\n{fixed_content}'
            cpp_file.write_text(cpp_content, encoding="utf-8")

            # Step 2: Compile at each optimization level
            for opt_name, opt_flag in OPT_LEVELS:
                asm_file = out_dir / f"{name}_{opt_name}.s"
                if asm_file.exists():
                    continue

                cmd = [
                    CROSS_COMPILER,
                    "-S",
                    opt_flag,
                    "-std=c++17",
                    "-fno-asynchronous-unwind-tables",
                    "-o", str(asm_file),
                    str(cpp_file),
                ]
                result = subprocess.run(cmd, capture_output=True, text=True)
                if result.returncode != 0:
                    stderr_summary = result.stderr.strip()
                    errors.append(f"{group_name}/{name} ({opt_name}): {stderr_summary[:300]}")
                    if asm_file.exists():
                        asm_file.unlink()
            if len(changed) < 10 and fixed_content != sy_content:
                changed.append(f"{group_name}/{name}")

        print(f"  [{group_name}] {len(sy_files)} files processed")

    print(f"\nTotal: {total} source files")
    if changed:
        print(f"Keyword fixes applied to: {', '.join(changed)}")
    if errors:
        print(f"\nERRORS ({len(errors)}):")
        for e in errors:
            print(f"  {e}")
    else:
        print("All compiled successfully.")


if __name__ == "__main__":
    generate_and_compile()
