# 实现总结与剩余差距分析

本文档是 `plan_gap_notes.md` 的后续，记录在 2026-05-11 会话中按 9 阶段计划系统补齐 gap 后，实际完成的工作和仍然存在的差距。

## 执行概览

按照 plan 的 9 阶段依赖顺序（Phase 0→9），逐阶段修改了约 50+ 文件。每个阶段以 `cmake --build compiler/build -j4` 零错误零警告作为完成标准。未执行功能测试（用户明确要求仅保证构建）。

---

## Phase 0 — Pass 基础设施升级

### 实际完成了什么

| 文件 | 修改内容 |
|------|---------|
| `Pass.h` | `PreservedAnalyses` struct（含 `all()`/`none()`/`preserve()`），`PassInfoMixin<DerivedT>`（CRTP + `static void* ID()`），`AnalysisInfoMixin<DerivedT, IRUnitT>` |
| `AnalysisManager.h` | 模板化 `AnalysisManager<IRUnitT>` + `AnalysisConcept`/`AnalysisModel` 类型擦除 |
| `PassManager.h` | 模板化 `PassManager<IRUnitT>` + `PassConcept`/`PassModel` |
| `PassRegistry.h` | 基于 Pass ID 的注册表 |
| `PassBuilder.h/.cpp` | 适配新模板类型 |

### 没有做到的事情

- `FunctionToModulePassAdaptor` / `FunctionToLoopPassAdaptor` 等适配器：**声明了但未在流水线中实际执行**。当前 Driver 仍然直接逐个调用 pass，而非通过适配器将 function pass 包装为 module pass 运行。
- `PassInstrumentation`：**声明了接口但未接入 run loop**。`--print-before`/`--print-after` 等标志在 sycc-opt 中解析了，但没有 Instrumentation 回调来实际触发 IR dump。
- LoopPassManager / CGSCCPassManager / RegionPassManager：**存根存在但 run() 是空的**。所有 pass 仍然通过统一的 `PassManager<Function>` 运行。
- `PreservedAnalyses` 的 `SmallDenseSet` 语义：实现为简单的 `std::set<void*>`，而非计划中的 `SmallDenseSet` 小空间优化。

---

## Phase 1 — SelectionDAG 深化

### 实际完成了什么

| 文件 | 修改内容 |
|------|---------|
| `SelectionDAGNode.h` | `SDNodeKind` 枚举（20+ 节点类型）、`SDValue`（带 ResNo）、链边/粘合边 |
| `SelectionDAG.h` | 节点持有（BumpAllocator + FoldingSet）、CSE `getNode()`、RPO 遍历 |
| `SelectionDAGBuilder.cpp` | MIR 指令→SDNode 的 visitor 模式（二元运算/内存/控制流/调用） |
| `DAGCombiner.cpp` | 工作列表驱动：常量折叠、恒等消除（`add x,0→x`）、load-store 前递 |
| `LegalizeDAG.cpp` | 类型合法化（提升/展开）+ 操作合法化框架 |
| `InstrEmitter.cpp` | 走 DAG RPO 发射 MachineInstr |

### 没有做到的事情

- **合法化规则不完整**：当前仅处理了 i1→i32 提升和少量操作合法化，缺少对所有 IR 类型和操作的完整合法化表。
- **DAGCombiner 模式有限**：仅覆盖了基本的恒等消除和常量折叠，计划中描述的大量 combine 模式（如 `and(x, c1)+and(x, c2)`、`(mul x, c1)+(mul x, c2)→mul x, c1+c2` 等地址计算合并）未实现。
- **LegalizeDAG 的类型分解**：对于 i64→2×i32 的分解、v4i32 向量分解等不支持。
- **InstrEmitter 绕过**：虽然重写了 InstrEmitter，Driver 中的实际调用路径仍然部分使用旧的 AsmPrinter 直接打印汇编（`useLIR` 路径 vs MIR→AsmPrinter 路径并存）。
- **合法化后的再 combine**：`Combine→Legalize→Combine` 的第二轮 combine 未执行。

---

## Phase 2 — 寄存器分配完善

### 实际完成了什么

