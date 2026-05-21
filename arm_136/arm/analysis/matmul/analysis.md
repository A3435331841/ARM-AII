# 第 16 类：matmul — 1000×1000 矩阵转置+乘法

## 特征
固定 1000×1000 int 矩阵。操作：`B=A^T`（转置），`C+=A*B`（乘法+累加），`C%=1000`。3 重循环。

## 关键优化
| 优化 | 说明 |
|------|------|
| 转置循环 | `B[i][j]=A[j][i]` → 地址交错，cache 敏感 |
| 三重内积 | `C+=A[i][k]*B[k][j]` → madd 融合 |
| `%1000` magic multiply | 非幂2 |
| SIMD 向量化 (O3) | 4路 madd |

## Pass
`loop-vectorize(SIMD madd), mem2reg, indvars, codegenprepare, loop-interchange`
