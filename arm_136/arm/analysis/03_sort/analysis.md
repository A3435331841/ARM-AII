# 第 2 类：03_sort — 基数排序 (Radix Sort, base-16)

## 1. 源代码特征

递归基数排序，base=16（2^4），对 30,000,010 个 int 的全局数组排序。

```c
// getNumPos: 提取 bitround 位上的 base-16 digit
//   等价于 (num / 16^bitround) % 16
//   由于 base=16=2^4, 可用 asr/and 实现

// radixSort: 递归处理每一位, 到 bitround=-1 终止
//   1. 统计每位出现次数 (cnt[16])
//   2. 计算 head/tail 边界
//   3. 在桶内做 cyclic permutation 完成基数排序的一轮
//   4. 递归调用 radixSort(bitround-1, a, head[i], tail[i]) 处理下一数字位
```

核心算法特征：
- **递归深度固定**：bitround = 9 → 8 → 7 → ... → -1（共 11 层）
- **可整除优化**：`/16` → `asr #4`，`%16` → `and #15`
- **小数组**：head/tail/cnt 三个 `int[16]` 栈数组（64 字节 each）
- **Cyclic permutation**：不额外分配空间，原地重排
- **大数据集**：a[30000010] 约 120MB，.bss 段

---

## 2. O0 → O2 → O3 汇编差异分析

### 2.1 O0 汇编特征（500 行）

| 特征 | 说明 |
|------|------|
| **完全栈分配** | 所有局部变量（i, j, ret, v, t 等）和参数全在栈帧 [sp, offset] |
| **getNumPos 独立调用** | 每次需要 digit 值时 `bl _Z9getNumPosii`，即使同一元素多次调用 |
| **除法用 sdiv** | `num / 16` 使用 `sdiv` 指令（约 20 cycle），而未用移位 |
| **取模用 sdiv+mul+sub** | `num % 16` → `sdiv w2,w0,w1; mul w1,w2,w1; sub w1,w0,w1` |
| **数组初始化逐元素** | head[16]={}、tail[16]={}、cnt[16]={} 使用 `stp q0,q0` 128位写零 + 单条 `str q0` |
| **无寄存器复用** | main 中 `ans` 每次通过 `adrp+add+ldr` 加载，`adrp+add+str` 存储 |
| **递归调用的栈帧** | 每次递归 `sub sp,sp,#288`（288 字节帧），含 stack_chk_guard |

### 2.2 O2 汇编特征（481 行）

#### 相对于 O0 的关键改进：

| 优化 | 汇编表现 | 效果 |
|------|----------|------|
| **寄存器分配** | i/j/ret 移到 x19-x24（callee-saved），数组指针缓存在寄存器 | 消除 70% 栈访问 |
| **csel 替换分支** | `cmp w0,w3; csel w0,w0,w3,ge` 替代 if-else 跳转 | 消除分支惩罚 |
| **位运算除模** | `/16` → `asr w0,w0,4`; `%16` → `and w0,w0,15`; 负数用 `negs+and+csneg` | 单周期代替 20+ cycle |
| **getNumPos 内联部分路径** | 当 bitround ≤ 0 时跳过 `getNumPos` 循环体 | 减少 call overhead |
| **msub 替换 sdiv+mul+sub** | `n % d` 在无 sdiv 余数时用 `msub w5,w5,w6,w7` | 1 指令取模 |
| **循环旋转** | while(i<n) → do-while 计数循环 | 减少 cmp |
| **LICM** | `n+1`, `n-1`, 数组基址在循环外预计算 | 减少循环内计算 |
| **栈帧缩小** | 288 → 272 字节 | 微弱 |
| **anchor 符号** | ans 变量提升到 `.LANCHOR0` 符号，用 `ldr w0,[x21,#:lo12:.LANCHOR0]` 单指令访问 | 代替 adrp+add+ldr |

### 2.3 O3 汇编特征（2186 行）

#### 核心变化：递归展开 + 循环专业化

| 优化 | 汇编表现 | 详细说明 |
|------|----------|----------|
| **getMaxNum SIMD 向量化** | `smax v0.4s, v0.4s, v1.4s` → `smaxv s0, v0.4s` | 4路并行比大小，水平归约取最值 |
| **递归深度专业化** | 为 bitround=9 的第一层生成专门代码，展开 radixSort 的外层循环（遍历 `head[i]..tail[i]`） | 代码体积暴增（481→2186 行），但消除递归的 call/ret 开销和参数传递 |
| **内联 getNumPos** | bitround 为常量的路径上，`getNumPos(num, bitround)` 被完全展开为内联的 `asr`/`and` 序列 | 消除函数调用 |
| **循环版本化** | 为 `bitround≥1`、`bitround=0`、`bitround=-1` 生成不同版本 | 每个版本消除掉不必要的条件分支 |
| **循环体重复+条件推演** | 在循环展开中，通过 `dup v0.4s, w2` 将已知常量广播到向量寄存器，用于批量初始化 | SIMD 加速数组零初始化 |
| **栈上临时向量常量** | `stp q1,q1,[sp,272]; stp q1,q1,[sp,304]` 预计算并缓存循环中用到的向量常量 | 减少重复计算 |
| **分支预测优化** | `.p2align 3,,7` 对齐热路径标签 | I-cache 利用 |
| **swap 循环展开+尾处理** | 基数排序的 cyclic permutation 内循环被展开 2×/4×，剩余尾部用标量路径 | 减少分支和循环开销 |