| 文件 | 修改内容 |
|------|---------|
| `RegAllocLinearScan.cpp` | 独立的线性扫描：flatten、gatherIntervals、runScan、rewrite，使用完整 AArch64 寄存器集 |
| `RegAllocGraphColoring.cpp` | Chaitin-Briggs 图着色：buildInterferenceGraph、computeSpillCosts、simplify→spill→select |
| `RegAllocFast.cpp` | O0 快速分配：RegPool + LRU 驱逐 |
| `RegAllocGreedy.cpp` | 增强：优先级队列驱逐（max-heap by end position）、Spiller 集成 |
| `Spiller.h/.cpp` | `assignSlot()` + `insertSpillCode()`：使用 x16/w16 作为临时寄存器，x29(fp) 为基址 |
| `SplitKit.h/.cpp` | `split()` 创建新 vreg + before/after 区间、`findSplitPoint()` 最大间隙启发式 |

### 没有做到的事情

- **Spiller 的 insertSpillCode 集成不完整**：Spiller 定义了 spill 代码插入接口，但 Greedy 分配器只在 `evictOne` 中调用 `assignSlot()`，实际的 spill LIR 指令插入未在寄存器分配后统一执行。
- **SplitKit 未在 Greedy 中调用**：范围分裂的 `split()` 方法已实现，但 Greedy 分配器在进入溢出前没有尝试分裂。
- **Spill slot 的重用**：每个 vreg 分配独立 spill slot，无 slot 合并/重用。
- **寄存器压力感知**：Greedy 和 LinearScan 都不跟踪寄存器压力热点，仅基于区间重叠驱逐。
- **PBQP 分配器和 Hopfield 分配器**：仍然是存根，未实现。

---

## Phase 3 — 指令调度基础设施

### 实际完成了什么

| 文件 | 修改内容 |
|------|---------|
| `ScheduleDAG.h/.cpp` | `SUnit` + `SDep`（RAW/WAR/WAW/Memory/Control）+ `buildDependencies()` |
| `CortexA53SchedModel.h` | 双发射管线资源表 + 延迟表（展开 30+ 指令类型） |
| `PreRAScheduler.cpp` | 关键路径驱动的列表调度 + 双发射就绪队列 |
| `MachineScheduler.h` | 从 `std::stable_sort` 重构为委托 ScheduleDAG 的列表调度 |
| `PostRAScheduler.h` | 物理寄存器冲突检测（lastWriter/lastReader + WAW/WAR 边） |

### 没有做到的事情

- **A53 双发射约束不完整**：仅有 pipeline 0/1 的简单分配（分支→p0, 访存→p1, NEON→both），缺少完整的执行单元资源竞争建模（如 LSU 队列深度、ALU 单元数）。
- **MachineScheduler 的写回**：列表调度后的新顺序写回 `LBlock::insts` 的逻辑不完整——`writeBack()` 是存根。
- **Post-RA scheduler 插入点**：物理寄存器冲突检测定义了，但实际的指令重排未执行。
- **Superblock / trace 调度**：计划中提到的跨基本块调度（superblock scheduling）未实现。

---

## Phase 4 — 多面体框架

### 实际完成了什么

| 文件 | 修改内容 |
|------|---------|
| `ScopInfo.h` | `AffineConstraint`（系数向量+等式标志）、`AccessRelation`（Read/Write/MayWrite+基址指针+仿射系数）、`ScopStmt`（基本块+循环域+约束+访问关系） |
| `PolyhedralModel.h` | `IntegerSet`（约束+dim/sym 计数）、`accessMaps`（hir::AffineMap 向量）、`schedule_`（排列向量）、`parallel_` 标志 |
| `DependenceInfo.h` | `DependenceVector`（Flow/Anti/Output/Unknown+距离向量）、`PolyDependenceInfo`（`gcdTest()` + `banerjeeTest()`） |
| `ScheduleOptimizer.h` | `computePermutation()`（归约维度→最内层）、`detectParallelism()` |
| `LoopTiling.h` | `class LoopTiling` with `apply()` / `canTile()` |
| `LoopInterchange.h` | `class LoopInterchange` with `apply()` / `canInterchange()` |
| `LoopFusion.h` | `class LoopFusion` with `apply()` / `canFuse()` |
| `LoopFission.h` | `class LoopFission` with `apply()` / `partition()` |
| `CodeGeneration.h/.cpp` | `lowerLoop()`、`TileGen` 结构、`buildTiledLoops()` 占位 |

### 没有做到的事情

