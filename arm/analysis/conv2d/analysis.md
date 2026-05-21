# 第 3 类：conv2d — 5×5 卷积 + 非线性 + 行归约

## 1. 源代码特征

```
流水线: init_matrix → init_kernel → conv2d(repeat) → nonlinear → row_reduce → checksum
```

| 函数 | 特征 |
|------|------|
| `get_random()` | LCG 伪随机: state=(state+128)%65535, 循环 state%2048 次 |
| `idx(r,c,n)` | `r*n + c` — 被大量调用，可内联为 `madd` |
| `init_matrix()` | N_eff×N_eff 填充 In，上半随机 %65535，下半填 -1 |
| `init_kernel()` | 5×5 卷积核: K[i] = (i%3)-1 |
| `conv2d()` | **五层循环** (repeat×row×col×kr×kc) + 边界检查 + index 计算 |
| `nonlinear()` | 逐元素: `(v² + 3v - 7) % 97`，**除数为非 2幂** |
| `row_reduce()` | 每行元素减去该行和 |
| `checksum()` | 全元素求和 |

---

## 2. O0 → O2 → O3 汇编差异分析

### 2.1 O0 汇编特征（776 行）

| 特征 | 说明 |
|------|------|
| **完全栈变量** | 所有局部变量全在栈帧 |
| **idx 独立调用** | `bl _Z3idxiii` 每次调用 3 条指令（栈压+bl+ret），即使函数仅 `madd;ret` 2 指令 |
| **%2048 用位运算** | `and w0,w0,2047` + `negs+csneg`（O0 已识别 2 的幂） |
| **%65535 用乘法逆** | O0 已用 `smull+lsr+asr+lsl+sub` 序列（因为 65535 不是 2 的幂），但每次重新计算魔数 |
| **边界检查在循环内** | conv2d 每迭代都做 `if(rr>=0&&rr<N_eff&&cc>=0&&cc<N_eff)` 完整判断 |
| **5 层循环嵌套** | repeat × row × col × kr × kc，栈帧深度 5 层 |

### 2.2 O2 汇编特征（547 行，**代码反而缩小 30%**）

#### 为何 O2 行数比 O0 少？

| 原因 | 说明 |
|------|------|
| **idx 全内联** | `idx(r,c,n)` → `madd w0,w0,w2,w1`，消除所有 call/ret |
| **get_random 合并** | init_matrix 不再调用 get_random，而是在内部合并为内联的 LCG 循环 |
| **全局变量锚点** | state/ans/repeat_factor/N_eff 用 `.LANCHOR0` 锚点，`ldr w0,[x7,4]` 单指令 | 
| **死代码消除** | 未使用的 getMaxNum 类函数不会生成 |

#### 关键优化：

| 优化 | 汇编表现 |
|------|----------|
| **乘法逆取模** | `%97` → `smull x2,w1,w6` (魔数=0x151d2027), `asr x2,x2,35` |
| **`%3` 位运算** | `(i%3)-1` → 前端常量化？O2 直接计算 K[0..24]=[0,-1,1,0,-1,1,...] 的每个值 |
| **madd 合成** | `sum = sum + In[...]*K[...]` → `madd w12,w8,w7,w12` |
| **循环逆置** | while 转为 do-while 计数循环 |
| **LICM** | `N_eff`, `N_eff*N_eff` 提到循环外 |
| **边界检查外提** | conv2d 中边界检查拆分为子条件，采用 `ccmp` 连锁条件 |

### 2.3 O3 汇编特征（783 行，**重新膨胀**）

#### 膨胀原因：conv2d 核心五重循环展开

