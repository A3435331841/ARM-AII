# 第 4 类：crc — 手工 bitwise 实现的 CRC32

## 1. 源代码特征

```c
// 核心：用 32 次循环手工实现 & 和 ^
int _and(int a, int b) {  // 循环32次: 逐位提取,逐位AND,累加到result
    while (len) { bit_a=a%2; bit_b=b%2; a=a/2; b=b/2;
        if (bit_a==1 && bit_b==1) result += power;
        power*=2; len--; }}
int _xor(int a, int b) {  // 同上, 不同条件: bit_a != bit_b
    ... }
int rotr8(int x) { return x/256; }  // 实际上是算术右移8位

// CRC32: 对每个输入字节做查表
int crc32(int crc, int p[], int len) {
    index = _xor(_and(crc, 255), p[i]);
    crc   = _xor(rotr8(crc), crc32table[index]); }

// main: while(n) 调用 crc32, n 递减
```

**关键**：`_and`/`_xor` 用 32 次循环实现，语义等价于 `a & b` 和 `a ^ b`。这是竞赛测试编译器能否识别 bitwise idiom 的典型用例。crc32table 预先用 256 次循环初始化。

---

## 2. O0 → O2 → O3 汇编差异分析

### 2.1 O0 汇编特征（300 行）

| 特征 | 说明 |
|------|------|
| `a%2` → `sdiv` + 取模序列 | 超慢：有符号除法 ~20 cycle |
| `a/2` → `sdiv` | 同上有符号除法 |
| `power*2` → `lsl` | NA，O0 保持循环 |
| `rotr8` → 调用 `ldr+negs+and+csneg+asr` | O0 独立函数未内联 |
| `_and(255,crc)` → 32次循环 + 每步 sdiv | **极其耗时** |

### 2.2 O2 汇编特征（261 行，-13%）

| 优化 | 汇编表现 | 效果 |
|------|----------|------|
| `a%2` → `and w3,w2,1 + csneg` | 位运算代替除法（但需处理负数符号） | ~15 cycle → ~2 cycle |
| `a/2` → `add + lsr 31 + asr #1` | 算术右移（正确处理符号） | ~20 cycle → ~2 cycle |
| `power*2` → `lsl w10,w10,1` | 直接移位 | O0 也是 lsl |
| `rotr8` 内联 | `add w1,w0,255; csel; asr w1,w1,8` | 消除 call |
| `bit_a==1 && bit_b==1` → `ccmp+ccmp+csel` | 条件连锁，无分支 | 消除 if 跳转 |
| **`_and`/`_xor` 仍为 32 次循环** | ⚠️ **未识别为单指令** | 关键瓶颈未解决 |

### 2.3 O3 汇编特征（278 行，+6.5%）

| 优化 | 汇编表现 |
|------|----------|
| 循环展开 (`_and`/`_xor`) | 32 次循环展开为 4×8 或类似分组 |
| 指令调度 | 较 O2 更好交错 ALU/LDR 指令 |
| **仍然未识别 pattern** | `_and`/`_xor` 依旧以循环形式存在 |
| main 中 crc32 循环被旋转 | `while(n--)` 转为 `do-while` 并 LICM |

### 2.4 性能瓶颈量化

每字节的 CRC 计算中，`_and` 和 `_xor` 各 32 次遍历：

| 操作 | O0 (每 bit) | O2 (每 bit) | 理想 (单指令) |
|------|------------|-------------|--------------|
| a%2 (bit extract) | sdiv (~20c) | and+csneg (~2c) | - |
| a/2 (shift) | sdiv (~20c) | asr (~1c) | - |
| power*2 | lsl (~1c) | lsl (~1c) | - |
| **总计每 bit** | ~45c | ~8c | **全函数 1c** |
| **每字节 CRC** | 32×45×3 = 4320c | 32×8×3 = 768c | **~5c (and+eor+table)** |
| **加速比 vs 理想** | - | - | **O2 仍差 150×** |

---

## 3. 达到各优化水平所需 Pass 管线

### 3.1 本类的核心问题：Bitwise Idiom 识别

**gcc 未做到**。这是区分编译器水平的关键 pass。需要在 IR 层实现一个 **Bitwise Idiom Recognition Pass**。

#### 识别目标
```c
// 模式1: 逐位 AND
while (len--) {
    if ((a%2) && (b%2)) result += power;
    a/=2; b/=2; power*=2;
}
// 等价于: result = a & b

// 模式2: 逐位 XOR
while (len--) {
    if ((a%2) != (b%2)) result += power;
    a/=2; b/=2; power*=2;
}
// 等价于: result = a ^ b
```

