# 旧方案可复用知识合集

这份文件只回答一个问题：

> **如果以后不想再回旧目录翻资料，哪些知识应该直接带走？**

## 1. 可以直接进入当前主线待办的内容

### 1.1 样例压力建模方法

应当直接继承：

- `reference/analysis/` 与 `arm_136/arm/analysis/` 这种**按样例家族分类**的方法
- `benchmarks/` 与 `asm-snapshots/` 这种**汇编三分快照 + 分数账本**的方法
- “先看最差 case 再抽结构”的工作顺序

原因：

- 这不是特判，而是定位压力模型
- 它能帮助我们知道当前应该优先做矩阵/地址递推，还是位语义/递归/helper inline

### 1.2 已被多条旧线反复验证的高收益优化主题

这些主题在 `compiler`、`arm_136`、`arm`、冠军作品里都反复出现，应该视为当前 ARM 主线的高优先级：

1. `Mem2Reg / SSA`
2. `phi` 简化与 copy 收敛
3. 地址递推 / 归纳变量简化 / linear GEP reduction
4. zero-fill / memset / 固定轮次填充 idiom
5. helper inlining / 小函数内联
6. block-local scalar simplification / CSE / 常量传播
7. bitwise idiom / rotate / divrem lowering
8. `madd/msub` 融合
9. `csel/tbz/tbnz` 级别分支削减
10. `ldp/stp`、寻址模式、A53 感知后端清理

### 1.3 当前最该保存的“现成经验模板”

#### 来自 `../compiler`

- 只读数组参数基址提升
- local const table staticization
- zero-fill 与 dynamic zero-fill 家族
- same-bound simple loop fusion
- loop-local RMW accumulator promotion
- helper inline + tail-rec helper inline

这些都已经是**结构型优化模板**，不是抽象口号。

#### 来自 `../T202500000205464-2455`

- `RaiseToFor`
- 结构化 pre-opt 与 flat opt 分段
- ARM 后端 late-legalize / post-increment / phi-aware regalloc 的经验

#### 来自 `../arm`

- `AnalysisManager + PreservedAnalyses`
- `PassBuilder` 的三段式 O1 pipeline 组织
- 默认路径与实验路径隔离

#### 来自 `../资料`

- 规则 PDF、比赛解释文档
- Kunpeng/AArch64 优化阅读材料
- `compiler2026-riscv` 作为“稳定 O1 主线收敛样例”

## 2. 适合吸收，但必须先重写/瘦身的内容

### 2.1 全量多层 IR 体系

`arm` 和 `完整编译器设计方案` 都展示了更大规模的多层 IR 体系。

可以保留的思想：

- 结构化信息尽量晚丢
- 循环和数组信息不要一开始就抹平

必须调整的地方：

- 当前主线不适合直接上 6 层 Dialect + 72 pass
- 更适合先收敛成 `AST -> Structured HIR -> CF-SSA -> Machine IR -> ASM`

### 2.2 向量化 / Polyhedral / 并行化

它们不是没价值，而是当前要满足三个条件后再引入：

1. SSA 与 loop canonicalization 稳定
2. 地址递推与 A53 后端已经闭合
3. benchmark 证明主热点已经不再是标量/地址层

也就是说：

- 向量化是第二阶段增强项
- 不是第一阶段救命项

### 2.3 重量级分析

`MemorySSA`、`DependenceAnalysis`、`BranchProbability`、`BlockFrequency`、`CostModel` 都有价值。

但正确接法是：

- 先把 CFG、DomTree、LoopInfo、UseCount、Alias 的最小闭环做稳
- 再逐步接更重的分析

## 3. 明确不应该再带入当前主线的内容

### 3.1 任何疑似违规或样例身份驱动的逻辑

按用户说明，`arm_136` 有违规行为；按比赛规则，所有这类东西都必须剔除。

因此禁止：

- 用 benchmark 名称判断优化
- 用 helper 函数名硬触发重写
- 用源码路径、文件名、样例编号触发行为

### 3.2 默认路径依赖实验开关

以下做法不应成为当前主线常态：

- `SYCC_*` 环境变量才吃到的关键收益
- `--experimental-*` 才走到的主优化逻辑
- 大文件或复杂文件自动 fallback 到 O0 当默认性能策略

### 3.3 巨型单文件优化工厂

`../compiler/src/opt/pass_manager.cpp` 很有价值，但它同时证明了一件事：

> 继续把所有高收益优化塞进一个超级文件，会让知识和实现一起塌缩。

因此：

- 逻辑可以借
- 文件组织不能借

### 3.4 自制 SMT / 过重实验系统

冠军项目自己已经说明，自制 SMT 性价比不高。

当前主线不应投入：

- 自制 SMT
- 纯实验型自动并行系统
- 没有稳定收益证据的大型“终极”基础设施

## 4. 当前主线应立即吸收的 12 项遗产

按优先级排序：

1. benchmark 家族分类与热点账本
2. 汇编三分快照制度
3. helper inline 的结构判定方法
4. zero-fill / memset 识别
5. local const table staticization
6. linear GEP 地址递推
7. narrow LICM / invariant address hoist
8. `madd/msub` / divrem / rotate / bit idiom lowering
9. `AnalysisManager + PreservedAnalyses` 设计
10. `RaiseToFor` 与 loop canonical guard 识别
11. A53 后端：`ldp/stp`、寻址模式、branch reduction
12. 提交目录与默认路径的严格干净化

## 5. 一句话总结

旧方案真正留下的不是“哪个仓库最强”，而是这三件事：

1. **哪些优化在 ARM Cortex-A53 + SysY2022 上反复证明高收益**
2. **这些优化应该放在哪个层次做**
3. **怎样把它们做成可维护的当前主线，而不是新的历史包袱**
