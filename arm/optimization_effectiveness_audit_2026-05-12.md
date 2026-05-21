# 优化有效性自检报告 - 2026-05-12

## 审计口径

本次只按 `题目.txt` 的默认评测入口判断“是否真正用上”：

- 功能测试：`compiler -S -o testcase.s testcase.sy`
- 性能测试：`compiler -S -o testcase.s testcase.sy -O1`

因此，功能路径以无 `-O1` 的 O0/安全流水线为准；性能路径以显式 `-O1` 的 MIR 优化 pipeline 和默认 AArch64 MIR `AsmPrinter` 为准。只有通过 `--use-lir`、`-emit-lir`、`SYCC_USE_LIR` 或其他 `SYCC_*` 环境变量才触发的内容，不能算比赛默认性能路径已经用上。

## 结论

显式 `-O1` 确实用上了一批优化，不是空跑：在 `scalar`、`affine_row_recurrence`、`01_mm1`、简单向量循环上，`-O1` 相比功能路径都产生了明显不同且更短的 MIR/ASM。`01_mm1` 中 `mul`、`ldr`、`add` 数量也明显下降。

同时，项目里也存在大量“已写但默认路径没吃到”或“默认跑了但当前样例无效果”的代码。重点如下：

- `-O2/-O3` 不再作为公开优化级别支持；题目性能测试只使用 `-O1`，项目内部也应只维护 O0 功能路径和 O1 性能路径。
- `-O0` 也不作为公开 CLI 参数支持；无优化参数就是题目功能测试路径。
- LIR/SelectionDAG/Greedy RegAlloc/LIR Scheduler/LIR Peephole 只在 `--use-lir`、`-emit-lir` 或 `SYCC_USE_LIR=1` 时运行，不是默认比赛路径。
- `SYCC_SCHEDULE=1`、`SYCC_PGO_INSERT=1` 会改变输出，但都不是默认路径；PGO 插桩还需要额外 profile 流程。
- `SYCC_DISABLE_POLY=1`、`SYCC_DISABLE_VECTOR=1`、`SYCC_DISABLE_FUSION=1`、`SYCC_DISABLE_DISTRIBUTE=1`、`SYCC_ENABLE_PARALLEL=1`、`SYCC_INLINE=1` 在 `01_mm1` 上未改变输出，说明这些优化当前没有解决该类性能瓶颈。
- 简单 `c[i] = a[i] + b[i]` 循环默认会生成 NEON `ld1/add v/st1`，`SYCC_DISABLE_VECTOR=1` 后 NEON 消失，说明向量化不是死代码，但适用面较窄。

## 动态证据

审计临时目录：`/tmp/sycc-audit-current.Z8qoKV`

| 样例 | 功能路径 ASM 行数 | O1 ASM 行数 | 功能路径 MIR 行数 | O1 MIR 行数 |
|---|---:|---:|---:|---:|
| scalar | 54 | 18 | 22 | 7 |
| affine | 180 | 144 | 65 | 39 |
| 01_mm1 | 744 | 525 | 270 | 171 |
| vector | 121 | 102 | 38 | 26 |

`01_mm1` 指令计数变化：

| 路径 | add | mul | ldr | str |
|---|---:|---:|---:|---:|
| 功能路径 | 142 | 11 | 72 | 48 |
| 显式 O1 | 45 | 1 | 34 | 37 |

显式 `-O1 --stats` 通过 `compiler` 入口能看到 47 次 pass 运行，前几项为 `SimplifyCFG, Mem2Reg, SimplifyCFG, InstCombine, SCCP`。无 `-O1` 的功能路径不运行 `Mem2Reg` 等优化 pipeline。这说明审计入口已经接到比赛编译器主程序，而不是只在旧工具里可见。

简单向量循环：

| 条件 | 输出是否变化 | NEON 指令计数 |
|---|---:|---:|
| 显式 `-O1` | 基线 | 4 |
| `SYCC_DISABLE_VECTOR=1` | 是 | 0 |

`01_mm1` 开关对比：

| 条件 | 相对显式 O1 是否变化 | ASM 行数 | 判断 |
|---|---:|---:|---|
| `SYCC_DISABLE_POLY=1` | 否 | 525 | poly 对该样例当前无效果 |
| `SYCC_DISABLE_VECTOR=1` | 否 | 525 | vector 对该样例当前无效果 |
| `SYCC_DISABLE_FUSION=1` | 否 | 525 | fusion 对该样例当前无效果 |
| `SYCC_DISABLE_DISTRIBUTE=1` | 否 | 525 | distribute 对该样例当前无效果 |
| `SYCC_ENABLE_PARALLEL=1` | 否 | 525 | parallel 对该样例当前无效果 |
| `SYCC_INLINE=1` | 否 | 525 | inline 对该样例当前无效果 |
| `SYCC_SCHEDULE=1` | 是 | 525 | 非默认调度开关有影响 |
| `SYCC_PGO_INSERT=1` | 是 | 328 | 非默认 PGO 插桩路径有影响 |
| `SYCC_USE_LIR=1` | 是 | 375 | LIR 路径有影响，但非默认 |

## 静态可达性分类

### 默认路径已接入且有整体效果