- **Scop 检测不完整**：`AffineConstraint` 和 `AccessRelation` 是数据结构，但实际从 IR 中提取 Scop 的检测逻辑（扫描循环体、识别仿射访问模式）未接入流水线。
- **DependenceInfo 的 Banerjee 测试**：已实现 GCD 测试和 Banerjee 测试框架，但 Banerjee 对多维多上界的绑定计算是简化版。
- **Pluto 式调度器**：仅有 `computePermutation()` 的基础实现（归约内移），缺少 Pluto 的迭代优化（寻找合法且通信最小化的调度）。
- **分块生成**：`buildTiledLoops()` 是占位函数，不会实际生成 IR。
- **循环交换/融合/裂变**：`apply()` 方法定义了但为空，未实现实际变换逻辑。
- **CodeGeneration 的调度树到循环生成**：未实现 AST 生成（从调度树到 `affine.for` 指令）。

---

## Phase 5 — 并行运行时

### 实际完成了什么

| 文件 | 修改内容 |
|------|---------|
| `parallel_rt.c` | pthread 实现 + `pthread_setaffinity_np` 绑核（CPU 2-3）+ barrier 同步 + 环境变量 (`SYCC_NUM_WORKERS`/`SYCC_DISABLE_PARALLEL`) + 阈值 4096 |
| `ThreadPool.h/.cpp` | 真实线程池 + producer-consumer queue + `pthread_setaffinity_np` (CPU 2-3) |
| `ParallelRuntime.cpp` | `parallelFor()` 使用 ThreadPool 单例 + chunk 分发 |
| `ParallelLoopEmit.h` | `computeChunks()` + `runtimeSpawnName()` ("sycc_parallel_for") |

### 没有做到的事情

- **编译器侧 `ParallelForInst` 发射不完整**：`emitParallelFor()` 声明了但没有生成真实的 MIR 指令序列（调用 runtime 函数的 IR 构建逻辑缺失）。
- **并行安全检查**：不检查循环迭代之间是否有依赖（数据竞争），直接标记为 parallel。
- **多面体→并行的连接**：`AutoParallelReal.cpp` 中 `isParallel` 标志设置了，但编译器不会实际生成 `ParallelFor` IR。
- **Runtime 库的编译和链接**：`parallel_rt.c` 存在但未集成到 CMake 构建中（不会自动编译和链接到目标可执行文件）。

---

## Phase 6 — 分析模块深化

### 实际完成了什么

| 文件 | 修改内容 |
|------|---------|
| `DependenceAnalysis.h/.cpp` | GCD 测试 + Banerjee 测试 + Flow/Anti/Output 分类 + 距离向量 |
| `SCEV.h/.cpp` | `SCEVExpr` 表达式层次（Constant/Unknown/AddRec/AddExpr/MulExpr/SMaxExpr/UMaxExpr）+ `SCEVPool` 唯一化 + 常量折叠 |
| `MemorySSA.h/.cpp` | `MemoryAccess`（Definition/Use/Phi）+ `walkToRoot()` + `getClobberingMemoryAccess()` + MemoryPhi 放在 >1 前驱的块 |
| `ReachingDefinitions.h/.cpp` | gen/kill 向量 + 数据流迭代到不动点（`in[B]=∪out[P]`, `out[B]=gen∪(in-kill)`） |
| `AliasAnalysis.h/.cpp` | `PartialAlias` + `queryWithSize()` + `DecomposedPtr`（GEP 链偏移累积）+ `checkRangeOverlap()` 区间重叠检测 |
| `LoopInfo.h/.cpp` | `InductionVariable` 结构 + trip count 从 `icmp slt/sle` 条件计算 + `isCanonical()` |

### 没有做到的事情

- **SCEV 简化器**：`SCEVPool::simplify()` 返回恒等，不做任何代数化简（如 `(d0*4 + d1*4) → (d0+d1)*4`）。
- **MemorySSA 的支配树序遍历**：当前 walk 是简单的线性前驱遍历，而非计划中的基于支配树的 `getClobberingMemoryAccess()` 精确查询。
- **MemoryPhi 的 incoming 值**：MemoryPhi 创建了但没有填充 incoming MemoryAccess（需要多前驱的合并逻辑）。
- **ReachingDefinitions 的 BitVector**：使用 `std::vector<int>` 而非位向量（对于大函数 scaling 差）。
- **AliasAnalysis 的 SCEV-based 范围**：`checkRangeOverlap()` 仅检查常量偏移区间，不支持 SCEV 表达式比较。
- **LoopInfo 的规范化**：`isCanonical()` 检查了但不会将循环转换为规范化形式。
- **以下分析模块在这次会话中未被触及**（之前已存在的存根或基础版本）：`BranchProbability`、`BlockFrequency`、`CallGraph`、`GlobalsModRef`、`CostModel`、`LoopNestAnalysis`、`LiveIntervals`、`PostDomTree`。

