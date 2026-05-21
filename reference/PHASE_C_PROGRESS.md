# Phase C 进度文档

**更新时间**: 2026-05-13
**阶段目标**: 在已有 O1 局部规则优化的基础上，建立并逐步扩展真正的 SSA / Mem2Reg 能力，减少 HIR 中对局部标量内存流的依赖。

---

## 1. 阶段边界

Phase C 对应从“局部规则优化”转向“结构化 SSA / Mem2Reg 基础设施”的阶段，目标不是继续堆叠更多 ad-hoc backend peephole，而是把 CFG、dominance、candidate 识别、值重写和 merge-point 合流逐步搭起来。

当前采用增量路线：

1. 先建立 CFG / dominator / candidate 分析基础。
2. 先做最窄的 single-block 与 no-phi cross-block scalar promotion。
3. 再推进真正的 merge-point 合流、first-class `Phi` 和 rename。

---

## 2. 已完成

| 子阶段 | 状态 | 内容 |
|--------|------|------|
| C0: Mem2Reg 基础设施 | 完成 | 已有 CFG 分析、pred/succ、dominator skeleton、idom/frontier 和保守 scalar alloca candidate 识别 |
| C1: Single-block Mem2Reg | 进行中 | 已支持单块内安全 scalar alloca 的 `Alloca/Store/Load` 提升，以及最窄 single-store dominating-load 场景 |
| C2: Merge-point Mem2Reg | 进行中 | 已支持最窄 two-predecessor merge 场景的 first-class `Phi` 式 scalar promotion 与 merge 后支配块复用 |
| C3: SSA Cleanup | 进行中 | 已支持 dead `Phi` cleanup、`Phi` preview/lowering API、trivial `Copy` chain cleanup，并让 `runO1` 保留 `Phi` 到 codegen |
| C4: Broader Phi-Aware Coverage | 进行中 | 已支持 loop-free acyclic 多次 merge/改写场景，且 preview/testing 入口已与生产 O1 的这部分能力对齐 |
| C5: Narrow Loop-Aware Mem2Reg | 进行中 | 已支持最窄 simple loop header `Phi` 形状，作为真正 loop-aware rename 前的第一步 |
| C6: Loop Rename Foundation | 进行中 | 已把 loop-aware 覆盖扩展到“中间 body block”的单 latch reducible loop 基础形状 |
| C7: Branchy Loop Rename | 进行中 | 已支持共享 exit 的 branchy loop body，以及 path-sensitive in-loop 更新后在 latch 合流 |
| C8: Multi-Exit Loop Rename | 进行中 | 已支持不同 exit block 观察 carried value 的 reducible loop，包括 multi-exit 与 path-sensitive update 的组合形状 |
| C9: Multi-Latch Loop Rename And Phase Audit | 完成 | 已支持多 latch 返回同一 header 的 loop-carried scalar 形状，并完成 Phase C 审计 |

---

## 3. 本轮计划

### C0: Mem2Reg 基础分析面

目标：停止继续堆叠更多后端局部规则，先把真正的 Mem2Reg 所需 CFG / dominance / candidate 基础设施建立起来。

状态：已完成。

验收：

```bash
rtk python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_cfg_analysis_reports_preds_doms_and_mem2reg_candidates
```

结果：当前已经可以通过 `opt::analyzeFunctionCFG` 获取 block label->index、successors、predecessors、dominator 集合、immediate dominator、dominance frontier，以及保守的 scalar alloca Mem2Reg candidate 列表，为后续 C1/C2 的真正标量 Mem2Reg 路径提供分析基础。

### C1: Single-block scalar Mem2Reg

目标：在不做 phi 插入的前提下，先把最安全、单块内的 scalar alloca 提升成 SSA 风格值流，真正减少 HIR 的 `Load/Store`。

状态：进行中。

验收：

```bash
rtk python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_single_block_scalar_mem2reg_eliminates_local_load_store
```

当前结果：straight-line 局部变量样例里的安全 scalar alloca 已经可以在 O1 HIR pass 内直接提升，相关 `Alloca/Store/Load` 会在进入后端前被删除，后续使用直接改写到当前 SSA 风格值寄存器；此外还覆盖了“单一 `Store` 支配所有后续 `Load`”的最窄跨块场景。

