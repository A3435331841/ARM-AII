# 第 17 类：optimization_scheduling — 依赖/非依赖循环对比

## 特征
两个 similar loops：`dependent_computation`（循环携带依赖 a→b→c→d→a）和 `independent_computation`（无依赖，可并行化）。

## 关键优化
| 优化 | 说明 |
|------|------|
| Dependent loop | 无法向量化（循环携带 RAW 依赖） |
| Independent loop | **O3 可并行化/向量化** — 4 路并行计算 a_new,b_new,c_new,d_new |
| Strength reduction | `a+b` → add |

## Pass 差异
- dependent: `mem2reg` only（无法向量化）
- independent: `loop-vectorize, slp-vectorizer`

**核心洞察**：编译器需要 LoopDependenceAnalysis 区分两种循环。
