#!/usr/bin/env bash
set -euo pipefail

ROOT=/mnt/c/Users/34353/Desktop/complier/arm
BIN="$ROOT/compiler/build/compiler"
SRC="$ROOT/compiler/test/unit/affine_row_recurrence.sy"
OUT=$(mktemp)
ERR=$(mktemp)
trap 'rm -f "$OUT" "$ERR"' EXIT

"$BIN" -emit-mir -O1 "$SRC" -o "$OUT" >/dev/null 2>"$ERR" || true

count=$(grep -c "Phi : i32\\*" "$OUT" || true)
if [ "$count" -lt 2 ]; then
    echo "expected at least 2 pointer phis after affine row recurrence optimization, found $count" >&2
    sed -n '1,200p' "$OUT" >&2
    exit 1
fi

foo_adds=$(awk '
    /^func foo/ { in_foo=1; next }
    /^func / && in_foo { in_foo=0 }
    in_foo && /Add : i32/ { count++ }
    END { print count+0 }
' "$OUT")

if [ "$foo_adds" -ne 2 ]; then
    echo "expected exactly 2 i32 adds in foo after DCE, found $foo_adds" >&2
    sed -n '1,200p' "$OUT" >&2
    exit 1
fi