| 优化 | 详解 |
|------|------|
| **Kernel 循环展开** | 5×5 kernel 内部原本是 `for(kr=0;kr<KSIZE;kr++) for(kc=0;kc<KSIZE;kc++)`，O3 展开为一个包含 25 个可能路径的代码块 |
| **边界 + 内核联合展开** | 每个 kernel 访问位置 (kr,kc) 对应特定的边界情况，O3 将其分为：内核左上角（负 row/col）、内核右上角、内核左下角、内核右下角、内核内部 |
| **条件连锁** | 用 `tbnz w1,#31` (test bit 31，即符号位) 替代 `cmp>0` 来判断边界越界，更高效 |
| **预加载 K** | K 数组的 25 个元素在进入行循环前由 `add x11,x2,100` 预计算结束地址，通过指针增量 `add x2,x2,20` 跨行 |
| **分支版本化** | 对内核最常用路径（内部区域，即 rr/cc 均在范围内）剥离出快捷路径 `.L62`，跳过边界检查 |

#### O3 关键指令：
```
// 快速路径：内核在边界内（无越界）
.L62:  sub w5, w3, #4           // 与 kernel 对齐的偏移
       ldr w6, [x2]             // K[kr][0]
       ldr w5, [x14, w5, sxtw 2] // In[rr][cc]
       madd w7, w5, w6, w7      // sum += In * K

// 边界外区域（不贡献）
.L34:  add x2, x2, 20            // 跳过一行 kernel(5*4bytes)
       add w1, w1, 1
       add w3, w3, w0            // 行偏移加 N_eff
```

### 2.4 量化对比

| 指标 | O0 | O2 | O3 |
|------|----|----|-----|
| 总行数 | 776 | 547 (-30%) | 783 (+43% vs O2) |
| idx 调用次数/元素 | 1× call | 0 (madd 内联) | 0 |
| 取模指令 | sdiv| smull+asr | smull+asr |
| conv2d 内层开销 | ~20 insn/循环 | ~8 insn/循环 | ~4 insn/循环（展开后平摊） |
| K 访问模式 | 间接 (head[i]) | 间接 | 间接但预加载 |
| 边界检查 | 逐次全判断 | ccmp 连锁 | tbnz + 版本化 |

---

## 3. 达到各优化水平所需 Pass 管线

### 3.1 本类新引入的关键优化

| 优化技术 | 适用场景 | 汇编证据 |
|----------|----------|----------|
| **函数内联 (全部小函数)** | idx(3行)、get_random(~20行) | O2: idx 消失，get_random 合并到 init_matrix 体内 |
| **乘法逆取模 (非 2幂)** | `%97`, `%65535` | `smull+asr 35` 魔法数序列 |
| **循环展开 (固定小循环)** | 5×5 固定 kernel | O3: kernel 全展开为 25 路分支 |
| **tbnz 符号位测试** | 负边界判断 | `tbnz w1,#31` |
| **ccmp 连锁条件** | 多维边界检查 | `ccmp w0,w9,4,ge; ccmp w4,0,4,gt` |
| **全局变量锚点** | 多全局变量 | `.LANCHOR0` 单基址多偏移 |

### 3.2 非 2 幂取模的乘法逆算法

这是本类的**核心技术点**。当 divisor 不是 2 的幂时：

```
// n % 97 的编译时等价变换：

// Step 1: 计算 magic = ceil(2^N / 97)，N 足够大保证精度
//   N = 35, magic = ceil(2^35 / 97) = 2027151092 = 0x78D4FDF4

// Step 2: 汇编实现
smull x2, w1, w6    // x2 = n * magic (扩展为 64位)
asr   x2, x2, 35    // x2 = (n * magic) >> 35 ≈ n / 97
sub   w2, w2, w1, asr 31  // 对负数加 1

// Step 3: 结果
result = n - quotient * 97
```

**在 SysY 编译器中的实现**：

第一步需要在**中端 IR 层**或**后端 Lowering**识别 `srem %divisor`，然后：
- 查询预计算的 magic/移位表（LLVM 的 `DivisionByConstantInfo` 类已提供）
- 生成对应的 `mulh`/`smull` + `asr` + `sub` 序列

如果使用 LLVM：
- InstCombine 不会触发这个，因为是后端 lowering 的工作
- `CodeGenPrepare::optimizeDivRem` 在 lowering 阶段展开
- AArch64 后端的 `TargetLowering::BuildSDIV/BuildSREM` 负责生成 magic 序列

