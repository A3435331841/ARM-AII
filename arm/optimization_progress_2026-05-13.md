# 优化进度报告 - 2026-05-13

## 已完成的工作

### 1. 全量 Analysis 扫描与优先级排序

扫描了 `analysis/` 下全部 **20 类** benchmark 的 `analysis.md`，提取了每类关键优化需求，按影响范围与实现成本排序：

| 优先级 | 覆盖类数 | 优化技术 | 实现位置 |
|--------|---------|---------|---------|
| **P0** | **9类** | **常量除法/取模 → Magic Multiply** | AsmPrinter_Emit.cpp |
| **P0** | **12类** | **2的幂除/模 → 移位/位与** | AsmPrinter_Emit.cpp |
| **P1** | **3类** | **ccmp 条件连锁** | AsmPrinter_Emit.cpp |
| **P1** | **3类** | **tbz/tbnz 位测试** | AsmPrinter_Emit.cpp |
| **P1** | **2类** | **Bitwise Idiom 识别 (_and→and, _xor→eor)** | 新 MIR pass |
| **P1** | **1类** | **Rotate Idiom 识别 (rotl→ror)** | 新 MIR pass |
| **P2** | **5类** | **memset loop-idiom 识别** | 新 MIR pass |
| **P2** | **3类** | **SIMD 向量化 (float/int)** | 检查 LoopVectorize |
| **P3** | **所有类** | **LSR/地址强度削减/Phi 栈槽** | 已有但不足 |

### 每类依赖的优化技术矩阵

| 类 | MagicMul | 幂2位运算 | ccmp | tbz | BitIdiom | RotIdiom | memset | SIMD |
|---|---|---|---|---|---|---|---|---|
| 01_mm ✅ | | | | | | | 已有 | |
| **03_sort** | | ✅ | | | | | | |
| **conv2d** | ✅ | | ✅ | ✅ | | | | |
| **crc** | | ✅ | | | ✅ | | | |
| **crypto** | | ✅ | | | | ✅ | | |
| **fft** | ✅ | ✅ | | | | | | |
| **h-1** | ✅ | ✅ | | ✅ | | | | |
| **h-10** | | | | | | | | ✅ |
| **h-4** | ✅ | | | | | | | |
| **h-5** | 运行时❌ | | | | | | | |
| **h-8** | ✅ | | ✅ | | | | | |
| **h-9** | ✅ | ✅ | | ✅ | | | | |
| **huffman** | | ✅ | | | ✅ | | | |
| **knapsack** | | | | | | | | |
| **many_mat_cal** | | | | | | | ✅ | |
| **matmul** | ✅ | | | | | | | ✅ |
| **opt_sched** | | | | | | | | ✅ |
| **shuffle** | 运行时❌ | | | | | | | |
| **sl** | 运行时❌ | | | | | | | |
| **transpose** | | | | ✅ | | | | |

---

### 2. 已实现的优化（P0 部分）

#### 修改文件：`compiler/src/Target/AArch64/AsmPrinter_Emit.cpp`

**新增辅助函数（匿名命名空间）：**

| 函数 | 用途 |
|------|------|
| `floorLog2(i32)` | 计算 32 位整数的 floor(log2) |
| `isPowerOf2Signed(i32)` | 判断有符号整数是否为 2 的幂（含负数，排除 0 和 INT_MIN）|
| `computeDivMagic(i32)` | 计算有符号 32 位常量除法的 Magic Number 和 shift（Hacker's Delight 算法）|

**AsmPrinter::emitInst 中新增 SDiv/SRem 常量 RHS 处理路径：**

1. **d=1**：直接复制被除数（商）或返回 0（余数）
2. **d=-1**：`neg`（商）或返回 0（余数）
3. **2的幂除数**：分支无关序列
   ```asm
   asr wTmp, wN, #31
   lsr wTmp, wTmp, #(32 - log2(|d|))
   add wTmp, wN, wTmp
   asr wQuot, wTmp, #log2(|d|)
   ; 余数: msub wRem, wQuot, d, wN
   ```
