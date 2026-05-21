# 第 6 类：fft — 递归 FFT + 大模数模乘 (mod=998244353)

## 1. 源代码特征

多项式乘法的 NTT (Number Theoretic Transform) 实现，模数 `mod = 998244353`（质数，支持 NTT 的原根 g=5）：

```c
multiply(a,b)   // 递归二元法模乘: a*b mod mod, 复杂度 O(log b)
power(a,b)      // 递归快速幂: a^b mod mod
fft(arr,pos,n,w)// 递归 FFT (Cooley-Tukey):
  1. 分离奇偶到 temp[]       // 需要 memmove 拷贝回 arr
  2. 递归 FFT 两半 (w'=w²)   // 两次递归调用
  3. 蝴蝶操作: arr[i]+=wn*y, arr[i+n/2]-=wn*y (全部 mod mod)
```

核心特征：
- `% mod` (mod=998244353) 使用**乘法逆取模**（smull+asr 58）
- `% 2` → `and #1`, `/2` → `asr #1`
- FFT 递归树深度 O(log n)，n 可到 2M+

---

## 2. O0 → O2 → O3 汇编差异分析

### 2.1 O0 汇编特征（648 行）

| 特征 | 说明 |
|------|------|
| multiply 是独立递归函数 | 每次 `bl _Z8multiplyii`，O(log b) 层递归 |
| `% mod` 用 sdiv | 有符号除法，~20 cycle，而非 magic multiply |
| memmove 独立调用 | `bl _Z7memmove`，数据拷贝 |
| 蝴蝶循环是标量 while | 每次迭代做 `multiply(wn, y)` 调用 |
| power 是独立递归 | 5^(mod-1/d) 需要递归计算 |

### 2.2 O2 汇编特征（1785 行，+175%）

#### 膨胀原因：Multiply 递归部分展开 + 内联

| 优化 | 汇编表现 |
|------|----------|
| **Multiply 递归 peel** | 检查 b/2==0 和 b/2==1 的 base case 被特殊化，直接返回结果而非递归 |
| **`% mod` 乘法逆** | smull x0,w0,w2; asr x0,x0,58; sub; msub | 魔数=0x113551211, 移位=58 |
| **`% 2`, `/2` 位运算化** | `add w,w,w,lsr 31; asr w,w,1` → 算术右移 | 消除 sdiv |
| **memmove 内联** | `ldr/str` 循环直接内联到 fft 体 |
| **`tbz` 奇偶判断** | `tbz x3, 0, .L153` → 零开销位测试 |
| **寄存器分配** | 关键变量进入 callee-saved 寄存器，递归调用间保持 |

### 2.3 O3 汇编特征（3408 行，+91% vs O2，+426% vs O0）

#### 极端膨胀：Multiply 完全递归树展开 + 蝴蝶循环展开

| 优化 | 详解 |
|------|------|
| **Multiply.part.0 版本化** | 编译器生成 multiply 的 partial specialization，跳过 b=0/1 base case，用于已知 b>1 的调用 |
| **多层递归展开** | 从 main 调用处开始，沿着 multiply 调用树展开了 4-6 层递归深度，每个深度生成独立代码块 |
| **蝴蝶循环部分展开** | while(i < n/2) 循环被 2×/4× 展开 |
| **路径专用化** | 对不同的 b 值生成不同代码路径：b=2, b=3, b≥4 分别处理 |
| **条件分支消除** | 递归中的 `if(b%2==1)` 在展开层次被编译时求值 |
| **常量折叠** | 部分 `power()` 调用在编译时求值 |

### 2.4 量化对比

| 指标 | O0 | O2 | O3 |
|------|----|----|-----|
| multiply 一次调用 cost | ~50c (递归sdiv) | ~15c (magic + peel) | ~8c (intra-straightpath) |
| `% mod` 指令 | sdiv+msub | smull+asr 58+msub | 同 O2 |
| FFT 蝴蝶循环 | 3× multiply call | 1-2× multiply call (内联) | ~0.5× (展开共享 wn) |
| 代码膨胀 | 1× | 2.75× | 5.26× |

---

## 3. 达到各优化水平所需 Pass 管线

### 3.1 本类的核心优化：递归部分求值 (RPE)

这是 fft 类**最独特且最具挑战性**的优化。需要编译器具备对递归函数的跨过程编译时求值能力。

#### 技术：递归 Peel + 版本化

