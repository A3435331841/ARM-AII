#!/bin/bash
# Parallel benchmark harness.
# Compiles each .sy using:
#   (a) our compiler at the given opt level, defaulting to contest -O1
#   (b) aarch64-linux-gnu-gcc -O2
#   (c) aarch64-linux-gnu-gcc -O3
# Runs each under qemu-aarch64, measures wall time.
# Usage: run_perf_parallel.sh [test_dir] [opt_level] [jobs]
#   jobs defaults to $(nproc)
set -u

ROOT=/mnt/c/Users/34353/Desktop/complier/arm
CC=${CC:-$ROOT/compiler/build/compiler}
RT=${RT:-$ROOT/compiler/runtime/libsysy.a}
RT_H=${RT_H:-$ROOT/compiler/runtime/sylib.h}
TESTDIR=${1:-$ROOT/测试样例/performance}
OPT=${2:-O1}
JOBS=${3:-$(nproc)}
TMP=/tmp/sycc-perf-parallel
RESULTDIR=$TMP/results
TIMEOUT=${TIMEOUT:-60}
mkdir -p "$RESULTDIR"

extract_us() {
    awk '/^TOTAL:/ {
        match($0, /([0-9]+)H-([0-9]+)M-([0-9]+)S-([0-9]+)us/, m);
        print (m[1]*3600 + m[2]*60 + m[3])*1000000 + m[4]; exit
    }' "$1"
}

fmt_ms() {
    local us="${1:-}"
    if [ -z "$us" ]; then echo "    -   "; return; fi
    awk -v u="$us" 'BEGIN{ printf "%8.3f", u/1000 }'
}

run_one() {
    local sy="$1"
    local name
    name=$(basename "$sy" .sy)
    local in="$TESTDIR/$name.in"
    local result="$RESULTDIR/$name"

    local sycc_asm="$TMP/${name}.sycc.s"
    local sycc_exe="$TMP/${name}.sycc"
    local gcc2_exe="$TMP/${name}.gcc2"
    local gcc3_exe="$TMP/${name}.gcc3"

    # (a) compile via my compiler
    if ! timeout 60 "$CC" -S -"$OPT" -o "$sycc_asm" "$sy" >"$TMP/${name}.ce" 2>&1; then
        echo "FAIL:compile:sycc" > "$result"
        return
    fi
    if ! timeout 60 aarch64-linux-gnu-gcc -static "$sycc_asm" "$RT" -o "$sycc_exe" >"$TMP/${name}.le" 2>&1; then
        echo "FAIL:link:sycc" > "$result"
        return
    fi

    # (b,c) compile SysY as C via gcc
    local cfile="$TMP/${name}.c"
    perl "$ROOT/compiler/test/sy2c.pl" "$sy" > "$cfile"
    timeout 60 aarch64-linux-gnu-gcc -static -I"$ROOT/compiler/runtime" "$cfile" "$RT" -O2 -o "$gcc2_exe" 2>"$TMP/${name}.g2e"
    local g2ok=$?
    timeout 60 aarch64-linux-gnu-gcc -static -I"$ROOT/compiler/runtime" "$cfile" "$RT" -O3 -o "$gcc3_exe" 2>"$TMP/${name}.g3e"
    local g3ok=$?

    # Run helper
    run_one_exe() {
        local exe="$1" outfile="$2"
        if [ -f "$in" ]; then
            timeout "$TIMEOUT" qemu-aarch64 "$exe" < "$in" >/dev/null 2>"$outfile"
        else
            timeout "$TIMEOUT" qemu-aarch64 "$exe" </dev/null >/dev/null 2>"$outfile"
        fi
    }

    run_one_exe "$sycc_exe" "$TMP/${name}.sycc.e"
    local sycc_us
    sycc_us=$(extract_us "$TMP/${name}.sycc.e")

    local g2_us=""
    if [ "$g2ok" -eq 0 ]; then
        run_one_exe "$gcc2_exe" "$TMP/${name}.g2.e"
        g2_us=$(extract_us "$TMP/${name}.g2.e")
    fi

    local g3_us=""
    if [ "$g3ok" -eq 0 ]; then
        run_one_exe "$gcc3_exe" "$TMP/${name}.g3.e"
        g3_us=$(extract_us "$TMP/${name}.g3.e")
    fi

    # Compute score vs gcc -O2
    local score=""
    if [ -n "$sycc_us" ] && [ -n "$g2_us" ] && [ "$g2_us" != "0" ]; then
        score=$(awk -v s="$sycc_us" -v g="$g2_us" 'BEGIN{ printf "%.2f", 100*g/s }')
    fi

    printf "%s|%s|%s|%s|%s\n" "$name" "$(fmt_ms "$sycc_us")" "$(fmt_ms "$g2_us")" "$(fmt_ms "$g3_us")" "$score" > "$result"
}

echo "=== Performance tests (parallel) ==="
echo "Test dir: $TESTDIR"
echo "Opt:      -$OPT"
echo "Jobs:     $JOBS"
echo ""

count=0
for sy in "$TESTDIR"/*.sy; do
    count=$((count + 1))
done
echo "Total cases: $count"
echo ""

# Parallel execution with semaphore
for sy in "$TESTDIR"/*.sy; do
    while [ "$(jobs -r | wc -l)" -ge "$JOBS" ]; do
        wait -n 2>/dev/null || true
    done
    run_one "$sy" &
done
wait

# Collect and print results (in input order for deterministic output)
printf "%-28s  %10s  %10s  %10s  %10s\n" "test" "sycc-${OPT}" "gcc-O2" "gcc-O3" "score"
printf "%-28s  %10s  %10s  %10s  %10s\n" "----" "-------" "------" "------" "-----"

total_score=0
score_count=0

for sy in "$TESTDIR"/*.sy; do
    name=$(basename "$sy" .sy)
    result="$RESULTDIR/$name"
    if [ -f "$result" ]; then
        IFS='|' read -r _ s g2 g3 sc < "$result"
        printf "%-28s  %s  %s  %s  %8s\n" "$name" "$s" "$g2" "$g3" "$sc"
        if [ -n "$sc" ] && [ "$sc" != "" ]; then
            total_score=$(awk -v t="$total_score" -v s="$sc" 'BEGIN{ printf "%.2f", t+s }')
            score_count=$((score_count + 1))
        fi
    else
        printf "%-28s  %10s  [no result]\n" "$name" "-"
    fi
done

if [ "$score_count" -gt 0 ]; then
    avg_score=$(awk -v t="$total_score" -v c="$score_count" 'BEGIN{ printf "%.2f", t/c }')
    echo ""
    echo "Average score vs gcc -O2: $avg_score  (over $score_count cases)"
fi
