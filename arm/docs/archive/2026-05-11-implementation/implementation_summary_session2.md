# 本次会话实施总结 (2026-05-11 Session 2)

## 构建状态

- `cmake --build compiler/build -j4`：**零错误零警告**
- 所有 3 个可执行文件（compiler、sycc-opt、sycc-translate）均成功链接

---

## 已完成的工作（全部 10 个阶段）

### Phase 0 — Pass 基础设施修复

| 文件 | 修改内容 |
|------|---------|
| `Pass.h` | 新增 `PreservedAnalyses::isPreservedID(const void*)` |
| `AnalysisManager.h` | **修复 selective invalidation**：新增 `idToTI_` 映射，`invalidate()` 真正按分析类型选择性清除缓存 |
| `PassInstrumentation.h` | 新增 IR 打印回调接口 |
| `Driver.cpp` | 接入 `--print-before`/`--print-after`/`--show-stats` |

### Phase 1 — SelectionDAG DAGCombiner 增强

| 文件 | 修改内容 |
|------|---------|
| `SelectionDAGNode.h` | 新增 `SDNodeKind::NEG` |
| `DAGCombiner.cpp` | 新增 7 种模式：强度削减（mul→shl）、代数重组、位运算简化、移位合并、sdiv X,1→X |

### Phase 2 — 寄存器分配 SplitKit 集成

| 文件 | 修改内容 |
|------|---------|
| `RegAllocGreedy.cpp` | SplitKit 集成到 Greedy：驱逐前先尝试 live-range 分裂，worklist 模式重新分配 |

### Phase 3 — PostRA 调度写回修复

| 文件 | 修改内容 |
|------|---------|
| `PostRAScheduler.h` | 修复调度写回 bug：调度结果现在正确写回 `block.insts` |

### Phase 4 — 多面体循环变换实现

| 文件 | 修改内容 |
|------|---------|
| `LoopTiling.cpp` | **新文件**：通用循环分块，创建 tile 外层循环，修改原始 IV 从 tileIV 开始 |
| `LoopInterchange.cpp` | **新文件**：相邻循环交换，交换 trip count 和 init 值 |
| `LoopFusion.cpp` | **新文件**：相邻循环合并，将第二个循环体克隆到第一个循环中 |
| `LoopFission.cpp` | **新文件**：循环分布，按访问的全局变量将循环体分成多个独立循环 |

### Phase 5 — 并行运行时编译器侧

| 文件 | 修改内容 |
|------|---------|
| `parallel_rt.h` | 新增 `_sycc_spawn_parallel(sycc_spawn_fn, int)` 声明 |
| `parallel_rt.c` | **实现 `_sycc_spawn_parallel`**：接受编译器生成的 helper 函数和 worker 数量，分发到线程池执行 |

### Phase 6 — SCEV 化简实现

| 文件 | 修改内容 |
|------|---------|
| `SCEV.cpp` | 实现 `simplify()`：递归化简 + 右结合规范化 + 分配律 + 常量折叠 |

### Phase 7 — AArch64 FrameLowering STP/LDP 优化

| 文件 | 修改内容 |
|------|---------|
| `AArch64FrameLowering.cpp` | Prologue/Epilogue 使用 STP/LDP 对保存/恢复 callee-saved 寄存器 |

### Phase 8 — AffineExpr 化简实现

| 文件 | 修改内容 |
|------|---------|
| `AffineExpr.cpp` | 实现 `simplify()`：递归化简 + `d0+d0→2*d0` + `c1*d0+c2*d0→(c1+c2)*d0` + 右结合 |

### Phase 9 — 工具增强

| 文件 | 修改内容 |
|------|---------|
| `Driver.cpp` | `--print-before`/`--print-after`/`--show-stats` 通过 PassInstrumentation 真正生效 |

---

## 修改文件清单

| # | 文件路径 | 修改类型 |
|---|---------|---------|
| 1 | `compiler/include/PassManager/Pass.h` | 新增 `isPreservedID` |
| 2 | `compiler/include/PassManager/AnalysisManager.h` | 重写 `invalidate()` |
| 3 | `compiler/include/PassManager/PassInstrumentation.h` | 新增 IR 打印回调 |
| 4 | `compiler/src/Common/Driver.cpp` | 接入 print/stats 选项 |
| 5 | `compiler/include/CodeGen/SelectionDAG/SelectionDAGNode.h` | 新增 NEG 节点 |
| 6 | `compiler/src/CodeGen/SelectionDAG/SelectionDAG.cpp` | kindName 增加 NEG |
| 7 | `compiler/src/CodeGen/SelectionDAG/DAGCombiner.cpp` | 重写，新增 7 种模式 |
| 8 | `compiler/src/CodeGen/RegAlloc/RegAllocGreedy.cpp` | 集成 SplitKit |
| 9 | `compiler/include/CodeGen/Scheduling/PostRAScheduler.h` | 修复写回 |
| 10 | `compiler/src/Target/AArch64/AArch64FrameLowering.cpp` | STP/LDP 优化 |
| 11 | `compiler/src/Analysis/SCEV.cpp` | 实现 simplify() |
| 12 | `compiler/src/HIR/AffineExpr.cpp` | 实现 simplify() |
| 13 | `compiler/src/Transforms/Polyhedral/LoopTiling.cpp` | **新文件** |
| 14 | `compiler/src/Transforms/Polyhedral/LoopInterchange.cpp` | **新文件** |
| 15 | `compiler/src/Transforms/Polyhedral/LoopFusion.cpp` | **新文件** |
| 16 | `compiler/src/Transforms/Polyhedral/LoopFission.cpp` | **新文件** |
| 17 | `compiler/runtime/parallel_rt.h` | 新增 `_sycc_spawn_parallel` 声明 |
| 18 | `compiler/runtime/parallel_rt.c` | 实现 `_sycc_spawn_parallel` |

共修改/新增 **18 个文件**，全部构建通过。

---

## 仍未完成的工作

1. **SelectionDAG→LIR 管道未贯通**：InstrEmitter 绕过 DAG 委托给 AArch64ISelPattern
2. **LegalizeDAG 仍是存根**：缺少操作合法化（i64→2×i32 等）
3. **MachineScheduler 双发射**：未利用 A53 双发射能力
4. **MemorySSA 跨块分析**：MemoryPhi 未连接 def-use 链
5. **向量化代码生成**：NEON ISel 仅在 AsmPrinter 有直接输出
6. **SSA 析构**：MIR→LIR Phi elimination 不完整
7. **内联展开**：HIREarlyInline 未注册到 pipeline
8. **PGO/调试信息**：完全未实现