如自研后端，需实现：
```cpp
// 在 CodeGen 阶段：
if (isSRem && !isPowerOf2_32(divisor)) {
    auto magic = computeMagicS32(divisor);  // 查表或计算
    // 生成: mulh + asr + sub
}
```

### 3.3 Pass 管线详解

#### 第一阶段：O0 → O2

```
# === 函数内联（核心！）===
-inline                       # 内联 idx (2指令→1 madd)
                              # 内联 get_random 到 init_matrix
                              # 内联 init_kernel 的主体循环（固定 25 次）
                              # 注意：不内联 conv2d（太大，影响 icache）

# === 非 2 幂取模 lowering ===
# 在 AArch64 ISelLowering 中：
#   LowerSDIVREM → BuildSDIV → generateSignedDivisionByConstant
#   产出 smull+asr 序列
-codegenprepare               # 准备除法展开

# === 标准标量优化 ===
-mem2reg                      # 栈变量 → SSA
-indvars                      # 归纳变量简化
-licm                         # N_eff 不变量外提
-loop-rotate                  # 循环旋转
-gvn                          # idx 调用结果可能有重复
-simplifycfg                  # 合并空分支
-correlated-propagation       # 利用 init_matrix 的条件 (r < N_eff/2)

# === 指令选择 ===
-instcombine                  # madd 合成
                              # ccmp 条件连锁在下层 ISel 处理
```

#### 第二阶段：O2 → O3

```
# === Conv2d 核展开 ===
# 5×5 内核循环是编译器已知常数的固定循环
-loop-unroll                  # 完全展开 ks=5 的 kr 循环
                              # -unroll-threshold=500 (需要提高阈值)
                              # 产出: 所有 25 个 kernel 位置的代码

# === 边界检查优化 ===
# 将边界检查提升到 kernel 循环外
-loop-unswitch                # 如果条件不变，外提
                              # 但由于 rr=r+kr-pad 随 kr 变化，不是真不变量
                              # O3 用版本化代替：内部区域 vs 边缘区域

# === 分支预测优化 ===
-branch-prob                  # 标记内部区域路径为热路径 (profile 驱动)
                              # 无 profile 则启发式：内部区域概率更高

# === 尾部循环处理 ===
-loop-unroll                  # 剩余 1-4 个 kernel 元素做尾部展开
```

### 3.4 Pass 对应速查表

| 汇编现象 | Pass | 关键配置 |
|----------|------|----------|
| `madd w0,w0,w2,w1` (内联 idx) | Inline | `-inline-threshold=225` |
| `smull+asr 35` (%97 取模) | CodeGenPrepare + AArch64ISel | 自动触发 |
| `and w0,w0,2047` (%2048) | InstCombine | 2 的幂自动识别 |
| `tbnz w1,#31` (符号测试) | 后端 BranchFolding | 模式匹配 |
| `ccmp ... ccmp` (条件连锁) | 后端 IfConversion | AArch64 专属 |
| `.LANCHOR0` 全局锚点 | 后端 GlobalMerge | 合并同段全局变量 |
| Kernel 25 路展开 | LoopUnroll | 需调高 `-unroll-threshold` |
| `add x2,x2,20` 跨行步进 | IndVarSimplify | 行步长 = KSIZE*4 = 20 |

### 3.5 与 01_mm 卷积的差异

conv2d 的 conv 操作与 01_mm 的矩阵乘法在结构上有相似性（都是嵌套累加），但：
- conv2d 需要**边界检查**（padding），01_mm 不需要
- conv2d 的内核尺寸固定（5×5），01_mm 的 N 可变（运行时确定）
- 因此 conv2d 能做**更激进的编译时常量优化**

---

## 4. 三个样例的一致性

conv2d-1、conv2d-2、conv2d-3 源码相同，汇编仅 `.file` 指令行不同。
