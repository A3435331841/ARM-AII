#!/bin/bash
# Parallel end-to-end functional test harness.
# Usage: run_functional_parallel.sh [test_dir] [opt_level] [jobs]
# Default matches contest functional testing: no optimization flag.
#   jobs defaults to $(nproc)
set -u

ROOT=/mnt/c/Users/34353/Desktop/complier/arm
CC=${CC:-$ROOT/compiler/build/compiler}
RT=${RT:-$ROOT/compiler/runtime/libsysy.a}
TESTDIR=${1:-$ROOT/测试样例/functional/functional}
OPT=${2:-}
JOBS=${3:-$(nproc)}
TMP=/tmp/sycc-func-parallel
RESULTDIR=$TMP/results
mkdir -p "$RESULTDIR"

run_one() {
    local sy="$1"
    local name
    name=$(basename "$sy" .sy)
    local expect="$TESTDIR/$name.out"
    local in="$TESTDIR/$name.in"
    local asm="$TMP/${name}.s"
    local exe="$TMP/${name}"
    local actual="$TMP/${name}.actual"
    local result="$RESULTDIR/${name}"

    # Compile
    local opt_args=()
    if [ -n "$OPT" ]; then
        opt_args=(-"$OPT")
    fi
    if ! timeout 60 "$CC" -S "${opt_args[@]}" -o "$asm" "$sy" >"$TMP/${name}.ce" 2>&1; then
        echo "[compile] $name" > "$result"
        return
    fi

    # Assemble & link
    if ! timeout 60 aarch64-linux-gnu-gcc -static "$asm" "$RT" -o "$exe" >"$TMP/${name}.le" 2>&1; then
        echo "[link] $name" > "$result"
        return
    fi

    # Run with 10s timeout
    if [ -f "$in" ]; then
        timeout 10 qemu-aarch64 "$exe" < "$in" > "$actual" 2>/dev/null
    else
        timeout 10 qemu-aarch64 "$exe" < /dev/null > "$actual" 2>/dev/null
    fi
    rc=$?

    # Append return code; ensure there's a newline separator before it
    if [ -s "$actual" ]; then
        local lastbyte
        lastbyte=$(tail -c 1 "$actual")
        if [ "$lastbyte" != "" ] && [ "$lastbyte" != $'\n' ]; then
            printf "\n" >> "$actual"
        fi
    fi
    printf "%d\n" $rc >> "$actual"

    # Compare ignoring trailing whitespace lines
    if diff -q <(awk 'NF' "$actual") <(awk 'NF' "$expect") >/dev/null 2>&1; then
        echo "pass" > "$result"
    else
        echo "[diff] $name" > "$result"
    fi
}

echo "=== Functional tests (parallel) ==="
echo "Test dir: $TESTDIR"
if [ -n "$OPT" ]; then
    echo "Opt:      -$OPT"
else
    echo "Opt:      <none>"
fi
echo "Jobs:     $JOBS"
echo ""

count=0
for sy in "$TESTDIR"/*.sy; do
    count=$((count + 1))
done
echo "Total cases: $count"
echo ""

# Parallel execution with semaphore
started=0
for sy in "$TESTDIR"/*.sy; do
    while [ "$(jobs -r | wc -l)" -ge "$JOBS" ]; do
        wait -n 2>/dev/null || true
    done
    run_one "$sy" &
    started=$((started + 1))
done
wait

# Collect results
pass=0
fail=0
fails=()
for sy in "$TESTDIR"/*.sy; do
    name=$(basename "$sy" .sy)
    result="$RESULTDIR/$name"
    if [ -f "$result" ]; then
        r=$(cat "$result")
        if [ "$r" = "pass" ]; then
            pass=$((pass + 1))
        else
            fails+=("$r")
            fail=$((fail + 1))
        fi
    else
        fails+=("[no_result] $name")
        fail=$((fail + 1))
    fi
done

echo "Passed: $pass"
echo "Failed: $fail"
if [ $fail -gt 0 ]; then
    echo "First 15 failures:"
    for f in "${fails[@]:0:15}"; do echo "  $f"; done
fi
