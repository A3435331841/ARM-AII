# 第 20 类：transpose — 原地矩阵转置 + 尾处理

## 特征
`matrix[20000000]` 一维存二维，`transpose(n, m, rowsize)` 原地转置（仅处理下三角）。len 次调用不同 rowsize。

## 关键优化
| 优化 | 说明 |
|------|------|
| `i*rowsize + j` 地址计算 | 可在每次 transpose 调用时用 madd |
| `if(i<j) continue` → 循环 peel | 剥离无操作区域 |
| `i%4==0` → tbz | 位测试 |
| ans 累加 | `ans+i*i*matrix[i]` → madd |

## Pass
`mem2reg, instcombine, indvars, loop-peel`
