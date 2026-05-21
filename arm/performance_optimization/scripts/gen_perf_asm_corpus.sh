#!/bin/bash
set -euo pipefail

ROOT=/mnt/c/Users/34353/Desktop/complier/arm
PLAN_ROOT=$ROOT/performance_optimization
MANIFEST=$PLAN_ROOT/manifest/cases.csv
SYCC=${SYCC:-/tmp/sycc-release/compiler}
GCC=${GCC:-aarch64-linux-gnu-gcc}
NORMALIZER=${NORMALIZER:-$PLAN_ROOT/scripts/normalize_asm.py}

if [ $# -lt 1 ]; then
    echo "usage: gen_perf_asm_corpus.sh <work_class|case_name|all>" >&2
    exit 1
fi

TARGET=$1

generate_case() {
    local work_class=$1
    local family=$2
    local case_name=$3
    local source_rel=$4

    local case_root=$PLAN_ROOT/records/$case_name
    local asm_dir=$case_root/asm
    local norm_dir=$case_root/normalized
    local meta_dir=$case_root/meta
    local analysis_dir=$case_root/analysis
    local src_sy=$ROOT/$source_rel
    local src_c=$case_root/source.c
    local src_copy=$case_root/source.sy

    mkdir -p "$asm_dir" "$norm_dir" "$meta_dir" "$analysis_dir"
    cp "$src_sy" "$src_copy"
    perl "$ROOT/compiler/test/sy2c.pl" "$src_sy" > "$src_c"

    timeout 120 "$SYCC" -S -o "$asm_dir/sycc_func.s" "$src_sy" > "$meta_dir/sycc_func.stdout" 2> "$meta_dir/sycc_func.stderr"
    timeout 120 "$SYCC" -S -O1 -o "$asm_dir/sycc_O1.s" "$src_sy" > "$meta_dir/sycc_O1.stdout" 2> "$meta_dir/sycc_O1.stderr"
    timeout 120 "$GCC" -S -O2 -I "$ROOT/compiler/runtime" "$src_c" -o "$asm_dir/gcc_O2.s" > "$meta_dir/gcc_O2.stdout" 2> "$meta_dir/gcc_O2.stderr"
    timeout 120 "$GCC" -S -O3 -I "$ROOT/compiler/runtime" "$src_c" -o "$asm_dir/gcc_O3.s" > "$meta_dir/gcc_O3.stdout" 2> "$meta_dir/gcc_O3.stderr"

    python3 "$NORMALIZER" "$asm_dir/sycc_func.s" "$norm_dir/sycc_func.norm.s"
    python3 "$NORMALIZER" "$asm_dir/sycc_O1.s" "$norm_dir/sycc_O1.norm.s"
    python3 "$NORMALIZER" "$asm_dir/gcc_O2.s" "$norm_dir/gcc_O2.norm.s"
    python3 "$NORMALIZER" "$asm_dir/gcc_O3.s" "$norm_dir/gcc_O3.norm.s"

    cat > "$meta_dir/compile_commands.txt" <<EOF
work_class=$work_class
family=$family
case_name=$case_name
source_sy=$source_rel
sycc_release=$SYCC
gcc_reference=$GCC
sycc_func=timeout 120 $SYCC -S -o $asm_dir/sycc_func.s $src_sy
sycc_O1=timeout 120 $SYCC -S -O1 -o $asm_dir/sycc_O1.s $src_sy
gcc_O2=timeout 120 $GCC -S -O2 -I $ROOT/compiler/runtime $src_c -o $asm_dir/gcc_O2.s
gcc_O3=timeout 120 $GCC -S -O3 -I $ROOT/compiler/runtime $src_c -o $asm_dir/gcc_O3.s
EOF
}

tail -n +2 "$MANIFEST" | while IFS=, read -r work_class family case_name source_rel; do
    if [ "$TARGET" = "all" ] || [ "$TARGET" = "$work_class" ] || [ "$TARGET" = "$case_name" ]; then
        echo "GENERATE $case_name"
        generate_case "$work_class" "$family" "$case_name" "$source_rel"
    fi
done
