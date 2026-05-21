#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
PROJECT_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
ROOT_DIR="$(cd "$PROJECT_DIR/.." && pwd)"

COMPILER="$PROJECT_DIR/build/compiler"
RUNTIME="$PROJECT_DIR/tests/sysy_runtime_stub.c"

TESTCASE="${1:-$ROOT_DIR/测试样例/performance/optimization_scheduling1.sy}"

if [ ! -f "$TESTCASE" ]; then
    echo "ERROR: test case not found: $TESTCASE"
    exit 1
fi
if [ ! -x "$COMPILER" ]; then
    echo "ERROR: compiler not found at $COMPILER"
    echo "Run 'cd $PROJECT_DIR/build && cmake .. && make -j\$(nproc)' first"
    exit 1
fi

NAME="$(basename "$TESTCASE" .sy)"
DIR="$(dirname "$TESTCASE")"
IN_FILE="$DIR/${NAME}.in"
OUT_FILE="$DIR/${NAME}.out"

WANT="$(cat "$OUT_FILE" 2>/dev/null || echo "0")"

TMPDIR="$(mktemp -d)"
trap 'rm -rf "$TMPDIR"' EXIT

aarch64-linux-gnu-gcc -c -O2 -o "$TMPDIR/runtime.o" "$RUNTIME"

PASSES=(
    "Mem2RegPass"
    "SimplifyPhiPass"
    "DeadPhiElimPass"
    "LowerPhiPass"
    "EarlyConstFoldPass"
    "EarlyCSEPass"
    "ConstantFoldPass"
    "CopyPropagationPass"
    "DCEPass"
    "LoadStoreForwardPass"
    "DeadStoreElimPass"
    "GVNPass"
    "PruneUnreachablePass"
    "GEPOptimizePass"
    "SynthConstArrayPass"
    "BitIdiomPass"
    "MulDivOptPass"
    "RotateIdiomPass"
    "IRRewritePass"
    "TailCallElimPass"
    "TinyHelperInlinePass"
    "ReassociatePass"
    "SimplifyInstPass"
    "GlobalOptPass"
    "LICMPass"
    "LoopSimplifyPass"
    "IndVarSimplifyPass"
    "AddressRecurrencePass"
    "LoopIdiomPass"
    "LoopUnrollPass"
    "RegAllocPass"
    "CleanupPipelinePass"
    "StatsCollectPass"
)

echo "=== Pass Bisect for $NAME ==="
echo "Expected output (first 3 lines):"
echo "$WANT" | head -3
echo ""
echo "Uses COMPILER_MAX_PASSES env var to limit pass count."
echo "Total passes: ${#PASSES[@]}"
echo ""

try_with_n_passes() {
    local count=$1
    local asm="$TMPDIR/test_${count}.s"
    local exe="$TMPDIR/test_${count}"

    if ! COMPILER_MAX_PASSES="$count" "$COMPILER" -S -o "$asm" -O1 "$TESTCASE" 2>/dev/null; then
        return 2
    fi

    if ! aarch64-linux-gnu-gcc -static -o "$exe" "$asm" "$TMPDIR/runtime.o" 2>/dev/null; then
        return 2
    fi

    local got
    if [ -f "$IN_FILE" ]; then
        got="$(timeout 20 qemu-aarch64 "$exe" < "$IN_FILE" 2>/dev/null; echo "$?")" || true
    else
        got="$(timeout 20 qemu-aarch64 "$exe" 2>/dev/null; echo "$?")" || true
    fi

    if [ "$got" = "$WANT" ]; then
        return 0
    else
        return 1
    fi
}

echo "--- Linear scan ---"
echo ""

last_good=0
for ((n=1; n<=${#PASSES[@]}; n++)); do
    if try_with_n_passes "$n"; then
        printf "  PASS [1..%2d] +%s\n" "$n" "${PASSES[$((n-1))]}"
        last_good=$n
    else
        rc=$?
        if [ $rc -eq 1 ]; then
            printf "  FAIL [1..%2d] +%s  <--- FIRST FAILING PASS\n" "$n" "${PASSES[$((n-1))]}"
            echo ""
            echo "=== Result ==="
            echo "Miscompilation introduced by pass #$n: ${PASSES[$((n-1))]}"
            echo "Passes 1..$last_good produce correct output."
            exit 0
        else
            printf "  ERR  [1..%2d] +%s (compile/link error)\n" "$n" "${PASSES[$((n-1))]}"
        fi
    fi
done

echo ""
echo "=== All ${#PASSES[@]} passes produce correct output ==="
