#!/bin/bash
# End-to-end test harness.
# Usage: test.sh [test_dir] [opt_level]
# Default matches contest functional testing: no optimization flag.
set -u

ROOT=/mnt/c/Users/34353/Desktop/complier/arm
CC=${CC:-$ROOT/compiler/build/compiler}
RT=${RT:-$ROOT/compiler/runtime/libsysy.a}
TESTDIR=${1:-$ROOT/测试样例/functional/functional}
OPT=${2:-}
OPT_ARGS=()
if [ -n "$OPT" ]; then
    OPT_ARGS=(-"$OPT")
fi
TMP=/tmp/sycc-test
mkdir -p $TMP

pass=0
fail=0
fails=()

for sy in $TESTDIR/*.sy; do
    name=$(basename $sy .sy)
    expect=$TESTDIR/$name.out
    in=$TESTDIR/$name.in
    asm=$TMP/$name.s
    exe=$TMP/$name
    actual=$TMP/$name.actual

    # Compile
    if ! timeout 60 "$CC" -S "${OPT_ARGS[@]}" -o "$asm" "$sy" >"$TMP/$name.ce" 2>&1; then
        fails+=("[compile] $name")
        fail=$((fail+1))
        continue
    fi

    # Assemble & link
    if ! timeout 60 aarch64-linux-gnu-gcc -static $asm $RT -o $exe >$TMP/$name.le 2>&1; then
        fails+=("[link] $name")
        fail=$((fail+1))
        continue
    fi

    # Run with 10s timeout
    if [ -f "$in" ]; then
        timeout 10 qemu-aarch64 $exe < $in > $actual 2>/dev/null
    else
        timeout 10 qemu-aarch64 $exe < /dev/null > $actual 2>/dev/null
    fi
    rc=$?
    # Append return code; ensure there's a newline separator before it.
    # Convention: output may or may not end with \n; rc goes on its own line.
    if [ -s "$actual" ]; then
        last=$(tail -c 1 "$actual")
        if [ "$last" != "" ] && [ "$last" != $'\n' ]; then
            printf "\n" >> "$actual"
        fi
    fi
    printf "%d\n" $rc >> $actual

    # Compare ignoring trailing newlines.
    if diff -q <(awk 'NF' $actual) <(awk 'NF' $expect) >/dev/null 2>&1; then
        pass=$((pass+1))
    else
        fails+=("[diff] $name")
        fail=$((fail+1))
    fi
done

echo "Passed: $pass"
echo "Failed: $fail"
if [ $fail -gt 0 ]; then
    echo "First 15 failures:"
    for f in "${fails[@]:0:15}"; do echo "  $f"; done
fi
