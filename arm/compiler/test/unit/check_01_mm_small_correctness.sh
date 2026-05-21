#!/usr/bin/env bash
set -euo pipefail

ROOT=/mnt/c/Users/34353/Desktop/complier/arm
BIN="$ROOT/compiler/build/compiler"
SRC="$ROOT/performance_optimization/records/01_mm1/source.sy"
ASM=$(mktemp --suffix=.s)
EXE=$(mktemp)
OUT=$(mktemp)
ERR=$(mktemp)
trap 'rm -f "$ASM" "$EXE" "$OUT" "$ERR"' EXIT

"$BIN" -S -O1 "$SRC" -o "$ASM" >/dev/null

aarch64-linux-gnu-gcc -static "$ASM" "$ROOT/compiler/runtime/libsysy.a" -o "$EXE"
printf '1\n0\n2\n' | timeout 30 qemu-aarch64 "$EXE" >"$OUT" 2>"$ERR"

if ! cmp -s "$OUT" <(printf '2\n'); then
    echo "unexpected output for 01_mm1 small correctness test" >&2
    echo "stdout:" >&2
    cat "$OUT" >&2
    echo "stderr:" >&2
    cat "$ERR" >&2
    exit 1
fi
