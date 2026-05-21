# 第 8 类：h-10 — Float TRSM (三角求解) + 浮点 SIMD

## 1. 源代码特征

```c
trsm_optimized(n, A[N][N], B[N][N]):
  for i←0..n-1:
    for k←0..n-1:  B[i][k] = B[i][k]/A[i][i] + 1     // 对角线除法
    for j←i+1..n-1:
      for k←0..n-1: B[j][k] = B[j][k] - A[j][i]*B[i][k] // 消元

// 5 次重复, 最后对 B 矩阵求和
```

**关键**：全部 float 类型。第一次出现大规模浮点运算。N=1024。

---

## 2. O0 → O2 → O3 汇编差异分析

### 2.1 行数变化（319 / 246 / 403）

| 级别 | 行数 | 说明 |
|------|------|------|
| O0 | 319 | 栈变量 + 逐元素标量 fdiv |
| O2 | 246 (-23%) | 寄存器分配 + 地址预计算 |
| O3 | 403 (+64%) | **NEON SIMD 浮点向量化** |

### 2.2 O0 → O2 优化

| 优化 | 汇编 |
|------|------|
| mem2reg + 寄存器分配 | A/B 指针放入 x-regs |
| `1.0` 常量缓存 | `fmov s3, 1.0e+0` 一次加载 |
| 标量 `fdiv s0,s0,s1` | 每元素单次 fdiv |
| 指针步进 | `add x8, x3, 4096` 行步长 |
| 地址预计算 | `sub w11,w0,#1` 等循环不变量外提 |

### 2.3 O2 → O3：浮点 SIMD 向量化（核心提升）

| 优化 | 汇编 | 效果 |
|------|------|------|
| **4路浮点除法 SIMD** | `ld1r {v1.4s}, [x13]` 广播 A[i][i] | 1 次 load + 4 次计算 → 1/4 时间 |
| **向量 fdiv** | `fdiv v0.4s, v0.4s, v1.4s` | 4路并行浮点除 |
| **向量 fadd** | `fadd v0.4s, v0.4s, v3.4s` | 4路并行加 1.0 |
| **4倍循环展开** | 主循环按 4 展开 | 减少分支 |
| **尾标量处理** | w8, w16, w17 计算剩余 1-3 元素 | 处理非 4 对齐 |
| **预条件检查** | `cmp x7,x1; ccmp x0,x13` | 确认无别名才向量化 |

### 2.4 关键指令

```asm
ld1r {v1.4s}, [x13]       // 将 A[i][i] 广播到 v1 的 4 个 32-bit lane
ldr  q0, [x0]              // 加载 B[i][k..k+3] 的 4 个 float
fdiv v0.4s, v0.4s, v1.4s  // 4 路并行浮点除法
fadd v0.4s, v0.4s, v3.4s  // +1.0
str  q0, [x0], 16          // 存回 + 后增量指针
```

---

## 3. 优化 Pass 管线

### 3.1 核心：浮点循环向量化

```
-loop-vectorize              # 将 i-loop 的内层 k-loop 向量化
                             # 关键配置:
                             #   -force-vector-width=4  (NEON 128bit = 4×f32)
                             #   -enable-cond-stores-vec=false
                             #   -scalable-vectorization=off
                             # 需要 TargetTransformInfo 提供浮点向量化 cost model:
                             #   fdiv v4sf cost = 8-13 cycles vs 4×fdiv ss cost = 40 cycles
```

### 3.2 Pass 管线

```
# === O0 → O2 ===
-mem2reg
-licm                        # A[i][i] 外提为不变量
-indvars                     # 简化循环索引为指针增量
-instcombine                 # fadd + fmov 融合

# === O2 → O3 ===
-loop-vectorize              # k 循环 SIMD 向量化
-loop-unroll                 # 配合向量宽度展开
-slp-vectorizer              # 补充向量化
```

### 3.3 浮点特有优化注意事项

| 问题 | 方案 |
|------|------|
| **浮点除法的向量化** | NEON 的 `fdiv v.4s` 有延迟（~19 cycle），但 4路并行仍远快于标量 |
| **`1/A[i][i]` 预计算** | 可在标量路径上预先 `frecpe` + 牛顿迭代计算倒数，但 gcc 选择直接向量 fdiv |
| **FMA 利用** | `B[j][k] - A[j][i]*B[i][k]` → `fmls v.4s` (fused multiply-sub) 在 O3 的消元循环中使用 |
| **浮点精度** | NEON 的 fdiv 与 VFP 的 fdiv 精度一致（IEEE 754），无精度损失 |
| **非 4 对齐** | 尾循环按 1/2/3 展开标量路径 |

---

## 4. 三个样例的一致性

h-10-01/02/03 源码相同，汇编仅 `.file` 行不同。
