#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
PROJECT_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
ROOT_DIR="$(cd "$PROJECT_DIR/.." && pwd)"

COMPILER="$PROJECT_DIR/build/compiler"
RUNTIME="$PROJECT_DIR/tests/sysy_runtime_stub.c"
TESTCASE_DIR="$ROOT_DIR/测试样例"

TMPDIR="$(mktemp -d)"
trap 'rm -rf "$TMPDIR"' EXIT

PASS=0
FAIL=0
ERRORS=()

aarch64-linux-gnu-gcc -c -O2 -o "$TMPDIR/runtime.o" "$RUNTIME"

run_case() {
    local sy="$1"
    local name
    name="$(basename "$sy" .sy)"
    local dir
    dir="$(dirname "$sy")"

    local asm="$TMPDIR/${name}.s"
    local exe="$TMPDIR/${name}"
    local in_file="$dir/${name}.in"
    local out_file="$dir/${name}.out"

    if ! "$COMPILER" -S -o "$asm" "$sy" 2>/dev/null; then
        echo "FAIL $name [compile]"
        ERRORS+=("$name: compile error")
        ((FAIL++))
        return
    fi

    if ! aarch64-linux-gnu-gcc -static -o "$exe" "$asm" "$TMPDIR/runtime.o" 2>/dev/null; then
        echo "FAIL $name [link]"
        ERRORS+=("$name: link error")
        ((FAIL++))
        return
    fi

    local got
    if [ -f "$in_file" ]; then
        got="$(timeout 20 qemu-aarch64 "$exe" < "$in_file" 2>/dev/null; echo "$?")" || true
    else
        got="$(timeout 20 qemu-aarch64 "$exe" 2>/dev/null; echo "$?")" || true
    fi

    local want
    if [ -f "$out_file" ]; then
        want="$(cat "$out_file")"
    else
        want="0"
    fi

    if [ "$got" = "$want" ]; then
        echo "PASS $name"
        ((PASS++))
    else
        echo "FAIL $name [output mismatch]"
        echo "  expected: $(echo "$want" | head -3)"
        echo "  got:      $(echo "$got" | head -3)"
        ERRORS+=("$name: output mismatch")
        ((FAIL++))
    fi
}

echo "=== Regression Check ==="
echo "Compiler: $COMPILER"
echo ""

if [ ! -x "$COMPILER" ]; then
    echo "ERROR: compiler not found at $COMPILER"
    echo "Run 'cd $PROJECT_DIR/build && cmake .. && make -j\$(nproc)' first"
    exit 1
fi

echo "--- Critical correctness cases ---"
for sy in "$TESTCASE_DIR"/performance/optimization_scheduling{1,2,3}.sy; do
    [ -f "$sy" ] && run_case "$sy"
done

echo ""
echo "--- Functional test cases ---"
if [ -d "$TESTCASE_DIR/functional" ]; then
    for sy in "$TESTCASE_DIR"/functional/*.sy; do
        [ -f "$sy" ] && run_case "$sy"
    done
fi

echo ""
echo "--- H-functional test cases ---"
if [ -d "$TESTCASE_DIR/h_functional" ]; then
    for sy in "$TESTCASE_DIR"/h_functional/*.sy; do
        [ -f "$sy" ] && run_case "$sy"
    done
fi

echo ""
echo "=== Summary ==="
echo "PASS: $PASS  FAIL: $FAIL"
if [ ${#ERRORS[@]} -gt 0 ]; then
    echo ""
    echo "Failures:"
    for err in "${ERRORS[@]}"; do
        echo "  - $err"
    done
    exit 1
fi
exit 0
