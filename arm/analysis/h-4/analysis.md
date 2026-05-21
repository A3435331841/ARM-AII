# 第 9 类：h-4 — 多模数链式 max + 循环累加测试

## 1. 源代码特征

```c
max(a,b)     // csel 候选
f(x):        // 三层 max 嵌套 + 三个模数: 1000, 19491001, 998244853
  t1 = max(x, INT_MAX-x)
  t2 = max(t1, 1073741823-t1)
  t3 = max(t2, 536870912-t2)
  return (t3 + t3*3/1000*1001) % 19491001

loop_test(s,t,d):
  for (x=s; x<t; x+=d)
    sum = (sum + f(x) + 1) % 998244853
main: T 组输入对
```

**核心特征**：多个不同的质数模数（19491001, 998244853），每个需要不同的 magic multiply 参数。三层 max 嵌套可用 csel 无条件分支消除。

---

## 2. O0 → O2 → O3 汇编差异分析

### 2.1 行数（207 / 251 / 251 — O2=O3）

| 级别 | 说明 |
|------|------|
| O0 | 栈变量 + sdiv 取模 |
| O2 | mem2reg + csel + 三组 magic multiply |
| O3 | 同 O2（无额外向量化机会） |

### 2.2 关键优化

| 优化 | 汇编 |
|------|------|
| `max` → csel | `cmp w0,w1; csel w0,w0,w1,ge` — 零分支 |
| max 链内联 | 全部 `sub + cmp + csel` 串联 |
| `/1000` ×1001 | `umull + lsr 38 + madd` |
| `% 19491001` | `umull; lsr 53; msub` |
| `% 998244853` | `umull; lsr` + msub |
| `f(x)` 内联 | loop_test 中 f 调用全内联为内层循环体 |
| Loop LICM | 所有魔数/MOD 常量外提到循环入口 |

### 2.3 三个模数的 magic 参数

| 模数 | 魔数 | 移位 | 类型 |
|------|------|------|------|
| 1000 | 0x106219923 | 38 | unsigned (/1000) |
| 19491001 | 0x1b8b26581 | 53 | unsigned (%19491001) |
| 998244853 | 0x89ae15363 | ? | unsigned (%998244853) |

---

## 3. 优化 Pass 管线

```
-inline          # max, f 全部内联
-instcombine     # 识别 cmp+br+mov → csel
-mem2reg         # SSA
-licm            # 常量外提
-codegenprepare  # 多模数 magic multiply 生成
```

**无新 Pass**。Magic multiply 由 CodeGenPrepare 自动处理，csel 由 ISel 处理。

---

## 4. 三个样例一致性

相同。
