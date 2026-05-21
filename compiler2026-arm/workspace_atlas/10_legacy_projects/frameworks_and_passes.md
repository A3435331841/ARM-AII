# 旧方案框架与 Pass 盘点

这份文件按工程逐个拆：

- 项目框架
- 实际 pipeline
- 关键 pass / 分析
- 优点
- 缺点

重点不是“列文件名越多越好”，而是判断这些旧方案到底给当前主线留下了什么。

## 1. `compiler + docs + reference + benchmarks`

### 1.1 工程框架

真实代码主干在 `../compiler/src/`：

```text
Frontend -> HIR Builder -> HIR O1 PassManager -> AArch64 CodeGen
```

这条线的特点不是“分层很多”，而是：

- 前端和 HIR 比较轻
- 优化集中在一个大型 `pass_manager.cpp`
- 后端仍然是相对直接的 AArch64 文本生成

### 1.2 真实 O1 调度顺序

`../compiler/src/opt/pass_manager.cpp` 中的 `runO1` 已经不是简单的几条 pass，而是一条长期演化出来的“实战优化链”。核心阶段大致是：

1. 结构重写
   - bit-loop helper 识别与重写
   - bit-loop fast path 内联
   - self tail recursion 改写
   - tail-rec helper 内联
   - tiny helper 内联
   - local const table staticization
2. SSA / Mem2Reg 家族
   - 只读数组参数基址提升
   - 单块 alloca 提升
   - dominated single-store 提升
   - simple loop-header phi promotion
   - acyclic scalar allocas 提升
   - merge-point phi 插入
   - trivial phi 简化
   - dead phi 消除
3. 标量与 loop 主线
   - block-local 常量折叠
   - 条件分支常量化
   - zero-fill / fixed-trip fill / dynamic zero-fill 识别
   - 同边界简单循环融合
   - 线性 GEP 地址递推
   - loop invariant 计算外提
   - trampoline block 收缩
   - shift/rem/add 组合收敛
   - loop-local RMW accumulator promotion
   - block-local scalar simplification
   - block-local RMW GEP 地址拆分
   - copy chain 清理
   - dead scalar computation 消除
4. 模块级收尾
   - state-step-mod loop rewrite
   - recursive mod-mul helper rewrite

### 1.3 这条线的优点

- **贴着真实热点长出来**：很多优化都不是纸面 pass，而是从 `crypto/crc/transpose/sl/mm/h-5` 等热点中抽出来的结构规律。
- **大量经验已经被样例和汇编证据验证过**：`reference/PHASE_*.md`、`benchmarks/` 保留了非常多中间证据。
- **对当前 ARM 目标最有现实参考价值**：它已经证明“先把 HIR/SSA/地址递推做好，再收 codegen”是能出收益的。

### 1.4 这条线的缺点

- **单文件承载过多优化**：`pass_manager.cpp` 已经演化成超大文件，维护和协作成本很高。
- **设计文档与源码状态长期存在差距**：外层文档常常比真实实现更“乐观”。
- **优化边界混杂**：结构重写、SSA、loop idiom、backend-aware helper rewrite 堆在同一条主线里，不利于后续抽象。

### 1.5 对当前主线的启示

要继承的是：

- 经过样例压力验证的优化顺序
- 记账制度与热点定位方法
- helper inline / local const table / zero-fill / linear GEP 这类高收益通用形态

不要继承的是：

- 继续把所有优化压回一个巨型 `pass_manager.cpp`

## 2. `arm_136/arm`

### 2.1 工程框架

这条线是双路径：

```text
-O0: AST -> 直接 AArch64 后端
-O1: AST rewrite -> CoreIR -> CoreIR passes -> AArch64 backend -> A64 peephole
```

还配了大量：

- `analysis/` 样例家族分析
- `asm-snapshots/` 汇编三分快照
- `docs/summary/` 总结文档

### 2.2 关键 pass / 分析家族

根据 `docs/summary/*.md` 和源码，核心能力包括：

- AST 级：
  - `repeated_reduction`
  - `bit_patterns`（已实现但默认禁用）
  - `tail_recursion`（已实现但默认禁用）
- CoreIR / 中端：
  - `localLoadForwarding`
  - `singleBlockScalarMem2Reg`
  - `globalScalarMem2Reg`
  - `constFold`
  - `IRAlgebraicRewrite`
  - `basicBlockCSE`
  - `dominatorTreeCSE`
  - `mergeLinearBlocks`
  - `simplifyCFG`
  - `dce`
  - `loopInvariantCodeMotion`
  - `inlineSmallFunctions`
  - `applyLoopVectorization`（实验开关）