```
// 原始: int multiply(a, b) { ... multiply(a, b/2) ... }
// 策略: 对前 K 层递归 peel

// Level 0 (原始): multiply(int a, int b)
// Level 1 (peeled): multiply_level1(a, b) // 已知 b>1
// Level 2 (peeled): multiply_level2(a, b) // 已知 b/2>1
// ...

// 对每个 level, 编译器生成:
// 1. 直接判断 b/2 == 0 或 1 (base cases)
// 2. 对 b/2 > 1 分支生成下一层调用
// 3. 将 b%2 和 `/2` 转为位运算
```

#### 在 LLVM/自研编译器中实现

```cpp
// Pass: RecursivePeeling
// 使用 IPSCCP 传递已知常量 + inline 触发 peel

// Step 1: IPSCCP 传递 multiply 的参数约束
//   main → fft → multiply: 参数 b 来自 runtime w, 无编译时常量
//   但 w = multiply(w, w) → w 的精确值在编译时未知
//   所以 IPSCCP 效果有限

// Step 2: 转为 iterative inlining with depth control
//   对 multiply: 设置 max-inline-depth=6
//   对每层 inline, 生成 const-folded 版本
//   当 b 为变量时, 不能折叠, 但可以 peel base cases

// Step 3: Partial evaluation of division
//   b/2 → 已知 b 为正 (mod 运算保证), 用 asr #1
//   b%2 → and #1 (或 tbz)
```

### 3.2 大模数取模的乘法逆

mod = 998244353 不是 2 的幂，使用 **Magic Number Division**：

```
// 计算 magic = ceil(2^S / mod)
// S 需要满足: 2^S > mod * 2^31 (避免溢出)
// 对于 signed 32-bit: S = 58
// magic = ceil(2^58 / 998244353) = 288613665611201 / 2886136656... 

// 实际汇编:
smull x0, w1, w_magic      // 64-bit 乘
asr   x0, x0, 58           // 右移 S 位 ≈ n / mod
sub   w0, w0, w1, asr 31   // 对负数修正
msub  w0, w0, mod, w1      // result = n - quot * mod
```

**在编译器中实现**：
1. 在 ISelLowering 阶段遇到 `srem X, mod_constant`
2. 查预计算的 magic/shift 表（与 32-bit int 兼容）
3. 生成 `smull + asr + sub + msub` 序列

这是 AArch64 后端的标准功能。若自研，需在 CodeGen 阶段实现 `computeMulByConst`。

### 3.3 Pass 管线

#### O0 → O2

```
# === 递归 Peel (自研 pass) ===
-recursive-peel               # 对 multiply / power / fft 做前 3 层 peel
                              # 生成 base-case-inlined 快速路径
                              # 避免对深递归做完全内联 (代码膨胀过大)

# === 函数内联 ===
-inline                       # memmove 内联到 fft
                              # power 内联到 main (仅调用2次)

# === 标量 + 除法优化 ===
-mem2reg                      # SSA
-instcombine                  # %2 → and; /2 → asr
                              # tbz 奇偶判断由 ISel 处理
-licm                         # fft 蝴蝶循环中的 wn 累乘外提 (部分)
-indvars                      # 归纳变量简化

# === 模约减 ===
-codegenprepare               # % mod → smull+asr 58+msub
```

#### O2 → O3

```
# === 更深递归展开 ===
-recursive-peel               # 展开深度提升到 5-6
                              # 代价: 代码膨胀 3-5×

# === 循环展开 ===
-loop-unroll                  # fft 蝴蝶循环 2-4× 展开
                              # wn = multiply(wn, w) 可共享

# === 函数版本化 ===
-function-versioning          # multiply 生成多个版本:
                              #   full version (处理 b≤1)
                              #   partial version (已知 b>1, 跳过 base case 检查)
                              #   base_only version (b=0 or 1 only)
```

### 3.4 Pass 对应速查表

| 汇编现象 | Pass | 实现 |
|----------|------|------|
| `smull; asr 58; msub` (%mod) | CodeGenPrepare + ISel | 查找 magic divisor table |
| `tbz x3,0` (i%2 检测) | ISel + InstCombine | `srem X,2` → `and+tbz` |
| `add w,w,lsr 31; asr #1` (/2) | InstCombine | `sdiv X,2` → 算术右移 |
| multiply.part.0 版本 | FunctionSpecialization | `-function-specialization` |
| multiply 递归展开 | RecursivePeel (自研) | 或 `-inline` 配高阈值 |
| memmove 内联 | Inline | `-inline-threshold=100` |
| fft 蝴蝶展开 | LoopUnroll | 提取 wn 乘积累加模式 |

---

## 4. 三个样例的一致性

fft0、fft1、fft2 源码相同，汇编仅在 `.file` 行不同。
