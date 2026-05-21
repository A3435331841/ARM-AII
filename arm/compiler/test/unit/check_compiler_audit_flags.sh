#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
ROOT=$(cd "$SCRIPT_DIR/../../.." && pwd)
BIN=${BIN:-"$ROOT/compiler/build/compiler"}

src=$(mktemp --suffix=.sy)
mir=$(mktemp --suffix=.mir)
func_mir=$(mktemp --suffix=.mir)
err=$(mktemp)
func_err=$(mktemp)
trap 'rm -f "$src" "$mir" "$func_mir" "$err" "$func_err"' EXIT

cat >"$src" <<'SYSY'
int main() {
    int a = 1;
    int b = 2;
    return a + b;
}
SYSY

"$BIN" -emit-mir --stats -o "$func_mir" "$src" 2>"$func_err"

if grep -q '\[pass\] running: Mem2Reg' "$func_err"; then
    echo "functional path without -O1 must not run the optimization pipeline" >&2
    cat "$func_err" >&2
    exit 1
fi

"$BIN" -emit-mir --stats -O1 -o "$mir" "$src" 2>"$err"

if ! grep -q '\[pass\] running: Mem2Reg' "$err"; then
    echo "expected --stats to report Mem2Reg through the contest compiler entry" >&2
    cat "$err" >&2
    exit 1
fi

if ! grep -q '\[pass\] running: LoopUnroll' "$err"; then
    echo "expected --stats to report deeper optimization passes through the contest compiler entry" >&2
    cat "$err" >&2
    exit 1
fi