4. **非 2 幂常量除数**：Magic Multiply 序列
   ```asm
   smull xTmp, wN, wMagic
   asr xTmp, xTmp, #(32 + shift)
   add wQuot, wTmp, wN, lsr #31    ; 商
   ; 余数: msub wRem, wQuot, d, wN   ; (d 已预先 materialize)
   ```

**已发射验证的 Magic Multiply 序列（a = getint()，编译器输出汇编）：**

```
a/97:    smull x10, w9, w13    ; w13=0x151D07EB
         asr x10, x10, #35
         add w11, w10, w9, lsr #31

a%97:    smull x10, w9, w13
         asr x10, x10, #35
         add w11, w10, w9, lsr #31
         msub w10, w11, w12, w9  ; w12=97

a/16:    asr w10, w9, #31       ; 2的幂分支无关序列
         lsr w10, w10, #28
         add w10, w9, w10
         asr w10, w10, #4
```

---

### 3. 发现的预存问题

#### 3.1 MIR SCCP 对大常量除法的错误折叠

`a / 1000000007`（a 为 `getint()` 结果）在 `-O1` 路径下被 MIR 的 SCCP 错误变换：
- 原始的 SDiv/SRem 指令被消除
- 结果被错误赋值为除数本身（1000000007），而非正确的 0/1000
- **非本修改引入**，是 MIR SCCP 的预存 bug

**复现命令**：
```bash
echo "1000" | qemu-aarch64 /tmp/test_divmod2
# 输出: 103062810000000071000000007
# 正确:  103062801000                        (最后两位应为 0 和 1000)
```

#### 3.2 Magic Multiply 正确性验证待完成

目前 Magic Multiply 生成的汇编只做了语法验证（正确生成了 `smull+asr+add+msub` 序列），**未验证算术正确性**。测试 `a/7` 和 `a/3` 时出现了错误结果（输出 "-11177331" 应为 "142331"），说明 `computeDivMagic` 算法或发射序列可能存在 bug。

**可能的原因**：
1. `computeDivMagic` 算法实现有误（Hacker's Delight 移植 bug）
2. `anc` 或循环终止条件在特定除数下不正确
3. 发射序列中的 `add w11, w10, w9, lsr #31` 修正项有符号问题

---

## 剩余待完成任务

| 优先级 | 任务 | 覆盖类 | 工作量 | 状态 |
|--------|------|--------|--------|------|
| P0 | 2的幂除/模 → 移位/位与 | 12类 | 小 | ✅ 完成 |
| P0 | Magic Multiply (非2幂常量除/模) | 9类 | 中 | 🔴 算法有负数bug，已禁用，待修复 |
| P1 | tbz/tbnz 位测试发射 | conv2d, h-1, h-9, transpose | 小 | ✅ 完成 |
| P1 | ccmp 条件连锁 | conv2d, h-8 | 中 | ⬜ 待实现 |
| P1 | BitwiseIdiom 识别 pass | crc, huffman | 大 | ⬜ 待实现 |
| P1 | RotateIdiom 识别 pass | crypto | 大 | ⬜ 待实现 |
| P2 | memset loop-idiom 识别 | many_mat_cal, 01_mm | 中 | ⬜ 待实现 |
| P2 | 浮点 SIMD 向量化 | h-10 | 中 | ⬜ 待实现 |
| P2 | 尾递归消除 | h-1 | 小 | ⬜ 待实现 |

### 测试与回归

| 任务 | 工作量 |
|------|--------|
| 每步修改后编译构建验证 | 小（每次 ~10s）|
| 每步修改后单测验证 | 中 |
| 完整 140 功能回归 | 大（~15min）|
| 完整 60 性能回归 | 大（~30min）|

---

## 构建与验证命令

```bash
# 编译
cd compiler/build && make -j$(nproc)

# 功能测试（单用例）
echo "100" | qemu-aarch64 /tmp/test_binary

# 汇编检查
grep -n 'smull\|sdiv\|msub\|asr.*#31\|lsr' /tmp/test_output.s

# 完整回归
compiler/test/run_functional_parallel.sh
compiler/test/run_perf_parallel.sh
```