- 后端 / 后置：
  - CoreIR -> AArch64
  - `a64_peephole`

### 2.3 优点

- **样例家族观察非常细**：矩阵类、位运算类、递归类、stencil 类都被单独拆解。
- **汇编三分快照体系成熟**：`ours / gcc -O2 / gcc -O3` 的并排对比非常适合定位差距。
- **把一些高价值模式先跑通了**：重复归约外提、地址缓存、Phi 保留、部分 NEON 尝试。

### 2.4 缺点

- **按用户说明存在违规问题**：因此不能把它当作可直接继承的主线。
- **实验开关和 fallback 较多**：例如大源码 fallback、beta vectorization 等，真实默认路径边界不够干净。
- **部分高收益点仍停在“已实现但默认关闭”**：说明代价模型和正确性收敛不够。

### 2.5 对当前主线的启示

最应该留下的是：

- 样例分族方法
- 汇编三分快照和差距审计方法
- 对矩阵/地址递推/归约模式的敏感性

最应该丢掉的是：

- 任何靠实验开关或 fallback 勉强维持的默认路径

## 3. `arm/compiler`

### 3.1 工程框架

这是一个更重的分层编译器：

```text
Frontend -> HIR -> MIR -> PassBuilder/AnalysisManager -> AArch64 asm
```

同时还保留了可选的：

- SelectionDAG
- LIR / Machine pipeline
- 多种寄存器分配器
- 并行化与 PGO 开关

### 3.2 关键分析基础设施

从 `PassBuilder.cpp` 与 `AnalysisManager.h` 可见，它认真做了：

- `PreservedAnalyses`
- 选择性 invalidation
- analysis 注册与缓存
- Function / Module analysis 区分

注册的分析包括：

- `DomTree`
- `PostDomTree`
- `LoopInfo`
- `SCEV`
- `AliasAnalysis`
- `Liveness`
- `MemorySSA`
- `LoopNestAnalysis`
- `LiveIntervals`
- `ReachingDefinitions`
- `DependenceAnalysis`
- `BranchProbability`
- `BlockFrequency`
- `GlobalsModRef`
- `CostModel`
- `ProfileInfo`
- `CallGraph`

### 3.3 默认 O1 pipeline

`PassBuilder::addContestO1Pipeline` 把 O1 分成三段：

1. Early Scalar
   - `Mem2Reg`
   - `SimplifyCFG`
   - `InstCombine`
   - `BitwiseIdiom`
   - `RotateIdiom`
   - `SCCP2`
   - `LoadStoreElim`
   - `GVN`
   - `BranchFold`
   - `DCE`
   - `ADCE`
2. Loop / Global
   - `GlobalOpt2`
   - `LoopSimplify2`
   - `IndVarSimplify2`
   - `LICM`
   - `GVN`
   - `LoadStoreElim`
   - `PolyhedralTile`
   - `LoopUnroll`
3. Late Scalar / Vector
   - `IPSCCP`
   - `DeadArgElimReal`
   - `JumpThreading`
   - `LSR2`
   - `DSE`
   - `LoopFusion`
   - `LoopDistribute`
   - `LoopUnroll`
   - `LoopRotateReal`
   - `LoopVectorize`
   - `SLPVectorize`
   - `ConstantHoist`
   - `CVP`
   - `TailCallElim2`

并且还有环境变量控制的：

- `SYCC_INLINE`
- `SYCC_ENABLE_PARALLEL`
- `SYCC_SCHEDULE`
- `SYCC_PGO_INSERT`

### 3.4 优点

- **基础设施最完整**：analysis、invalidation、pass builder 的形态最接近长期可维护架构。
- **默认路径与可选路径是明确区分的**：至少从接口上知道哪些是正式链路，哪些是实验链路。
- **中后端覆盖面广**：适合作为“以后想长成什么样”的结构参考。

### 3.5 缺点

- **系统过大**：默认链路、LIR 链路、环境变量链路并存，维护成本高。
- **不少能力处于“写了但默认不吃 / 只在实验路径吃”状态**。
- **对当前主线来说太重**：如果现在直接照搬，会让 `compiler2026-arm` 过早背上复杂性债务。

### 3.6 对当前主线的启示

最应该继承：

- `AnalysisManager + PreservedAnalyses` 思路
- `PassBuilder` 分层组织方式
- 默认路径与实验路径明确隔离

最不该直接继承：

- 全量系统规模

## 4. `T202500000205464-2455`

### 4.1 工程框架

这是一个强 MLIR 风格的结构化 IR 方案：

```text
Parser -> 结构化 IR（Region / Op）
-> pre-opt（结构化控制流 pass）
-> FlattenCFG
-> opt（平坦 IR pass）
-> ARM / RV backend
```

