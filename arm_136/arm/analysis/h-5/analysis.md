# 第 10 类：h-5 — LU 分解 (kernel_ludcmp) + 运行时除法瓶颈

## 1. 源代码特征

n=1400 固定矩阵的 LU 分解：
```
kernel_ludcmp(n, A[][1400], b[], x[], y[]):
  1. 分解: A[i][j] = (A[i][j] - ΣA[i][k]*A[k][j]) / A[j][j]   (j<i)
            A[i][j] =  A[i][j] - ΣA[i][k]*A[k][j]              (j≥i)
  2. 前代: y[i] = b[i] - ΣA[i][j]*y[j]
  3. 回代: x[i] = (y[i] - ΣA[i][j]*x[j]) / A[i][i]
```

**核心瓶颈**：运行时除法（`/ A[j][j]`）— 除数在运行时才确定，无法用 magic multiply。

---

## 2. O0 → O2 → O3 差异

### 2.1 行数（358 / 273 / 493）

| 优化 | O2 | O3 |
|------|-----|-----|
| mem2reg | | |
| 指针 + 步长 (5600×4) | | |
| `msub` 乘减融合 | | |
| **sdiv 仍存在** | | **(运行时除数)** |
| SIMD inner loop vectorize | - | (O3) |
| 4路展开 + 尾处理 | - | (O3) |

### 2.2 无法优化的除法

```asm
sdiv w2, w2, w1   // w2 = A[i][j]; w1 = A[j][j]
str  w2, [x6, -4] // 除后存回
```

此除法无法用 magic multiply 因为 `A[j][j]` 在编译时未知。只有 AArch64 的硬件 sdiv（~12 cycle）可用。

### 2.3 O3 的 LLM (multi-row loading)

```asm
ldr s0, [x4]          // row k
ldr s4, [x4, 5600]    // row k+1
ldr s3, [x4, 11200]   // row k+2
```

O3 将连续行的数据提前加载，实现软件预取效果。

---

## 3. Pass 管线

```
-mem2reg -licm -indvars       # 标准
-instcombine                   # msub 融合
-loop-unroll                   # O3 展开
-loop-vectorize                # O3 SIMD inner loop (msub chain)

# 无法使用:
#   codegenprepare magic multiply (除数非编译时常量)
#   可考虑: 用 frecpe + Newton 迭代近似 1/A[i][i], 但会损失精度
```

---

## 4. 三样例一致
