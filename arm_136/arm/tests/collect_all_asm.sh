#!/bin/bash
# ============================================================
# 汇编收集脚本：收集所有性能测试用例的 O0/O1/O2/O3 四级汇编
# ============================================================

set -e

# 路径配置
COMPILER="./build/compiler"
TESTCASES_DIR="testcases/performance"
OUTPUT_DIR="docs/asm-analysis"
GCC="aarch64-linux-gnu-gcc"
GCC_FLAGS="-march=armv8-a"

# 颜色输出
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

# 统计
TOTAL=0
SUCCESS=0
FAILED=0

# 创建输出目录
mkdir -p "$OUTPUT_DIR/o0-baseline"
mkdir -p "$OUTPUT_DIR/o1-ours"
mkdir -p "$OUTPUT_DIR/o2-gcc"
mkdir -p "$OUTPUT_DIR/o3-gcc"

# 检查编译器是否存在
if [ ! -f "$COMPILER" ]; then
    echo -e "${RED}错误: 编译器不存在 $COMPILER${NC}"
    echo "请先运行: cmake -B build && cmake --build build"
    exit 1
fi

# 检查 GCC 是否存在
if ! command -v $GCC &> /dev/null; then
    echo -e "${RED}错误: 找不到 $GCC${NC}"
    echo "请安装 aarch64 交叉编译工具链"
    exit 1
fi

echo "============================================================"
echo "  汇编收集脚本"
echo "  编译器: $COMPILER"
echo "  GCC:    $GCC"
echo "  输出:   $OUTPUT_DIR"
echo "============================================================"
echo ""

# 性能测试用例列表（按类别分组）
declare -a CATEGORIES=(
    "matmul:01_mm1,01_mm2,01_mm3,matmul1,matmul2,matmul3"
    "sort:03_sort1,03_sort2,03_sort3"
    "conv2d:conv2d-1,conv2d-2,conv2d-3"
    "fft:fft0,fft1,fft2"
    "transpose:transpose0,transpose1,transpose2"
    "crypto:crypto-1,crypto-2,crypto-3"
    "crc:crc1,crc2,crc3"
    "huffman:huffman-01,huffman-02,huffman-03"
    "knapsack:knapsack_naive-1,knapsack_naive-2,knapsack_naive-3"
    "shuffle:shuffle0,shuffle1,shuffle2"
    "sl:sl1,sl2,sl3"
    "h-series:h-1-01,h-1-02,h-1-03,h-4-01,h-4-02,h-4-03,h-5-01,h-5-02,h-5-03,h-8-01,h-8-02,h-8-03,h-9-01,h-9-02,h-9-03,h-10-01,h-10-02,h-10-03"
    "many-mat-cal:many_mat_cal-1,many_mat_cal-2,many_mat_cal-3"
    "optimization-scheduling:optimization_scheduling1,optimization_scheduling2,optimization_scheduling3"
)

# 收集单个样例的汇编
collect_asm() {
    local name="$1"
    local input="$TESTCASES_DIR/${name}.sy"

    if [ ! -f "$input" ]; then
        echo -e "${YELLOW}[跳过] $name: 源文件不存在${NC}"
        return 1
    fi

    TOTAL=$((TOTAL + 1))

    # O0: 无优化
    if $COMPILER -S -o "$OUTPUT_DIR/o0-baseline/${name}.s" "$input" 2>/dev/null; then
        echo -e "${GREEN}[O0] $name ✓${NC}"
    else
        echo -e "${RED}[O0] $name ✗${NC}"
        FAILED=$((FAILED + 1))
        return 1
    fi

    # O1: 我们的优化
    if $COMPILER -S -o "$OUTPUT_DIR/o1-ours/${name}.s" "$input" -O1 2>/dev/null; then
        echo -e "${GREEN}[O1] $name ✓${NC}"
    else
        echo -e "${RED}[O1] $name ✗${NC}"
        FAILED=$((FAILED + 1))
        return 1
    fi

    # O2: GCC 基线
    if $GCC $GCC_FLAGS -O2 -S -o "$OUTPUT_DIR/o2-gcc/${name}.s" "$input" 2>/dev/null; then
        echo -e "${GREEN}[O2] $name ✓${NC}"
    else
        echo -e "${RED}[O2] $name ✗${NC}"
        FAILED=$((FAILED + 1))
        return 1
    fi

    # O3: GCC 最高优化
    if $GCC $GCC_FLAGS -O3 -S -o "$OUTPUT_DIR/o3-gcc/${name}.s" "$input" 2>/dev/null; then
        echo -e "${GREEN}[O3] $name ✓${NC}"
    else
        echo -e "${RED}[O3] $name ✗${NC}"
        FAILED=$((FAILED + 1))
        return 1
    fi

    SUCCESS=$((SUCCESS + 1))
    return 0
}

