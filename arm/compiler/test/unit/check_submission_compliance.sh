#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
ROOT=$(cd "$SCRIPT_DIR/../../.." && pwd)
COMPILER_DIR="$ROOT/compiler"
BIN=${BIN:-"$COMPILER_DIR/build/compiler"}

if ! grep -qx 'compiler/build/' "$ROOT/.gitignore"; then
    echo "submission must ignore compiler/build/ generated sources and binaries" >&2
    exit 1
fi

tool_mains=$(grep -RInE '^[[:space:]]*int[[:space:]]+main[[:space:]]*\(' \
    "$COMPILER_DIR/tools" --include='*.cpp' || true)
if [ -n "$tool_mains" ]; then
    echo "submission must not contain extra tool main functions:" >&2
    echo "$tool_mains" >&2
    exit 1
fi

src=$(mktemp --suffix=.sy)
func_asm=$(mktemp --suffix=.s)
opt_asm=$(mktemp --suffix=.s)
err=$(mktemp)
trap 'rm -f "$src" "$func_asm" "$opt_asm" "$err"' EXIT

cat >"$src" <<'SYSY'
int a[5000];

int main() {
    int i = 0;
    while (i < 5000) {
        a[i] = i;
        i = i + 1;
    }
    return a[4099];
}
SYSY

"$BIN" -S -o "$func_asm" "$src" >/dev/null

if grep -Eq '_sycc_spawn_parallel|sycc_parallel_for' "$func_asm"; then
    echo "functional assembly must not reference private parallel runtime symbols" >&2
    grep -En '_sycc_spawn_parallel|sycc_parallel_for' "$func_asm" >&2
    exit 1
fi

"$BIN" -S -O1 -o "$opt_asm" "$src" >/dev/null

if grep -Eq '_sycc_spawn_parallel|sycc_parallel_for' "$opt_asm"; then
    echo "explicit -O1 assembly must not reference private parallel runtime symbols" >&2
    grep -En '_sycc_spawn_parallel|sycc_parallel_for' "$opt_asm" >&2
    exit 1
fi

for opt in -O0 -O2 -O3; do
    if "$BIN" -S "$opt" -o "$opt_asm" "$src" >/dev/null 2>"$err"; then
        echo "submission compiler must reject unsupported optimization flag $opt" >&2
        exit 1
    fi
    if ! grep -q 'only -O1 is supported' "$err"; then
        echo "unsupported optimization diagnostic should mention the single -O1 route" >&2
        cat "$err" >&2
        exit 1
    fi
done