### C2: Merge-point scalar promotion

目标：跨过 single-block / single-store 的边界，开始处理真正的 merge-point scalar 值合流，为后续 first-class `Phi` / rename 铺路。

状态：进行中。

验收：

```bash
rtk python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_merge_point_mem2reg_eliminates_local_x_traffic
```

当前结果：对于“两个前驱分别给同一个 scalar local 赋值、汇合点再读取”的最窄场景，O1 现在已经可以移除该 local 的 `Load/Store` 内存流，并通过 predecessor-side pseudo-phi copies 把值传到 merge 之后的使用点；同时 `analyzeFunctionCFG` 现在已经补齐 `immediate_dominator` 与 `dominance_frontier`，为真正的 `Phi` 放置提供分析基础。
进一步结果：`C2` 现在已经具备 first-class `Phi` 的最小表示和预览路径，merge-point promotion 会先插入真实 `Phi`，正式 O1 再把它降回 predecessor-side `Copy`，从而在不破坏现有后端的前提下把 `Phi` 表示层搭起来；此外 merge 后被该 merge 支配的多个块也已经能继续复用该值，entry 初值 + 分支覆写的场景也已覆盖，并且 loop-carried 场景会被保守地挡住，避免错误提升。当前 fresh 验证为 `cmake --build build` 通过、`test_o1_harness.py` 通过、`test_o1_optimizations.py` 共 `34` 项通过，以及针对 `10_var_defn_func/21_if_test2/22_if_test3/26_while_test1` 的 O1 functional smoke 全部通过；同时 merge-point promotion 已扩展到 `float` scalar local，并支持 trivial float `Phi` 与 same-value non-constant `Phi` 在 preview 路径中直接折叠。
进一步推进：在 `C4` 的首个实做切片里，已经开始用更一般的无回边 value-flow promotion 替代部分早期特例路径，当前已正确覆盖“第一次 merge 后又在一个分支里改写同一变量、第二次 merge 再读取”的场景。

### C3: SSA Cleanup

目标：在扩大 Mem2Reg 覆盖前，先让 `Phi` 的生命周期、降级边界和最基本的 SSA 垃圾清理稳定下来。

状态：进行中。

验收：

```bash
rtk python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_dead_phi_is_removed_from_preview
rtk python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_preview_phi_lowering_coalesces_copy_chain
rtk python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_run_o1_keeps_phi_until_codegen
```

当前结果：`dead Phi` 删除、preview/codegen lowering 边界、trivial `Copy` chain cleanup 已经落地，`runO1` 里的 `Phi` 会一直保留到 `codegen.cpp` 做最终 lowering；这意味着当前实际进度已经不再是“只有 preview 里有 Phi”，而是进入了“生产 O1 也能携带 first-class Phi 到后端边界”的阶段。

### C4: Broader Phi-Aware Coverage

目标：在不引入完整 rename 和 loop-aware SSA 的前提下，继续扩大 loop-free acyclic 标量提升覆盖，让多次 merge/改写场景也能脱离局部栈流量。

状态：进行中。

验收：

```bash
rtk python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_multi_merge_rewrite_keeps_updated_value
rtk python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_preview_mem2reg_covers_multi_merge_rewrite_shape
```

当前结果：生产 `-O1` 已经能处理“第一次 merge 后又在单分支里改写、第二次 merge 再读取”的 loop-free 形状；本轮继续把这部分能力接入 `previewMem2RegForTesting`，所以 analysis helper、计划文档和真实 O1 产物现在描述的是同一层能力，而不是一边停在旧的 narrow merge-point 路径、一边已经跑到 acyclic promotion。当前 fresh 验证为 `cmake --build build` 通过、`test_o1_harness.py` 通过、`test_o1_optimizations.py` 共 `35` 项通过，以及针对 `10_var_defn_func/21_if_test2/22_if_test3/26_while_test1` 的 O1 functional smoke 全部通过。

### C5: Narrow Loop-Aware Mem2Reg