# 按类别处理
for category_entry in "${CATEGORIES[@]}"; do
    category="${category_entry%%:*}"
    names="${category_entry#*:}"

    echo ""
    echo "------------------------------------------------------------"
    echo "  类别: $category"
    echo "------------------------------------------------------------"

    IFS=',' read -ra NAME_ARRAY <<< "$names"
    for name in "${NAME_ARRAY[@]}"; do
        collect_asm "$name"
    done
done

# 生成统计报告
echo ""
echo "============================================================"
echo "  收集完成"
echo "============================================================"
echo "  总计: $TOTAL"
echo "  成功: $SUCCESS"
echo "  失败: $FAILED"
echo "============================================================"

# 生成指令数统计
echo ""
echo "生成指令数统计..."

STATS_FILE="$OUTPUT_DIR/instruction-stats.csv"
echo "name,o0_instructions,o1_instructions,o2_instructions,o3_instructions,o0_mem_access,o1_mem_access,o2_mem_access,o3_mem_access" > "$STATS_FILE"

for category_entry in "${CATEGORIES[@]}"; do
    names="${category_entry#*:}"
    IFS=',' read -ra NAME_ARRAY <<< "$names"
    for name in "${NAME_ARRAY[@]}"; do
        if [ -f "$OUTPUT_DIR/o0-baseline/${name}.s" ]; then
            o0_inst=$(grep -c '^\s' "$OUTPUT_DIR/o0-baseline/${name}.s" 2>/dev/null || echo "0")
            o1_inst=$(grep -c '^\s' "$OUTPUT_DIR/o1-ours/${name}.s" 2>/dev/null || echo "0")
            o2_inst=$(grep -c '^\s' "$OUTPUT_DIR/o2-gcc/${name}.s" 2>/dev/null || echo "0")
            o3_inst=$(grep -c '^\s' "$OUTPUT_DIR/o3-gcc/${name}.s" 2>/dev/null || echo "0")

            o0_mem=$(grep -cE '^\s+(ldr|str|ldp|stp)\b' "$OUTPUT_DIR/o0-baseline/${name}.s" 2>/dev/null || echo "0")
            o1_mem=$(grep -cE '^\s+(ldr|str|ldp|stp)\b' "$OUTPUT_DIR/o1-ours/${name}.s" 2>/dev/null || echo "0")
            o2_mem=$(grep -cE '^\s+(ldr|str|ldp|stp)\b' "$OUTPUT_DIR/o2-gcc/${name}.s" 2>/dev/null || echo "0")
            o3_mem=$(grep -cE '^\s+(ldr|str|ldp|stp)\b' "$OUTPUT_DIR/o3-gcc/${name}.s" 2>/dev/null || echo "0")

            echo "$name,$o0_inst,$o1_inst,$o2_inst,$o3_inst,$o0_mem,$o1_mem,$o2_mem,$o3_mem" >> "$STATS_FILE"
        fi
    done
done

echo "统计报告已保存到: $STATS_FILE"