#### 实现算法

```
Pass: BitwiseIdiomRecognition (运行在 mid-level IR，如 LLVM IR)

对每个函数 f:
  1. 检查是否有单一 BasicBlock 包含循环 (L)
  2. 检查 L 的 trip count 是否为常数 (ScalarEvolution 可分析)
  3. 检查循环体是否包含:
     - a%2 / b%2 的 srem 指令 (bit extract)
     - a/2 / b/2 的 sdiv 指令 (shift)
     - power*2 的 mul 指令
     - result += power 的 add 指令 (有 phi)
     - 条件判断 bit_a, bit_b
  4. 如果以上模式匹配，且 no side effects:
     替换整个函数体为: ret = and(a, b) 或 ret = xor(a, b)
  5. 做死代码消除，删除原循环

LLVM 实现:
  class BitwiseIdiomRecognition : public FunctionPass {
    bool runOnFunction(Function &F) override {
      // 1. 定位候选 BasicBlock
      LoopInfo &LI = getAnalysis<LoopInfoWrapperPass>().getLoopInfo();
      ScalarEvolution &SE = getAnalysis<ScalarEvolutionWrapperPass>().getSE();
      for (Loop *L : LI) {
        if (!isCanonicalLoop(*L, SE)) continue;
        unsigned tripCount = SE.getSmallConstantTripCount(L);
        if (tripCount != 32) continue;
        
        // 2. 匹配 bit-extract-and-shift 模式
        if (matchBitwiseAndPattern(*L)) {
          replaceWithBitwiseAnd(L);
          return true;
        }
        if (matchBitwiseXorPattern(*L)) {
          replaceWithBitwiseXor(L);
          return true;
        }
      }
      return false;
    }
  };
```

### 3.2 Pass 管线

#### O0 → O2

```
# === Idiom 识别（最高优先级！）===
-custom-bitwise-idiom         # 识别 _and/_xor 循环，替换为 and/xor 指令
                              # 如果成功，后续 _and/_xor 函数仅剩 1 条 ret 指令

# === 函数内联 ===
-inline                       # 内联 rotr8 (asr#8), _and (and), _xor (eor), crc32 的调用

# === 标准优化 ===
-mem2reg                      # SSA
-instcombine                  # 识别 x%2 → and; x/2 → asr
-indvars                      # 强化
-loop-rotate                  # 旋转
-licm                         # 表格查表地址外提
-gvn                          # 重复表访问消除
```

#### O2 → O3

```
# === 展开剩余的已知 trip-count 循环 ===
-loop-unroll                  # 展开 crc32 的主循环 (while(i<len)→4x unroll)
                              # 展开 main 的 256 次表格初始化循环
-slp-vectorizer               # 若 _and/_xor 被替换，剩下的就是加载+crc32table 表查询
                              # 可做 SLP 合并
```

### 3.3 Pass 对应速查表

| 汇编现象 | Pass | 备注 |
|----------|------|------|
| `and w3,w2,1` (%2 位运算) | InstCombine | 自动 |
| `asr w2,w2,1` (/2 移位) | InstCombine | 自动 |
| `csneg + ccmp` (if-bit逻辑) | 后端 IfConversion | 自动 |
| `add w1,w0,255; csel; asr #8` (rotr8) | Inline + InstCombine | 自动 |
| `smull+asr 35` (%19260817) | CodeGenPrepare | 自动 |
| **`_and`→`and w0,w0,w1`** | **自研 BitwiseIdiom** | **必须实现！** |
| **`_xor`→`eor w0,w0,w1`** | **自研 BitwiseIdiom** | **必须实现！** |

### 3.4 Bitwise Idiom 识别的扩展价值

此 pass 不仅适用于 c01_crc，还能识别以下模式：
- 逐位 OR（`if (bit_a==1 || bit_b==1)`）
- 逐位 NOT（`if (bit_a == 0)`）
- 大整数加法/乘法的逐位模拟
- **对竞争评测中的 hand-crafted 用例极为关键**

建议实现为独立 pass，放在 `-O1` 级别，在 `-inline` 之前运行（以便内联后的指令成为候选）。

---

## 4. 三个样例的一致性

crc1、crc2、crc3 源码相同，汇编仅在 `.file` 行不同。