- `PassBuilder::addBestPipeline()` 中的标量基础优化：`Mem2Reg`、`SimplifyCFG`、`InstCombine`、`SCCP2`、`LSE`、`GVN`、`DCE`、`ADCE`。
- 默认 MIR AArch64 `AsmPrinter`，包括其内置的全局线性扫描寄存器驻留逻辑。
- `LoopVectorize`/`SLPVectorize` 默认接入，并在简单 4-wide 可向量化循环上有效。

注意：这里只能证明 pipeline 整体有效，以及向量化在专门样例上有效；不能把每一个 pass 都单独宣称为“对所有性能样例有效”。

### 默认路径可达，但本轮样例未证明有收益

- `PolyhedralTile`：显式 O1 pipeline 运行，`SYCC_DISABLE_POLY=1` 对 `01_mm1` 无影响。
- `LoopFusion` / `LoopDistribute`：显式 O1 pipeline 运行，但对 `01_mm1` 无影响。
- `IPSCCP` / `DeadArgElimReal`：显式 O1 pipeline 运行，但 `01_mm1` 上没有输出差异证据。
- `LoopRotateReal`、`LSR2`、`ConstantHoist`、`CVP`、`TailCallElim2`：显式 O1 pipeline 运行，是否改变具体样例需要单独构造更精确 case。

### 非默认实验路径

- LIR 后端链：`SelectionDAGBuilder`、`DAGCombiner`、`LegalizeDAG`、`InstrEmitter`、`PreRAScheduler`、`RegAllocGreedy`、`PostRAScheduler`、`PeepholeOptimizer`、`LIRAsmPrinter`。这些只在 `--use-lir`、`-emit-lir` 或 `SYCC_USE_LIR=1` 下运行。
- `RegAllocLinearScan`、`RegAllocGraphColoring`、`RegAllocFast`、`RegAllocPBQP`、`HopfieldRegAlloc` 等 LIR 分配器变体没有进入默认比赛路径。其中 PBQP/Hopfield 当前只是回退到 Greedy。
- `MachineCSE`、`MachineDCE`、`MachineLICM`、`MachineSink`、`MachineOutliner`、`IfConversion`、`TailDuplication`、`BranchRelaxation` 等 Machine pass 头文件当前未被默认 Driver 引用，多数 `run()` 直接返回 `false`。
- `LoopIdiomRecognize.h` 只有头文件占位，没有实现和 pipeline 注册；因此“清零循环降成 memset”当前没有真正实现。
- `PolyhedralCodeGeneration::buildTiledLoops()` 当前只记录 `TileGen` 元数据，不生成真实 IR。
- `Inliner3` 只有 `SYCC_INLINE_V3` 环境变量打开时才会执行；默认 pipeline 的内联只在 `SYCC_INLINE` 打开时尝试 `InlinerV2`。

### 兼容包装，不应算独立优化

这些 factory 或文件存在主要是兼容旧名字，实际委托到新版实现。不能在总结里重复计为多个独立优化：

- `createLoopSimplify()` -> `createLoopSimplify2()`
- `createLoopRotate()` -> `createLoopRotateReal()`
- `createIndVarSimplify()` -> `createIndVarSimplify2()`
- `createSCCP()` -> `createSCCP2()`
- `createTailCallElim()` -> `createTailCallElim2()`
- `createGlobalOpt()` -> `createGlobalOpt2()`
- `createDeadArgElim2()` -> `createDeadArgElimReal()`
- `createPolyhedralOpt()` / `createPolyhedralOpt2()` -> `createPolyhedralTile()`
- `createLoopVectorizeV2()` -> `createLoopVectorizeReal()`
- `createAutoParallelize()` / `createAutoParallelize2()` -> `createAutoParallelReal()`

## 合规检查

按 `题目.txt` 的违规边界，本轮静态搜索未发现按测试用例名、`01_mm*` 名称、隐藏用例名、固定答案输出或评测机信息探测进行优化的逻辑。代码中使用输入路径主要用于读源文件、报错定位和 HIR/MIR lowering 的来源标记，没有发现按文件名分支优化。

需要持续注意的合规点：

- 显式 `-O1` 不应打开 `_sycc_spawn_parallel` / `sycc_parallel_for` 这类私有运行时依赖。
- 性能优化应基于 IR/循环/访存模式，不要基于源文件名、函数名或特定测试点。
- `SYCC_*` 调试/实验开关可以保留，但不能把需要额外运行时或额外流程的路径当作默认提交收益。

## 本次已修改

- 新增 `compiler/test/unit/check_optimization_effectiveness.sh`，用可重复脚本验证显式 `-O1` 对 scalar、`01_mm1` 和简单 vector 样例确实改变汇编，并验证简单 vector 在 O1 下生成 NEON。
- 更新 `compiler/test/unit/README.md`，记录新增审计脚本。
- 修正若干 wrapper 文件中的过期 `stub/detect only` 注释，避免后续把已经委托到 Real 实现的兼容入口误判为死代码。

## 后续建议

1. 不建议删除 LIR、SelectionDAG、RegAlloc、Scheduler 等实验路径代码；它们可运行但不是默认比赛路径，应先文档标注和测试隔离。
2. 真正值得优先补的是显式 O1 性能路径上的 `01_mm` 缺口：loop idiom、地址强度削减/pointer walk、默认 MIR AsmPrinter 寄存器驻留和热循环分支骨架。
3. 如果后续要清理死代码，应先从未引用且 `run()` 恒 `false` 的 Machine pass 占位头文件做起，不要先动已经被 O1 pipeline 调用的 pass。