### 4.2 关键 pass 家族

#### 结构化控制流阶段 `pre-opt`

- `MoveAlloca`
- `EarlyConstFold`
- `TidyMemory`
- `Localize`
- `EarlyInline`
- `TCO`
- `Remerge`
- `ArrayAccess`
- `Base`
- `ColumnMajor`
- `Fusion`
- `Parallelizable`
- `Parallelize`
- `RaiseToFor`
- `Unroll`
- `Unswitch`
- `View`

#### 展平后的 `opt`

- `Mem2Reg`
- `GVN`
- `Inline`
- `LateInline`
- `Globalize`
- `GCM`
- `RegularFold`
- `HoistConstArray`
- `InlineStore`
- `Select`
- `Specialize`
- `Verify`
- `Cached`
- `Alias`
- `CallGraph`
- `CanonicalizeLoop`
- `LoopRotate`
- `ConstLoopUnroll`
- `LoopUnswitch`
- `SCEV`
- `LICM`
- `RemoveEmptyLoop`
- `Vectorize`
- `Splice`
- 以及 `DCE/DSE/DAE/FlattenCFG` 等平坦 CFG 家族

#### ARM 后端

- `arm::Lower`
- `StrengthReduct`
- `InstCombine`
- `ArmDCE`
- `RegAlloc`
- `LateLegalize`
- `Dump`
- 另有 `PostIncr` 支持 ARM 特有 post-increment 访存

### 4.3 优点

- **结构化阶段和展平阶段职责清楚**。
- **`RaiseToFor` 非常值得学**：先把 while 识别成 for，再做 loop pass，比在 CFG 上盲猜循环结构稳定得多。
- **ARM 后端细节处理成熟**：包括 post-increment 表达、phi 未拆前分配、late legalize 等。

### 4.4 缺点

- **IR 抽象虽然灵活，但对机器后端某些多结果指令表达吃力**。
- **自制 SMT 性价比很低**：作者自己也明确不建议后续队伍重走这条路。
- **系统复杂度高**：对当前项目来说更适合作“取其精华”，不适合作为直接模板。

### 4.5 对当前主线的启示

最值得拿来的是：

- 结构化 pre-opt / flatten / flat-opt / backend 的阶段意识
- `RaiseToFor`
- ARM 后端寄存器分配和 legalize 经验

## 5. `资料`

### 5.1 它不是一个工程，而是一个资料仓

这里至少包含四类不同东西：

1. 练手工程：`25赛题实战`
2. 稳定 RISC-V 主线：`compiler2026-riscv`
3. 旧 ARM clean scaffold：`compiler2026-arm`
4. 规则 / 论文 / Kunpeng / MLIR / 工作区整理文档

### 5.2 最有价值的子项

#### `25赛题实战`

- 一个非常典型的“先拿下功能测试”的直出式编译器
- 路径是 `AST -> 直接汇编`
- 适合提醒当前项目：不要忘记保底路径应当简单且可验证

#### `compiler2026-riscv`

- 一个已经验证过的稳定 O1 主线
- 证明了“前端 + CoreIR + 分析 + rewrite + backend”这种分层，是可以从功能走到稳定性能交付的

#### `reference/huawei_kunpeng` 与 `compiler_papers`

- 提供 AArch64/鲲鹏优化思路和论文外链
- 适合支撑当前主线的硬件导向优化设计

#### 工作区整理文档

- 明确说明了哪些目录是现行依据，哪些只应归档

### 5.3 对当前主线的启示

- `资料` 应该被当作“资料入口索引”，而不是“代码主依据”

## 6. `其他放弃的方案`

### 6.1 内容性质

这里基本是：

- 新目录结构草案
- 核心需求整理
- 终极架构想象

### 6.2 优点

- 很多抽象原则是对的：
  - 加一个 pass 新增一个文件
  - 结构化目录优于单文件工厂
  - A53 感知优化必须是专门主题

### 6.3 缺点

- 这些文档几乎都不是实现验证文档
- 它们的风险不是“错”，而是“太容易让人以为已经做到了”

### 6.4 对当前主线的启示

- 可以借其目录设计原则
- 不能把它们当现状

## 7. 跨工程共识

把这些旧方案放在一起看，能得出三个稳定结论：

1. **高分不是靠 pass 数量堆出来的，而是靠少数关键优化链闭合出来的。**
2. **矩阵/地址递推/zero-fill/helper inline/bit idiom/A53 codegen 是反复出现的高价值主题。**
3. **真正的长期问题不是“缺想法”，而是“想法太多但主线结构没有收束”。**
