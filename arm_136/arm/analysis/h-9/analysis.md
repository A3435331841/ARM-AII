# 第 12 类：h-9 — 质因数分解 + 随机数

## 特征
`rand()` LCG (%100000007), `gcd()` 欧几里得, `prime_factors()` while 循环。%10007 取模。

## 关键优化
| 优化 | 说明 |
|------|------|
| LCG 位运算 | `*19980130+23333` → 乘加融合 |
| `% 100000007` magic multiply | 大质数 |
| `n%2` → tbz | 位测试 |
| `n/2` → asr | 移位 |
| `i*i<=n` 强度削弱 | indvars |

## Pass
`instcombine, indvars, codegenprepare`
