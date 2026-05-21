# 当前 Pass Inventory

这份清单只记录 `compiler2026-arm/` 当前源码里**真实存在并已接到主线或 demo 路径**的 pass。

目标只有一个：

> **以后判断“当前做到了什么”，优先看这份清单，不靠旧规划、不靠口头描述。**

## 1. 默认 `-O1` 主线

默认 `-O1` 目前接到 [src/opt/pipeline.cpp](/mnt/c/Users/34353/Desktop/arm_xjx/compiler2026-arm/src/opt/pipeline.cpp) 的 pass 是：

1. `Mem2RegPass`
2. `SimplifyPhiPass`
3. `DeadPhiElimPass`
4. `LowerPhiPass`
5. `EarlyConstFoldPass`
6. `EarlyCSEPass`
7. `ConstantFoldPass`
8. `CopyPropagationPass`
9. `DCEPass`
10. `LoadStoreForwardPass`
11. `DeadStoreElimPass`
12. `GVNPass`
13. `PruneUnreachablePass`
14. `GEPOptimizePass`
15. `SynthConstArrayPass`
16. `BitIdiomPass`
17. `MulDivOptPass`
18. `RotateIdiomPass`
19. `IRRewritePass`
20. `TailCallElimPass`
21. `TinyHelperInlinePass`
22. `ReassociatePass`
23. `SimplifyInstPass`
24. `GlobalOptPass`
25. `LICMPass`
26. `LoopSimplifyPass`
27. `IndVarSimplifyPass`
28. `AddressRecurrencePass`
29. `RMWPromotionPass`
30. `LoopIdiomPass`
31. `LoopUnrollPass`
32. `RegAllocPass`
33. `CleanupPipelinePass`
34. `StatsCollectPass`

说明：

- `GVNPass` 已重新接回默认 `-O1`，但当前为了 correctness 保守起见，实际实现是 no-op。
- `PruneUnreachablePass` 现在承担第一版 `SimplifyCFG` 角色：删除不可达块，折叠纯跳转 trampoline block。
- `GEPOptimizePass` 当前只保留安全子集：Phase 4 trace 和 `zero-fill -> MemZero`；危险的 GEP 形状改写没有重新放开。
- `LoopSimplifyPass` 已在默认 `-O1` 挂接，并能在一次 pass 中处理同一函数里多个缺失 preheader 的循环；仍不应误判为完整 loop canonicalization。
- `AddressRecurrencePass` 当前已具备真实重写，但只覆盖最窄合法形状：单 `int` 数组参数、最内层 counted loop、body-only runtime-stride 访问。
- `RMWPromotionPass` 当前已具备真实重写，但只覆盖最窄合法形状：单地址、单 body counted loop 的 accumulator promotion。
- `LoopUnrollPass` 当前已具备真实重写，但只覆盖最窄合法形状：`exact_trip_count <= 16`、单块 counted loop、无 barrier、无 GEP/复杂内存 payload。
- `LoopIdiomPass` 当前已具备安全子集扩展：支持常量边界零填充、最窄形状的运行时边界零填充 → `MemZero`，以及最窄形状的运行时边界拷贝 → `MemCopy`。
- `LoopInterchangePass` 当前已具备真实重写，但只覆盖最窄 perfect-nest counted loop：5-block outer / 2-block inner、无 scalar carry、array-style body。
- `DependenceAnalysis` 当前已具备**基础实现**：基于 `Loop -> Affine` metadata 产出基本 dependence edge，用于 six-layer demo 的 affine 层分析。
- `IfConversionPass` 当前已具备**基础实现**：支持最窄合法 if-else diamond 的 `Store/Ret` → `Select` 重写，并通过后端 lowering 生成 `csel/fcsel`。
- `SimplifyCFGPass` 当前已具备**基础实现**：支持不可达块删除、纯跳转 trampoline 清理、单前驱块合并。
- `JumpThreadingPass` 当前已具备**窄实现**：支持前驱常量传播到后继最窄合法 `CondBr`。

## 2. `--six-layer-demo -O1` 路径

[src/opt/pipeline_next.cpp](/mnt/c/Users/34353/Desktop/arm_xjx/compiler2026-arm/src/opt/pipeline_next.cpp) 当前使用四组 pass：

### 2.1 HIR group

- `TailCallElimPass`

### 2.2 Loop group

- `LICMPass`
- `IndVarSimplifyPass`
- `AddressRecurrencePass`
- `RMWPromotionPass`
- `LoopIdiomPass`

`--six-layer-demo` 的 loop group 当前故意保持“结构保持子集”，不包含 `LoopUnrollPass`、`LoopInterchangePass`、`RegAllocPass`，以避免在 Loop→Affine→SCF 演示路径上先把结构化 loop 破坏掉。

### 2.3 SCF group

- `IfConversionPass`

### 2.4 CF group

- `JumpThreadingPass`
- `SimplifyCFGPass`
- `Mem2RegPass`
- `SimplifyPhiPass`
- `DeadPhiElimPass`
- `ConstantFoldPass`
- `CopyPropagationPass`
- `DCEPass`
- `GEPOptimizePass`
- `BitIdiomPass`
- `IRRewritePass`
- `ReassociatePass`
- `GlobalOptPass`

### 2.5 六层 demo 当前闭环状态

- `functional 100/100` 已通过 `--six-layer-demo`
- `h_functional 40/40` 已通过 `--six-layer-demo`
  其中 `23_json.sy` / `29_long_line.sy` 需要放宽 compile timeout 单独验证

## 3. 已存在但未接入默认 `-O1` 主线

这些 pass 当前有源码，但不应误判为默认优化链的“强实现”部分：

- `ADCEPass` — [src/opt/passes/loop/adce.cpp](/mnt/c/Users/34353/Desktop/arm_xjx/compiler2026-arm/src/opt/passes/loop/adce.cpp)
- `GEPOptimizePass` 的危险 GEP 形状改写子路径 — [src/opt/passes/loop/scalar.cpp](/mnt/c/Users/34353/Desktop/arm_xjx/compiler2026-arm/src/opt/passes/loop/scalar.cpp)
- `AddressRecurrencePass` 的宽形状扩展 — [src/opt/passes/loop/address_recurrence.cpp](/mnt/c/Users/34353/Desktop/arm_xjx/compiler2026-arm/src/opt/passes/loop/address_recurrence.cpp)
- `RMWPromotionPass` 的宽形状扩展 — [src/opt/passes/loop/rmw_promotion.cpp](/mnt/c/Users/34353/Desktop/arm_xjx/compiler2026-arm/src/opt/passes/loop/rmw_promotion.cpp)

原因：

- 要么还偏实验性质
- 要么实现过窄
- 要么尚未过默认路径验证门槛

## 4. 基础设施状态

与 pass 直接相关、已经不是空壳的基础设施：

- `AnalysisManager`：已具备 function-scope cache 与按 key invalidate
- `IRVerifier`：已检查 terminator、block label 唯一、phi label/arity、基本 use-def
- `compiler_internal_tests`：覆盖了 analysis cache/invalidation、verifier、最小 CFG cleanup

## 5. 当前仍是框架/半成品的部分

- `LoopSimplifyPass`
- `LoopUnrollPass`
- `IndVarSimplifyPass`
- `AddressRecurrencePass`
- `RMWPromotionPass`
- `backend/hardware/ifconv.cpp`
- `backend/hardware/reg_alloc.cpp`

这些文件存在并不等于对应主题已经“完成”。
