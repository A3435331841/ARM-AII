#!/usr/bin/env bash
set -euo pipefail

ROOT=/mnt/c/Users/34353/Desktop/complier/arm
BIN="$ROOT/compiler/build/compiler"

WORK=$(mktemp -d)
trap 'rm -rf "$WORK"' EXIT

cat >"$WORK/divrem_pow2.sy" <<'SYSY'
int main() {
    int x = getint();
    putint(x / 16);
    putch(32);
    putint(x % 16);
    putch(10);
    return 0;
}
SYSY

"$BIN" -S -O1 -o "$WORK/divrem_pow2.s" "$WORK/divrem_pow2.sy" >/dev/null
aarch64-linux-gnu-gcc -static "$WORK/divrem_pow2.s" "$ROOT/compiler/runtime/libsysy.a" -o "$WORK/divrem_pow2"

run_case() {
    local input=$1
    local expected=$2
    local actual="$WORK/out.$input"
    printf '%s\n' "$input" | timeout 30 qemu-aarch64 "$WORK/divrem_pow2" >"$actual"
    if ! cmp -s "$actual" <(printf '%s\n' "$expected"); then
        echo "unexpected /16 %%16 result for input $input" >&2
        echo "expected: $expected" >&2
        echo "actual:" >&2
        cat "$actual" >&2
        exit 1
    fi
}

run_case 33 "2 1"
run_case -33 "-2 -1"
run_case 15 "0 15"
run_case -16 "-1 0"