#### O3 膨胀原因量化分析

| 代码段 | O2 行数 | O3 行数 | 倍数 | 原因 |
|--------|--------|--------|------|------|
| getMaxNum | ~30 | ~60 | 2× | SIMD 向量化 + 尾展开 |
| getNumPos | ~25 | ~25 | 1× | 已最优，O3 未改 |
| radixSort | ~300 | ~1900 | 6.3× | 递归展开 + 版本化 + 循环展开 |
| main | ~100 | ~150 | 1.5× | SIMD 向量化累加循环 |
| **总计** | **481** | **2186** | **4.5×** | |

### 2.4 核心性能关键：整数除模优化的指令序列

O0 中 `v % 16` 的三条指令：
```
sdiv w2, w0, w1    // 有符号除法 (20 cycle+)
mul  w1, w2, w1    // 商 × 除数
sub  w1, w0, w1    // 被除数 - (商×除数)
```

O2/O3 中的等效代码（对于正数 n，等价的 `n % 16`）：
```
// 正数 n % 16: 直接用 and 即可
and w0, w0, 15

// 通用 (处理负数): negs + and + csneg
negs w1, w0      // w1 = -n
and  w0, w0, 15  // n & 15 (正数余数)
and  w1, w1, 15  // (-n) & 15
csneg w0, w0, w1, mi  // 根据正负选择
```

对 `n / 16` 的优化同理：`sdiv` → `asr w0,w0,4`（算术右移 4 位，对正数等价于除 16，对负数加偏置）。

---

## 3. 达到各优化水平所需 Pass 管线

### 3.1 本类新涉及的优化技术

相对于 01_mm 类，03_sort 引入以下新的关键优化：

| 优化技术 | 对应场景 | 重要性 |
|----------|----------|--------|
| **整数除模展开为位运算** | base=16 是 2 的幂，`/16` → `asr`, `%16` → `and` | **极高** — 消除最耗时的 sdiv 指令 |
| **递归专业化/部分展开** | bitround 在调用点已知且从 -1 到 9 固定变化 | **极高** — 消除 11 层递归的 call/ret 帧开销 |
| **csel 条件选择** | `if (a > b) ret = a` → `csel` 无分支 | 中等 — 消除分支预测失败 |
| **msub 取模** | 非 2 幂除数时用 `msub` 代替 `sdiv+mul-sub` | 中等 |
| **dup+stp 批量初始化** | 将已知常数广播到向量寄存器做批量拷贝 | 中等 |

### 3.2 Pass 管线详解

#### 第一阶段：O0 → O2

```
# === 除模优化（SysY 前端或 IR 层必须实现！）===
# 关键：在 LLVM IR 中识别 divisor 是 2 的幂，转为 lshr/and
-lower-switch               # switch 转分支（base=16 可能产生跳转表）
-instcombine                 # 这里触发: sdiv 16 → ashr 4; srem 16 → and 15
                             # LLVM AST: srem (sext i32), 16 → 触发 InstCombine
                             # 需要在 TargetTransformInfo 中设置 isLegalDivRem 返回 false
                             # 让 LegalizeDAG 把它 lower 为 asr/and 序列

# === 标准标量优化（同 01_mm）===
-mem2reg                     # alloca → SSA
-indvars                     # 归纳变量简化
-licm                        # 循环不变量外提
-simplifycfg                 # 合并基本块
-early-cse -gvn              # 值编号/CSE
-correlated-propagation      # 条件传播
-loop-rotate                 # 循环旋转为 do-while

# === 指令选择优化 ===
-instcombine                 # msub 合成: mul+sub 为 msub
                             # csel 合成: cmp+branch+mov → csel
                             # 需要后端 support
```

#### 第二阶段：O2 → O3

```
# === 递归展开（核心新增！）===
# 将固定深度的尾递归展开为迭代或部分展开
-tailcallelim               # 尾调用消除（radixSort 自调用不是尾递归，无用）
-inline                      # 需要非常高的 inline 阈值
                             # 但 radixSort 太大（~300 行IR），正常不会内联
                             # O3 通过函数版本化（function versioning）实现
                             # 不是 inline，而是生成多个 specialized 函数体副本

# 实现方式：需要自定义 pass 或使用 MLIR 的 Affine 方言
# 在 LLVM 中可通过:
#   1. ArgumentPromotion 提升常量为直接值
#   2. IPSCCP 跨函数常量传播
#   3. LoopUnroll 展开 radixSort 中的外层 bitround 循环

-ipsccp                      # 跨过程常量传播
                             # main→radixSort(9, a, 0, n) 中的 9 是常量
                             # 传播到 radixSort 内部：已知 bitround=9
                             # 但递归调用 radixSort(bitround-1,...) 不是常量
                             # 所以只能部分受益

-argpromotion                # 将指针参数提升为值参数
                             # head/tail/cnt 数组的地址提升后可做 SROA

# === SIMD 向量化 ===
-loop-vectorize               # getMaxNum 的 max-finding 循环
                              # 产出: smax v0.4s → smaxv s0
-slp-vectorizer               # 局部 SIMD 归约

# === 循环展开 ===
-loop-unroll                  # 内层 swap 循环按 2-4 展开
```