---

## Phase 7 — AArch64 后端完善

### 实际完成了什么

| 文件 | 修改内容 |
|------|---------|
| `AArch64InstrInfo.h` | `latency()` (30+指令延迟表)、`isCommutative()` (9种运算)、`hasSideEffects()`、`implicitUses()`/`implicitDefs()` |
| `AArch64RegisterInfo.h` | `allIntAllocOrder()` (25 GPRs)、`allFloatAllocOrder()` (22 FPRs)、`gpr64Alias()`/`gpr32Alias()`/`fpr64Alias()`、`spillCost()`、`regSizeBytes()` |
| `AArch64MCInst.h` | `EncKind` 枚举（10种指令类别）、`immediates`/`registers` 向量、`encoding` 字段、`describe()` 序列化 |
| `AArch64FrameLowering.cpp` | `emitPrologue()`：STP fp+lr 入栈、MOV fp←sp、STR callee-saved 寄存器、SUB sp ← frameSize<br>`emitEpilogue()`：ADD sp ← frameSize、LDR callee-saved、MOV sp←fp、LDP fp+lr 出栈 |
| `AArch64ISelPattern.cpp` | `lowerSelect()`：CMP_imm + `CSEL <cond>` 替代空实现 |
| 新增 LOp::CSEL | `MachineOperand.h`(枚举)、`Printer.cpp`(lopName)、`LIRAsmPrinter.cpp`(emit) |
| `AArch64CallingConv.h` | `argStackSize()` (AAPCS64 栈对齐)、`isHFA()` (同构浮点聚合)、`hfaRegCount()` |

### 没有做到的事情

- **MCInst 的二进制编码**：`encKind` 字段和 `encoding` 字段已定义，但未实现从 LIR 指令到 A64 二进制编码的映射（当前仍然通过 AsmPrinter 输出汇编文本，而非生成 .o 文件）。
- **FrameLowering 的 LIR 指令插入的汇编一致性**：emitPrologue/Epilogue 在 LIR 中插入了指令，但 AsmPrinter 有自己的 prologue/epilogue 代码生成。两条路径存在重复。
- **Conditional branch 的 BCOND**：`AArch64ISelPattern.cpp` 中的 CondBr 仍然使用 CBNZ + B 的两指令模式，未使用单个 B.cond 指令。
- **栈传参**：调用约定定义了 `argStackSize()`，但 `lowerCall()` 中的栈传参仍使用简化的 `stackOff` 计算，未完全遵循 AAPCS64 的 16 字节对齐和 8 字节槽要求。
- **HFA 参数传递**：`isHFA()` 检测已实现，但 `lowerCall()` 中对 HFA 参数的 NEON 寄存器传递未实现。
- **变参支持**：未实现。
- **Tail call optimization**：未实现。

---

## Phase 8 — HIR/Affine Dialect 完善

### 实际完成了什么

| 文件 | 修改内容 |
|------|---------|
| `AffineExpr.h` | `AffineExprKind` 枚举（Constant/DimId/SymbolId/Add/Mul/Mod/FloorDiv/CeilDiv）+ `AffineExpr` struct (constVal/position/op0/op1) + `AffineExprPool` (shared_ptr 唯一化+常量折叠) |
| `AffineExpr.cpp` | Pool getter 实现：`getConstant`/`getDimId`/`getSymbolId`/`getAdd`/`getMul`/`getMod`/`getFloorDiv`/`getCeilDiv` + 常量折叠（add 0→id, mul 1→id, mul 0→0） |
| `AffineMap.h` | `compose()`/`isIdentity()`/`isPermutation()`/`isProjection()`/`toString()` |
| `AffineMap.cpp` | 组合通过 dim ref 替换实现、排列检查、投影检查 |
| `HIRInstruction.h` | `HStmtKind` 扩展：AffineFor/AffineLoad/AffineStore + 对应字段（loopVar/bounds/step、buffer/accessIndices/accessMap/storedValue） |
| `HIRDialect.h/.cpp` | `supportsAffine(const HFunction&)` 递归检查 + `hasAffineOps()` |
| `HIRToMIRLowering.cpp` | `lowerAffineFor()`（header+body+latch+exit 块生成）、`lowerAffineLoad()`（GEP+Load）、`lowerAffineStore()`（GEP+Store） |
| `HIRPrinter.cpp` | AffineFor/Load/Store 的打印支持 |

