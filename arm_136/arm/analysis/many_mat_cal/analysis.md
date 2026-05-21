# 第 15 类：many_mat_cal — 多类型矩阵运算链

## 特征
A/B/C[1024][1024] 矩阵。循环：memset(-1), 加法, 减法, 乘标量, 逐元素乘法。T 为运行时变量。

## 关键优化
| 优化 | 说明 |
|------|------|
| `memset` 替换 | `B[i][j] = -1` 填满 → memset |
| madd 融合 | `C+=A*B[i][j]` → madd |
| 2D 地址预计算 | `i*4096 + j` → `add` 步长 |
| 循环合并 | 连续相同形状的循环可融合 (loop fusion) |

## Pass
`loop-idiom(memset), mem2reg, indvars, licm, loop-fusion`
