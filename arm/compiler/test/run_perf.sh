#!/bin/bash
# Benchmark harness.
# Compiles each .sy using:
#   (a) our compiler at -O1
#   (b) aarch64-linux-gnu-gcc -O2 (with -x c -include sylib.h)
#   (c) aarch64-linux-gnu-gcc -O3
# Runs each under qemu-aarch64, measures wall time.
# The SysY runtime reports its own timer via TOTAL: line on stderr.
# We use that when present; otherwise fall back to wall-clock `time`.
set -u
ROOT=/mnt/c/Users/34353/Desktop/complier/arm
CC=${CC:-$ROOT/compiler/build/compiler}
RT=${RT:-$ROOT/compiler/runtime/libsysy.a}
RT_H=${RT_H:-$ROOT/compiler/runtime/sylib.h}
TESTDIR=${1:-$ROOT/测试样例/performance}
OPT=${2:-O1}
TMP=/tmp/sycc-perf
REPS=${REPS:-1}
TIMEOUT=${TIMEOUT:-60}
mkdir -p $TMP

# Extract time from stderr (runtime's `TOTAL:` line), format: TOTAL: HH-MM-SS-USus
# Convert to microseconds int. Returns empty string if absent (caller uses wall time).
extract_us() {
    awk '/^TOTAL:/ {
        # TOTAL: 0H-0M-0S-1234us
        match($0, /([0-9]+)H-([0-9]+)M-([0-9]+)S-([0-9]+)us/, m);
        print (m[1]*3600 + m[2]*60 + m[3])*1000000 + m[4]; exit
    }' "$1"
}

fmt_ms() {  # microseconds → "xxx.yyy ms"
    local us="${1:-}"
    if [ -z "$us" ]; then echo "    -   "; return; fi
    awk -v u="$us" 'BEGIN{ printf "%8.3f", u/1000 }'
}

printf "%-28s  %10s  %10s  %10s\n" "test" "sycc-${OPT}" "gcc-O2" "gcc-O3"
printf "%-28s  %10s  %10s  %10s\n" "----" "-------" "------" "------"

for sy in $TESTDIR/*.sy; do
    name=$(basename $sy .sy)
    in=$TESTDIR/$name.in
    expect=$TESTDIR/$name.out

    sycc_asm=$TMP/$name.sycc.s
    sycc_exe=$TMP/$name.sycc
    gcc2_exe=$TMP/$name.gcc2
    gcc3_exe=$TMP/$name.gcc3

    # (a) compile via my compiler. Timeout to avoid hangs.
    if ! timeout 60 "$CC" -S -"$OPT" -o "$sycc_asm" "$sy" >"$TMP/$name.ce" 2>&1; then
        printf "%-28s  %10s  [sycc compile fail]\n" "$name" "-"
        continue
    fi
    if ! timeout 60 aarch64-linux-gnu-gcc -static $sycc_asm $RT -o $sycc_exe >$TMP/$name.le 2>&1; then
        printf "%-28s  %10s  [sycc link fail]\n" "$name" "-"
        continue
    fi

    # (b,c) compile SysY as C via gcc (after sy→c translation).
    cfile=$TMP/$name.c
    perl $ROOT/compiler/test/sy2c.pl $sy > $cfile
    timeout 60 aarch64-linux-gnu-gcc -static -I$ROOT/compiler/runtime $cfile $RT -O2 -o $gcc2_exe 2>$TMP/$name.g2e
    g2ok=$?
    timeout 60 aarch64-linux-gnu-gcc -static -I$ROOT/compiler/runtime $cfile $RT -O3 -o $gcc3_exe 2>$TMP/$name.g3e
    g3ok=$?

    # Run each (inputs from stdin if .in present).
    run_one() {
        local exe=$1 outfile=$2
        if [ -f "$in" ]; then
            timeout $TIMEOUT qemu-aarch64 $exe < $in >/dev/null 2>$outfile
        else
            timeout $TIMEOUT qemu-aarch64 $exe </dev/null >/dev/null 2>$outfile
        fi
    }

    run_one $sycc_exe $TMP/$name.sycc.e
    sycc_us=$(extract_us $TMP/$name.sycc.e)
    [ $g2ok -eq 0 ] && run_one $gcc2_exe $TMP/$name.g2.e && g2_us=$(extract_us $TMP/$name.g2.e) || g2_us=""
    [ $g3ok -eq 0 ] && run_one $gcc3_exe $TMP/$name.g3.e && g3_us=$(extract_us $TMP/$name.g3.e) || g3_us=""

    printf "%-28s  %s  %s  %s\n" "$name" "$(fmt_ms $sycc_us)" "$(fmt_ms $g2_us)" "$(fmt_ms $g3_us)"
done
