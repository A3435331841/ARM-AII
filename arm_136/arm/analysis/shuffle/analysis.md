# 第 18 类：shuffle — 哈希表 (链地址法)

## 特征
自定义链式哈希表：`insert(k,v)` 链地址 + 版本化管理，`reduce(k)` 遍历链表求和。hashmod 运行时输入。

## 关键优化
| 优化 | 说明 |
|------|------|
| `k % hashmod` 运行时除数 | **无法 magic multiply**，必须 sdiv |
| 链表遍历 | `p = next[p]` 指针链，不可 SIMD |
| `k>100` 条件 | csel 分支消除 |

## Pass
`mem2reg, instcombine(csel), indvars`

**瓶颈**：sdiv 运行时除数（非编译时常量），同 h-5 类。