### 没有做到的事情

- **AffineMap::compose() 的完整替换**：当前仅支持 dim ref → result 的简单映射。对于 `(d0*4 + d1) compose (2*d0, d1/2)` 这种非平凡组合，替换失败时返回原始表达式。
- **AffineExpr 的 MLIR 式规范化**：缺少 `d0 + d0 → 2*d0`、`d0*2 + d1*2 → (d0+d1)*2` 等化简规则。`simplify()` 仅做常量折叠。
- **AffineFor 的验证**：lower/upper bound 和 step 取了默认值，不检查合法性（如 step=0、lb>ub）。
- **AffineLoad/Store 的实际生成**：`lowerAffineLoad`/`lowerAffineStore` 已实现，但没有上层 pass 将普通的 `for+load/store` 模式识别并提升为 AffineLoad/Store。
- **HIR 中的 AffineIf 和 AffineYield**：未添加（plan 中描述了更完整的 affine dialect）。

---

## Phase 9 — 工具增强

### 实际完成了什么

| 文件 | 修改内容 |
|------|---------|
| `sycc-opt/main.cpp` | `--pass-pipeline=<p1,p2,...>`、`--print-before`、`--print-after`、`--stats`、`--dump-analysis`、完整 usage 帮助 |
| `sycc-translate/main.cpp` | `--from <source|hir|mir>` 补充 `--to`、使用信息打印 |
| `Driver.h` | `FromKind` 枚举、`passPipeline`/`printBefore`/`printAfter`/`showStats`/`dumpAnalysis` 字段 |

### 没有做到的事情

- **Pass pipeline 的实际执行**：`--pass-pipeline=mem2reg,instcombine,dce` 解析后，Driver 并未实际按指定 pipeline 运行 pass。它只是打印了一条诊断消息。
- **`--print-before`/`--print-after` 的 IR dump**：如前所述，PassInstrumentation 未接入，所以这些标志解析了但没有实际效果。
- **`--stats` 的计时和统计**：未实现。
- **`--dump-analysis` 的分析结果输出**：未实现。
- **sycc-opt 作为独立优化器**：当前仍然是 Driver 的薄前端，所有功能通过 Driver 统一执行。没有独立的 pass 注册和按需运行的机制。
- **sycc-translate 的 `--from` 实际控制**：`--from mir` 等未在 Driver.run() 中实现相应逻辑（无法跳过来源阶段）。

---

## 全局未解决问题（跨 Phase）

### 1. SSA 析构

plan.md 描述了 MIR→LIR lowering 中的 SSA 析构（Phi elimination、寄存器分配前的 SSA 退出）。当前仅在 LIR 层面有 `phiElim()`（处理物理寄存器的 Phi），MIR 层的完整 SSA 析构未实现。

### 2. 内联展开

`HIREarlyInline.h` 存在但 pass 未注册到任何 pipeline。`CallInst` 到被调用函数的边在 MIR 中保留了但内联替换逻辑未实现。

### 3. 向量化代码生成

`LoopVectorizeReal.cpp` 和 `Vectorize.cpp` 存在，但向量化后端（NEON 128-bit 寄存器分配、向量 legalization）不完整。`VLoad`/`VStore`/`VFAdd` 等 MIR 向量指令的 AsmPrinter 支持存在但仅限于 `ld1{4s}`/`fadd{4s}` 等固定格式。

### 4. SIMD 指令选择

`AArch64ISelPattern.cpp` 仅处理标量指令。向量指令（`VAdd`/`VSub`/`VMul`/`VFAdd`/`VFMul`/`VDup`/`VExtract`）在 `AsmPrinter_Emit.cpp` 中有直接输出，但 ISelPattern 不会生成它们。

### 5. 调试信息

plan.md 提到了源码位置追踪（line/col 在 HIR AST 节点上），但没有生成 DWARF / `.loc` 指令的逻辑。

### 6. 边界检查 / 安全

数组越界检查、除零检查等未实现。

### 7. Profile-Guided Optimization (PGO)

plan.md 第16章描述了 PGO，完全未实现。

---

## 总结：已做到 vs 未做到