目标：把 Phase C 从“只覆盖 loop-free acyclic 值流”推进到“开始理解最窄 loop-carried scalar”，先拿下 simple `while` 头部 `Phi` 这一个最小 loop-aware 形状。

状态：进行中。

验收：

```bash
rtk python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_preview_mem2reg_promotes_simple_loop_header_phi
rtk python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_run_o1_promotes_simple_loop_header_phi
```

当前结果：已经新增一个保守的 `promoteSimpleLoopHeaderPhiAllocas` 路径，能在最窄 `preheader -> header(cond) -> body(latch) -> header` 形状上为 scalar alloca 插入 loop-header `Phi`，并移除该形状下的 `Alloca/Load/Store` 栈流量；preview 和 production `runO1` 都会走这条路径，后端仍复用现有 `Phi -> Copy` lowering，不需要额外的 loop-special codegen。当前 fresh 验证为 `cmake --build build` 通过、`test_o1_harness.py` 通过、`test_o1_optimizations.py` 共 `37` 项通过，以及 `26_while_test1.sy` 的 O1 targeted functional 通过。当前实际进度应表述为“early C5 / pre-general-rename”：已经跨入第一层 loop-aware Mem2Reg，但距离真正的通用 loop rename 还差一整层更规范的 phi placement / rename 机制。

### C6: Loop Rename Foundation

目标：从 C5 的 one-block body 继续往前迈一步，把 loop-aware 提升扩展到更一般但仍保守的 reducible loop 体，让 `header` 之后多一个中间受支配 body block 的形状也能复用 header `Phi`，而不是退回栈流量。

状态：进行中。

验收：

```bash
rtk python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_preview_mem2reg_promotes_loop_with_intermediate_body_block
rtk python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_run_o1_promotes_loop_with_intermediate_body_block
```

当前结果：`promoteSimpleLoopHeaderPhiAllocas` 已经从“只接受 header 直接连 latch”放宽到了“header 之后允许一段无回边、受 header 支配的小 body 区域，最后由单 latch 回 header”的形状；这为后续 branchy body、shared-exit、path-sensitive 更新和 multi-exit 版本打下了可复用的数据流/拓扑处理基础。

### C7: Branchy Loop Rename

目标：在 C6 的基础上，覆盖共享 exit 的 branchy loop body，并允许 loop 内只有部分路径先更新 carried scalar、随后在 `latch` 合流后继续循环。

状态：进行中。

验收：

```bash
rtk python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_preview_mem2reg_promotes_loop_with_body_exit_branch
rtk python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_run_o1_promotes_loop_with_body_exit_branch
rtk python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_preview_mem2reg_promotes_path_sensitive_loop_update
rtk python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_run_o1_promotes_path_sensitive_loop_update
```

当前结果：当前 helper 已经支持共享 exit 的 branchy loop body，以及 path-sensitive in-loop update 在 `latch` 通过内部 `Phi` 合流后继续循环；这意味着 loop-aware rename 不再只是“沿单一路径搬值”，而是开始在 loop body 内做真实的当前值传播与 join。当前 fresh 验证为 `cmake --build build` 通过、`test_o1_harness.py` 通过、`test_o1_optimizations.py` 共 `44` 项通过，以及新增的 path-sensitive loop runtime 语义回归通过。

### C8: Multi-Exit Loop Rename

目标：把当前单共享 exit 的 loop-aware rename 扩展到“同一个 reducible loop 里可以从不同块退出到不同 exit block”的形状，并验证 multi-exit 与 path-sensitive update 的组合不会退回栈流量。

状态：进行中。

验收：

```bash
rtk python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_preview_mem2reg_promotes_multi_exit_loop
rtk python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_run_o1_promotes_multi_exit_loop
rtk python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_preview_mem2reg_promotes_multi_exit_path_sensitive_loop
rtk python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_run_o1_promotes_multi_exit_path_sensitive_loop
```

