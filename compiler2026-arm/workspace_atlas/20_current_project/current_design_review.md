# 当前设计方案评审

> **更新说明（2026-05-18）：** 本评审写于当前主线仍处在更早阶段时，部分问题判断已经过时。它仍适合作为“为什么要收敛架构”的历史分析，但不再适合作为“当前实现现状”的直接事实来源。
>
> 目前已经发生变化的关键点：
> - `AnalysisManager` 已具备 function-scope cache 与按 key invalidate，不再是“invalidate 为空 / get 每次重算”的状态
> - `pipeline.cpp` 当前对每个 function 复用自己的 `AnalysisManager`
> - `LoopSimplifyPass` 已不再是空壳，能处理同一函数里多个缺失 preheader 的循环
> - `AddressRecurrencePass` 当前已具备**窄实现 + 真实重写**
> - `RMWPromotionPass` 当前已具备**窄实现 + 真实重写**
> - `GVNPass` / `GEPOptimizePass` 当前为了 correctness 收窄为保守实现，而不是文中假定的“强实现候选”
>
> 因此，本文件中对“当前还没有对应 lowering 栈 / analysis invalidation / loop 主线闭环”的批评，应理解为历史背景，不应覆盖当前仓库的真实状态。

评审对象有两个：

1. `../完整编译器设计方案.{md,html}` 里的理论方案
2. 当前 `compiler2026-arm/` 仓库里的真实实现

结论先说：

> **这份设计方案作为“北极星”是强的，作为“当前可执行实施规范”是不完整的。**

它的方向总体正确，但当前实现与设计之间有明显断层；如果不先修正架构收敛方式，就会继续出现“文档很优雅，仓库很分裂”的问题。

## 1. 总体评价

| 维度 | 评价 | 结论 |
|---|---|---|
| 方向正确性 | 高 | 晚拍平、保留循环/数组信息、A53 感知，这些方向是对的 |
| 完整性（作为北极星） | 高 | 该考虑的分析、pass 家族、后端主题基本都被列到了 |
| 完整性（作为当前实施规范） | 低 | 当前代码还没有对应的 lowering 栈、分析失效机制和大部分 pass |
| 优美性 | 中高 | 分层思想是优雅的，但当前版本过宽、过早、过重 |
| 可落地性 | 中低 | 没有把“先做什么、后做什么、哪些先不做”收束到当前工程能力上 |
| 现阶段优化闭合度 | 低 | 关键的 SSA、loop、backend 仍未形成稳定闭环 |

## 2. 这份设计方案最强的地方

### 2.1 它抓对了真正重要的设计方向

正确方向包括：

- 尽量晚拍平控制流
- 不要过早丢数组和循环信息
- 把 pass 做成注册式、可独立演化的单元
- 明确分析依赖和失效关系
- 后端不是“最后顺便做一下”，而是 A53 定制优化的主战场

这些都和旧方案中反复验证出的经验一致。

### 2.2 它知道高分不止靠前端和几个标量 pass

从 `72` 个 pass 的设计看，文档已经意识到：

- 标量 SSA 只是起点
- loop / address / memory / backend 才是真正决定分数的部分

这比很多只会堆 `Mem2Reg + GVN + DCE` 的方案更成熟。

## 3. 它作为当前实施规范的主要问题

## 3.1 文档与代码现状严重不对齐

当前仓库里，以下文件已经直接暴露出“设计声称”和“真实代码”之间的断层：

- `README.md`
- `DEVELOPMENT_PLAN.md`
- `src/analysis/analysis_manager.h`
- `src/opt/pipeline.cpp`
- `src/backend/hardware/ifconv.cpp`
- `src/opt/passes/cf/simplify_cfg.cpp`
- `src/opt/passes/loop/reg_alloc.cpp`
- `src/opt/passes/loop/loop_opt.cpp`

具体表现：

1. `README.md` 列出的很多 lowering / affine / scf / hardware pass 文件，当前根本不存在。
2. `DEVELOPMENT_PLAN.md` 把大量 pass 标成待实现，但没有同步说明哪些设计已被实际推翻、哪些只是暂未落地。
3. `src/analysis/analysis_manager.h` 中 `invalidate()` 为空，`get()` 每次重算，本质上还不是设计文档声称的分析缓存系统。
4. `src/opt/pipeline.cpp` 每个 pass 都新建一个 `AnalysisManager`，意味着“requires / invalidates” 的设计目前几乎没有真正发挥作用。

这类断层如果不先修，会导致后续继续“按不存在的架构写计划”。

## 3.2 六层 Dialect 设计对当前阶段过宽

理论方案里是：

```text
AST -> HIR -> Loop -> Affine -> SCF -> CF -> LIR
```

问题不在于这个方向错，而在于**当前仓库没有足够稳定的中间形态去承接它**。

现实情况是：

- 当前 `hir` 已经更接近平坦 CFG 风格的三地址 IR
- `loop_ir.h` 只是元数据草图，不是真正独立 IR 层
- `lowering/` 目录目前并不存在

因此如果现在强推完整 6 层，只会先产生：

- 更多占位文件
- 更多 README 与实现错位
- 更多“设计上已经有了，但代码还没有”的债务

## 3.3 72 个 Pass 作为“当前计划”太大

