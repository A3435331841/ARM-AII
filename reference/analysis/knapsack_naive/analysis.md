# 第 14 类：knapsack_naive — 递归 DP (背包)

## 特征
`knapsack_naive(i,w)` 递归，指数复杂度（无记忆化）。50 个物品。`csel` 用于 `with > without` 判断。

## 关键优化
| 优化 | 说明 |
|------|------|
| 递归无法展开 | 深度/分支运行时决定 |
| csel 替换 if-else | `with_item>without_item` → csel |
| 数组访问强度削弱 | indvars 消除 `*4` 乘法 |

## Pass
`mem2reg, instcombine(csel), indvars`

**无递归优化**：递归路径由输入决定，编译器无法做部分求值。