当前结果：当前 helper 已经不再假定所有非回边路径共用同一个 `exit` block，而是能为不同 `exit` block 传递各自应看到的当前 carried value；同时 multi-exit 与 path-sensitive in-loop update 的组合形状也已经通过 preview、`runO1` 结构测试和 runtime 语义回归。当前 fresh 验证为 `cmake --build build` 通过、`test_o1_harness.py` 通过、`test_o1_optimizations.py` 共 `50` 项通过，以及 `26_while_test1.sy` 的 O1 targeted functional 通过。当前实际进度应表述为“late Phase C loop rename”：单 candidate、单 header、单 latch 的 loop-aware rename 已经覆盖到 multi-exit 组合形状，剩余主要问题集中在 multi-latch、更一般 nested merges 和 Phase C 收尾审计。

### C9: Multi-Latch Loop Rename And Phase Audit

目标：把当前 loop-aware rename 从单 `latch` 扩展到多个 `latch` 回同一 `header` 的形状，并在此基础上对整个 `Phase C` 做一次明确的完成性检查。

状态：已完成。

验收：

```bash
rtk python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_preview_mem2reg_promotes_multi_latch_loop
rtk python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_run_o1_promotes_multi_latch_loop
rtk python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_multi_latch_loop_preserves_runtime_semantics
```

当前结果：当前 helper 已经支持“单 header + 多 latch + shared exit”的 loop-carried scalar 形状，并且 preview、`runO1` 和运行级语义回归都已通过。当前 fresh 验证为 `cmake --build build` 通过、`test_o1_harness.py` 通过、`test_o1_optimizations.py` 共 `53` 项通过，以及 `26_while_test1.sy` 的 O1 targeted functional 通过。

### Phase C Audit

支持的形状：

- loop-free scalar alloca 提升：single-block、dominating single-store、merge-point、broader acyclic multi-merge
- first-class `Phi` 生命周期：preview、`runO1` 保留、codegen lowering、dead `Phi` / trivial `Copy` cleanup
- single-latch loop rename：simple header-phi、intermediate body block、shared exit、path-sensitive in-loop update
- multi-exit loop rename：不同 exit block 看到正确 carried value，含 multi-exit + path-sensitive update 组合
- multi-latch loop rename：多个 latch 回同一 header，carried scalar 在 header 正确合流

明确仍不支持的形状：

- irreducible CFG
- nested loop-body merges 超出当前 acyclic region walk 能力
- 多个 loop-carried scalar candidate 同时在同一 loop 中做更一般的 rename
- 更一般的多 latch + 多 exit + 多层 path-sensitive update 组合
- 数组、地址逃逸、以及更一般内存别名场景的 Mem2Reg

审计结论：

- 从 `Phase C` 既定目标看，“建立并逐步扩展真正的 SSA / Mem2Reg 能力，减少 HIR 中对局部标量内存流的依赖”这一目标已经达到。
- 当前最值得继续做的已不再是 `Phase C` 范畴内的基础 SSA/Mem2Reg 能力补齐，而是更高层的 SSA simplification、copy coalescing、以及基于这套 loop-aware/phi-aware 基础继续推进后续优化阶段。
- 因此建议将 `Phase C` 视为**完成**，后续工作转入下一大阶段；若还要在当前分支继续做低层 IR 工作，应把它视为新阶段的优化深化，而不是继续拖长 `Phase C`。

---

## 4. 待推进

| 优先级 | 项目 | 说明 |
|--------|------|------|
| P1 | Phase D 准备 | 基于已完成的 SSA/Mem2Reg 基础规划下一大阶段 |
| P1 | Phi-aware simplification | 在保留 `Phi` 的更长 O1 生命周期里做更一般的 simplification / folding |
| P1 | Broader copy coalescing | 把当前 trivial `Copy` chain cleanup 扩展到更一般的 SSA 后清理 |
| P2 | 高层优化接入 | 把已完成的 loop-aware rename 基础接到后续循环优化/值编号/简化流程 |

---

## 5. 当前风险

- 当前已支持的仍然是保守 scalar alloca 提升；数组、地址逃逸和更一般内存别名场景仍会回退到原有内存流。
- `Phase C` 完成并不意味着 IR 优化完成；更深层的 phi-aware folding、copy coalescing、live-range cleanup 和后续高级优化接入仍是下一阶段的工作重点。
