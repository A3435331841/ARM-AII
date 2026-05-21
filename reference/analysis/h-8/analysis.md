# 第 11 类：h-8 — Nussinov DP (O(n³))

## 特征
n=1400 的 RNA 二级结构 DP。三重循环 `for(i=n..0) for(j=i+1..n) for(k=i+1..j)`。`% 11` 尾处理（power of 2? No — magic multiply needed）。

## 关键优化
| 优化 | 说明 |
|------|------|
| 三重循环的指针+步长 (5600) | 标准 indvars+licm |
| `table[i][j]%11` → magic multiply | 非幂2取模 |
| 条件合并 | `ccmp` 连锁边界条件 |

## Pass
`mem2reg, indvars, licm, instcombine, codegenprepare(magic%11)`
