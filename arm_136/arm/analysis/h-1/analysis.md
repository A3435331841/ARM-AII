# 第 7 类：h-1 — Collatz 变体 + 尾递归消除

## 1. 源代码特征

```c
fun(n, dep)  // Collatz 变体：
  n%2==0 → fun(n/2, dep+1)        // 所有分支都是尾递归！
  n%2==1 → n*3+1≤lim → fun(...)   // 或 n*4+1≤lim → fun(...)
          → else return 7

main: while(i≤lim) ans = (ans + fun(i,0)) % mod
```

**关键**：`fun` 的所有递归调用都在尾部位置（tail position），可直接转换为迭代。mod=1000000007。

---

## 2. O0 → O2 → O3 汇编差异分析

### 2.1 行数变化（165 / 166 / 159 — 几乎不变）

**Why?** 程序太简单，O0 已经很小，O2 做完了所有优化。O3 无额外收益。

### 2.2 O0 → O2 核心优化

| 优化 | 详解 |
|------|------|
| **尾递归 → 迭代** | `fun` 所有递归调用都在尾部，O2 将其转为 while 循环（无 call/ret 开销） |
| **fun 内联到 main** | main 中 `fun(i,0)` 调用被完全内联，消除函数调用 |
| **`% 1000000007` 乘法逆** | `smull; asr 60; sub; msub`，魔数=0x44b812185, shift=60 |
| **`%2` → `tbz/tbnz`** | `tbz x1,0` / `tbnz x1,0` 直接位测试 |
| **`n*3` 强度削弱** | `add w3,w1,w1,lsl 1` = n + n*2 |
| **`/2` → `asr #1`** | 算术右移 |
| **LANCHOR0** | lim 使用锚点符号 |

### 2.3 O3 无额外变化

159 行 vs O2 的 166 行，略少的代码是因为 O3 进一步融合了分支结构。

---

## 3. 优化 Pass 管线

### 3.1 核心 Pass：尾递归消除 (TRE)

```
# TailRecursionElimination:
# 识别 fun 中所有调用都在 return 后无后续计算
# → 转为 while(1) { if(n==1) return dep; ...; n=new_n; dep++; } 循环

-tailcallelim                # LLVM 的 TRE pass
                             # 要求: 调用在 return 位置, 调用者/被调用者签名匹配
                             # fun(n/2, dep+1) 满足条件

# 或自研:
-custom-tre                  # 扫描所有函数, 标记 tail-call sites
                             # 将 tail call 替换为: 更新参数 + br 到函数入口
```

### 3.2 Pass 管线

```
# === 尾递归消除 (本类关键词) ===
-tailcallelim                 # fun → while 迭代
                              # 需要: n==1 base case 做 break/return

# === 内联 + 标准优化 ===
-inline                       # 内联迭代版 fun 到 main
-mem2reg                      # SSA
-instcombine                  # %2 → and, /2 → asr, *3 → add+lsl
-licm                         # lim 不变量外提
-codegenprepare               # % mod → magic multiply
```

---

## 4. 三个样例的一致性

h-1-01 / h-1-02 / h-1-03 源码相同，汇编仅 `.file` 行不同。