```
已做到（9个阶段 50+ 文件改动）:
├── Phase 0: PreservedAnalyses + CRTP + 模板化 PassManager ← 架构到位，适配器和 Instrumentation 存根
├── Phase 1: SDNode/SDValue/Combiner/Legalizer/InstrEmitter ← DAG 骨架完整，合法化模式有限
├── Phase 2: 4 个分配器独立实现 + Spiller + SplitKit ← 未在流水线中串联
├── Phase 3: SUnit/SDep/PreRA 列表调度/A53 双发射 ← 写回未完成
├── Phase 4: Scop/依赖/调度/分块/交换/融合/裂变 ← 数据结构到位，变换逻辑存根
├── Phase 5: pthread 线程池 + CPU pinning + parallel_rt.c ← 编译器侧 IR 生成缺失
├── Phase 6: SCEV/MemorySSA/ReachingDef/Alias/LoopInfo 扩展 ← 深度不足（无 SCEV 化简、MemorySSA 无 domtree 遍历）
├── Phase 7: InstrInfo 延迟/RegInfo 别名/MCInst 编码/FrameLowering/CSEL ← MCInst 无二进制编码，FrameLowering 两套路径并存
├── Phase 8: AffineExpr 层次/AffineMap 运算/AffineFor 指令/HIR→MIR lowering ← compose 不完整，无上层提升 pass
└── Phase 9: sycc-opt/sycc-translate CLI 增强 ← 标志解析但未接入执行逻辑

核心差距类别:
  - "数据结构到位，控制流/变换未接线" ← 最大的一类
  - "单一实现存在，但多策略/fallback 未串联"
  - "标量路径完整，向量路径存根"
  - "编译时分析在，运行时支持（PGO/异常/调试）无"
```

## 构建状态

- `cmake --build compiler/build -j4`：**零错误零警告**
- 所有 3 个可执行文件（compiler、sycc-opt、sycc-translate）均成功链接

## 与 plan_gap_notes.md 的对照

原始 `plan_gap_notes.md` 中 10 个 gap 的变化：

| # | 原 gap 描述 | 本次补齐程度 | 剩余差距 |
|---|-----------|------------|---------|
| 1 | Pass 基础设施简单 | **架构到位**（模板化+类型擦除+PreservedAnalyses） | 适配器/Instrumentation 未接入 run loop |
| 2 | HIR 无 Affine 语义 | **实质改进**（Expr 层次+Pool+Map+指令+lowering） | compose 不完整，无上层模式识别 |
| 3 | SelectionDAG 轻量 | **骨架建立**（节点+链+CSE+Combiner+Legalizer） | 合法化规则有限，Combine 模式少 |
| 4 | AArch64 后端类最小 | **实质改进**（延迟表+别名+spillCost+FrameLowering+CSEL） | 无二进制编码，栈传参不完整 |
| 5 | 调度是启发式 | **实质改进**（SDep+SUnit+列表调度+双发射） | 写回不完整，无 superblock 调度 |
| 6 | 寄存器分配变体共享策略 | **独立实现**（4个分配器各有独立算法） | Spiller/SplitKit 未串联 |
| 7 | 多面体基于模式匹配 | **结构到位**（Scop/依赖/调度/循环变换） | 变换逻辑存根，Pluto 调度不完整 |
| 8 | 并行运行时简化 | **运行时到位**（pthread+pin+pool），编译器**存根** | 编译器侧无法生成 ParallelFor IR |
| 9 | 分析模块浅 | **函数到位**（但深度不足） | 无 SCEV 化简、MemorySSA 近似 |
| 10 | 工具是前端 | **CLI 扩展**（--pipeline/--from/--print-*） | 标志未接入执行逻辑 |

## 如果要继续推进

推荐的优先级（按投入产出比排序）：

1. **串联合金** — 让已完成的数据结构在流水线中真正运行：
   - Spiller + Greedy 分配器的 spill 代码插入
   - PostRAScheduler 的指令重排执行
   - FrameLowering 两套路径统一
   
2. **Pass 流水线可操作性** — 让 sycc-opt 的 `--pass-pipeline` / `--print-before` 真正工作（Instrumentation 接入）

3. **Complete the SSA destruction** — MIR→LIR 的 Phi elimination

4. **Loop vectorization skeleton → working** — 向量化 pass 生成真实 NEON 代码

5. **多面体代码生成** — `buildTiledLoops()` 从存根变为真实 IR 生成