### 3.3 本类最关键的专属 Pass：整数除模优化

这是 **03_sort 类独有的杀手优化**，不同于 01_mm（纯数组操作无除模）。

```
在编译器前端或 IR 层必须实现：

// SysY 中: num / base, num % base, 其中 base=16=2^4
// 必须将其识别为:

// 正数除法转为右移
if (divisor is power of 2) {
    if (signed) {
        // 有符号: (n + bias) >> shift
        // 其中 bias = (n<0 ? divisor-1 : 0)
        tmp = n + ((n >> 31) & (divisor - 1));
        result = tmp >> log2(divisor);
    } else {
        result = n >> log2(divisor);
    }
}

// 正数取模转为按位与
if (divisor is power of 2) {
    // 有符号: n & (divisor-1) 或 csneg 序列
    result = n & (divisor - 1);  // 对正数
    // 通用: negs + and + csneg
}
```

**实现位置**：
1. **前端**：在 AST → IR 翻译时，若 divisor 是 2的幂常量，直接生成 `ashr` 和 `and` IR 指令
2. **或在 LLVM InstCombine**：添加 pattern 匹配 `sdiv X, C` where C is power of 2
3. **或在 CodeGenPrepare**：在 lowering 阶段处理 AArch64 目标

推荐在**前端**实现，因为：
- SysY 编译器知道 divisor 值（编译时常量）
- 避免依赖 LLVM InstCombine 版本差异
- 可同时处理 `% base` → `and` 的语义转换

### 3.4 Pass 对应速查表

| 汇编现象 | LLVM/前端 Pass | 实现方式 |
|----------|----------------|----------|
| `asr #4` 代替 sdiv | 前端 IR 翻译 或 InstCombine | `visitSDiv(BinaryOperator)` 检测 power-of-2 |
| `and #15` 代替 srem | 前端 IR 翻译 或 InstCombine | 见上 |
| `negs+and+csneg` 负模 | DAGCombine (AArch64后端) | `PerformSREMCombine` |
| `csel` 替代 if-else | 后端 if-conversion 或 instcombine | `AArch64TargetLowering::LowerSELECT` |
| `msub` 取模 | InstCombine → ISel | `AArch64DAGToDAGISel::tryMLAV64LaneV128` |
| `smax v0.4s` 向量化 | LoopVectorize | `LVL::vectorizeMemoryInstruction` |
| `smaxv s0` 水平归约 | SLPVectorizer | `BoUpSLP::vectorizeTree` |
| `dup v0.4s, w2` 广播 | LoopVectorize + 前端分析 | 循环内不变量 `A[i][k]` 的值不变 |
| 递归专业化 | - | 需要自研 pass 或 MLIR Affine lowering |

### 3.5 注意：递归优化的局限性

O3 虽然做了大量专业化，但 **radixSort 的内部递归并未完全消除**（仍可见 `bl _Z9radixSortiPiii` 调用）。gcc 在此处的处理是：
1. 将 bitround=9 的第一次调用版本化（外层循环展开 16 次）
2. 对 bitround≤8 的子调用回归到普通的递归逻辑
3. 这种"部分展开"策略在代码体积和性能间取得平衡

如果要在 SysY 编译器中实现更好的递归优化，可以使用：
- **MLIR Affine 方言**：将递归改写为 `affine.for` 嵌套循环
- **自定义尾递归改写 pass**：识别 `radixSort(bitround-1,a,head[i],tail[i])` 的尾递归模式，转为迭代+栈管理

---

## 4. 三个样例的一致性

03_sort1、03_sort2、03_sort3 的 `.sy` 源码完全一致，差异仅在于 `.in` 输入文件。生成的 `.cpp` 相同，`.s` 汇编仅在 `.file` 指令行不同，指令序列完全一致。

---

## 5. 与 01_mm 的累计对比

| 维度 | 01_mm (矩阵乘法) | 03_sort (基数排序) |
|------|------------------|---------------------|
| 核心循环类型 | 三重嵌套 while | 递归 + 双层 while + 循环内嵌套 while |
| O0→O2 最大收益来源 | mem2reg（栈→寄存器） | **除模转位运算**（sdiv→asr+and）+ mem2reg |
| O2→O3 最大收益来源 | SIMD 向量化（NEON 128bit） | **递归专业化** + SIMD max-finding + 内联 getNumPos |
| 代码膨胀 | 1.5× | **4.5×**（递归展开的代价） |
| 专属关键技术 | - | 除模位运算、递归版本化、csel 分支消除 |
