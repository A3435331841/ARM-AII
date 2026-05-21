#!/bin/bash
set -euo pipefail

ROOT=/mnt/c/Users/34353/Desktop/complier/arm/performance_optimization/records

if [ $# -ne 1 ]; then
    echo "usage: diff_case.sh <case_name>" >&2
    exit 1
fi

CASE=$1
CASE_DIR=$ROOT/$CASE/normalized

diff -u "$CASE_DIR/sycc_func.norm.s" "$CASE_DIR/sycc_O1.norm.s" || true
echo
diff -u "$CASE_DIR/sycc_O1.norm.s" "$CASE_DIR/gcc_O2.norm.s" || true
echo
diff -u "$CASE_DIR/gcc_O2.norm.s" "$CASE_DIR/gcc_O3.norm.s" || true