72 个 pass 作为长期北极星没问题，但作为当前 `compiler2026-arm` 的直接工程计划，会带来两个坏处：

1. 团队会误把“列了出来”当“路径已清楚”
2. 容易跳过关键基础设施，直接补孤立 pass

旧方案已经证明：

- 高分不是把 pass 名单写满
- 而是把少数高收益链条闭合起来

当前最该闭合的链条不是 72 个 pass，而是：

- analysis substrate
- SSA / phi / CFG cleanup
- loop canonicalization
- linear GEP / zero-fill / helper inline
- A53 backend closure

## 3.4 关键基础设施目前还不够“优雅”

### `src/analysis/analysis_manager.h`

问题：

- `invalidate()` 为空
- `get()` 每次重建分析
- 没有真正利用 `requires / invalidates`

这意味着当前 pass 架构**形式上像现代系统，实质上还是“每个 pass 自己算自己的”**。

### `src/opt/passes/loop/loop_opt.cpp`

问题：

- `findNaturalLoops()` 直接依赖基本块序号近似后向边
- `LoopUnrollPass` 基本还是框架
- `LoopIdiomPass` 只覆盖很窄的模式

这说明 loop 层目前还远没到可以承接“大规模 loop dialect 设计”的程度。

### `src/opt/passes/loop/reg_alloc.cpp`

问题：

- 它不是真正 machine 层寄存器分配
- 区间与寄存器占用处理也还很粗

这意味着当前“寄存器分配”还在错误层次上发生。

### `src/backend/hardware/ifconv.cpp`

问题：

- 目前是字符串级框架占位，不是可用的 machine if-conversion

这再次说明：后端 A53 优化还没有形成实际闭环。

## 3.5 当前设计对“该先做什么”仍不够克制

看完整设计方案，很容易得到一种错觉：

> “只要继续补 Affine / SCF / Vectorize / Prefetch / BlockLayout / SWPipeline，就会越来越接近高分。”

但从旧方案证据看，当前真正优先级更高的是：

1. SSA / CFG / loop canonicalization 稳定
2. 地址递推、zero-fill、helper inline、局部 const table
3. A53 后端闭合：`madd/msub`、寻址模式、`ldp/stp`、`csel/tbz`、真实 RA

也就是说，**大系统不是错，时机错了。**

## 4. 优化效果是否到位

结论：**还远不到位。**

理由不是“pass 数不够”，而是**高价值层级没有闭合**。

### 4.1 从代码实现角度看

当前已经有：

- 前端
- HIR builder
- 一批 O1 pass 骨架
- 直接 AArch64 codegen
- peephole

但仍缺：

- 真正有效的 analysis invalidation
- 稳定 loop canonical pipeline
- 与 backend 紧耦合的 machine-level 优化层
- 可验证的 A53 后端收口

### 4.2 从旧证据反推

旧目录里最稳定的收益，不是来自“更多 IR 层”，而是来自：

- 地址递推
- zero-fill / memset
- helper inline
- bit idiom
- `madd/msub`
- 后端寄存器与访存闭合

当前方案对这些主题是“知道它们重要”，但当前仓库还没有把它们组织成清晰实现路径。

## 5. 我建议的修改方向

## 5.1 把“理论北极星”和“当前执行规范”拆开

建议以后保留两类文档：

1. **North Star**
   - 继续允许包含 6 层 Dialect、72 pass、完整后端理想形态
2. **Delivery Spec**
   - 只描述当前 1-2 个阶段内真正要做的层次和文件

现在的问题是这两层混在一起了。

## 5.2 把当前架构收敛为 4 层

建议当前阶段先收敛成：

```text
AST -> Structured HIR -> CF-SSA IR -> Machine IR -> ASM
```

其中：

- `Loop/Affine/SCF` 先作为 analysis / metadata / rewrite 能力存在
- 只有在 loop canonicalization 稳定后，再决定是否拆成独立 IR 层

这样既保留方向，也减少落地债务。

## 5.3 先把基础设施做实，再继续加 pass

当前新增 pass 的前提，应该变成：

1. `AnalysisManager` 真正缓存与失效
2. `pipeline` 真正按同一分析上下文运行
3. `IRVerifier` 能做基本检查
4. `README/DEVELOPMENT_PLAN` 和真实文件同步

## 5.4 把 backend 从“文本后处理”升级到真正 machine closure

当前后端最需要的不是继续写字符串优化，而是：

- 明确 machine IR 形式
- machine 级 RA
- machine 级 if-conversion
- A53 post-RA scheduling
- address mode / pair load-store / block layout

只有这样，A53 感知优化才不是纸面词汇。

## 6. 最终评价

### 好消息

- 这份设计方案的方向很强
- 它知道真正高分需要什么
- 它不是简单的“LLVM pass 名单复制”

### 坏消息

- 当前代码离这份方案还很远
- 现在最大的问题不是“缺一个 pass”，而是“实现路径没有收束”

### 结论

> **当前设计方案值得保留，但必须从“终极蓝图”改造成“分阶段可交付蓝图”。**

如果不做这个收敛，继续往现有仓库里堆 pass，最终会重复旧方案的问题：

- 文档越写越完整
- 代码越做越分裂
- 真正高分所需的闭环依旧没有形成
