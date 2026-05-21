# Six-Layer Thin Skeleton Design

**Date:** 2026-05-17
**Topic:** 以“六层薄骨架 + 14 个稳定 pass 迁移 + 双轨过渡”重构 `compiler2026-arm`

## Goal

在不丢失当前 14 个稳定 pass 收益与回归基线的前提下，为 `compiler2026-arm` 建立一个真正可施工的六层骨架：

```text
AST -> HIR -> Loop -> Affine -> SCF -> CF -> LIR/ASM
```

这里的“六层”不包含前端 AST 本身；AST 是输入，六层是中间表示与后端表示的执行主线。

## Problem

当前项目面临两个同时成立的事实：

1. `完整编译器设计方案` 的北极星方向是对的，但当前代码远未到位。
2. 当前已有 14 个稳定 pass 和一条稳定 O1 基线，不能为了追求结构直接推倒重来。

因此本次设计的核心不是“六层 vs 现有实现谁对谁错”，而是：

> 如何在保留现有收益的情况下，把架构逐步收敛到六层北极星，而不是再次长成单文件大杂烩。

## Approaches Considered

### Approach A: 保留当前结构，只继续往现有 pipeline 堆 pass

优点：

- 变更最小
- 继续出收益最快

缺点：

- 结构不会自然收敛到北极星
- AI 后续仍会把优化塞进错误层次
- `pass_manager.cpp` / `pipeline.cpp` 风格问题会继续扩大

结论：不选。

### Approach B: 直接重写成完整六层重型系统

优点：

- 架构最干净
- 与北极星几乎同构

缺点：

- 会直接丢掉当前 14 个稳定 pass 的工程价值
- 会先造六套半成品层次，再补真实优化
- 对当前赛期和当前仓库来说风险过高

结论：不选。

### Approach C: 六层薄骨架 + 14 个稳定 pass 逻辑迁移 + 双轨过渡

优点：

- 结构方向与北极星一致
- 现有 14 个稳定 pass 保留为第一批有效载荷
- AI 有清晰层次可依附，不容易再次长歪
- 允许 gradual lowering 与 fallback，不需要一步完成所有层

缺点：

- 需要一段时间维持“双轨”
- 需要强约束文档与验证门槛，否则很容易变成“六层空壳 + 旧 pipeline 并存”

结论：**选择此方案。**

## Core Decision

采用：

> **六层薄骨架 + 14 个稳定 pass 逻辑迁移优先、物理搬家延后、默认 O1 双轨过渡。**

其中：

1. **薄骨架**
   - 先建立层职责、数据结构、printer/verifier、layer contract
   - 不要求每层一开始都完整实现全部优化语义
2. **逻辑迁移优先**
   - 先定义“某个 pass 属于哪一层”
   - 不强制第一天就搬源码文件位置
3. **物理搬家延后**
   - 等六层 demo 通过且 pass 职责稳定后，再逐步重排源码目录
4. **双轨过渡**
   - 当前稳定 O1 保留为 regression baseline
   - 新六层 pipeline 用内部开关跑 demo 与回归

## Thin Skeleton Rule

“薄骨架”意味着：

1. **层是明确的，但不一定厚重**
2. **识别失败时必须允许 fallback**
3. **可以先用 shared container + layer wrapper，而不是 6 套完全独立的大对象系统**

例如第一版允许：

- `HIR/Loop/Affine/SCF/CF` 共用 `Function/BasicBlock/Instr` 风格容器
- 通过 layer-specific metadata / wrapper 表示额外语义
- 只有当某层稳定且收益明确时，再独立出更厚的 IR 结构

这能显著降低第一版的 AI 实现偏差。

## Layer Contracts

### HIR

职责：

- 保留结构化控制流
- 承接前端语义结果
- 做结构仍完整时最容易做的 early rewrite

第一批内容：

- `TailCallElimPass`
- 未来的 `EarlyConstFold` / `EarlyCSE`

### Loop

职责：

- 显式表示 canonical counted loop
- 若无法识别为 canonical loop，则保留 generic structured loop 并允许 fallback

第一批内容：

- `IndVarSimplifyPass`
- `LoopUnrollPass`
- `GEPOptimizePass` 的过渡版本

### Affine

职责：

- 只提升可证明是 affine 的数组访问
- 非 affine 访问安全 fallback

第一版不要求完整 polyhedral，只要求：

- 能打印
- 能验证
- 能让少量 affine address case 通过

### SCF

职责：

- 保留结构化控制流，但去掉 affine 数学承诺
- 作为拍平前最后一层结构化表达

第一版可以是很薄的 lowering way-station。

### CF

职责：

- 平坦 CFG + SSA
- 承接绝大多数当前稳定标量 pass

第一批内容：

- `Mem2RegPass`
- `SimplifyPhiPass`
- `DeadPhiElimPass`
- `ConstantFoldPass`
- `CopyPropagationPass`
- `DCEPass`
- `ReassociatePass`
- `GlobalOptPass`
- `IRRewritePass`
- `BitIdiomPass`
- `GEPOptimizePass` 过渡版本

### LIR

职责：

- AArch64 machine-ish ops
- 指令选择、寻址模式、寄存器分配、A53 感知后端清理

第一版只要求：

- end-to-end 能出汇编
- 有 printer
- 有基本 verifier

## 14 Stable Pass Migration Policy

### 总原则

对现有 14 个稳定 pass，不做“先删除再重写”，而做：

- **Freeze**
- **Map**
- **Adapt**
- **Split Later**

### 迁移表

| Pass | 当前文件 | 第一目标层 | 第一处理方式 | 第二阶段演进 |
|---|---|---|---|---|
| `TailCallElimPass` | `src/opt/passes/hir/tail_call.cpp` | HIR | 直接保留 | 后续可加强为结构化尾递归/尾调用 |
| `Mem2RegPass` | `src/opt/passes/loop/mem2reg.cpp` | CF | 逻辑迁移，文件暂不搬 | 后续可拆更规范的 SSA 构造组件 |
| `SimplifyPhiPass` | 同上 | CF | 直接保留 | 后续并入 phi cleanup family |
| `DeadPhiElimPass` | 同上 | CF | 直接保留 | 后续并入 SSA cleanup family |
| `ConstantFoldPass` | `src/opt/passes/loop/scalar.cpp` | CF | 直接保留 | 后续补 HIR early fold 版本 |
| `CopyPropagationPass` | 同上 | CF | 直接保留 | 后续支持更系统的 SSA copy cleanup |
| `DCEPass` | 同上 | CF | 直接保留 | 后续与 ADCE 分层 |
| `GEPOptimizePass` | 同上 | CF/Loop 过渡 | 先保留在 CF cleanup，标记为 transitional | 后续拆成 LoopAddressCanonicalize |
| `BitIdiomPass` | `src/rewrite/bit_idiom.cpp` | CF | 直接保留 | 后续分出 Loop/LIR 特化版本 |
| `IRRewritePass` | `src/rewrite/ir_rewrite.cpp` | CF | 直接保留 | 后续拆 HIR/CF 两版 |
| `ReassociatePass` | `src/opt/passes/loop/reassociate.cpp` | CF | 直接保留 | 后续可扩展到更完整的 scalar canonicalize |
| `GlobalOptPass` | `src/opt/passes/loop/global_opt.cpp` | Module/CF | 直接保留 | 后续独立 module pass pipeline |
| `IndVarSimplifyPass` | `src/opt/passes/loop/indvar.cpp` | Loop | 逻辑迁移，文件暂不搬 | 后续依赖 canonical loop descriptor |
| `LoopUnrollPass` | `src/opt/passes/loop/loop_opt.cpp` | Loop | 逻辑迁移，先保留窄实现 | 后续重建成本模型与合法性检查 |

## Dual-Pipeline Transition

### Rule

迁移期保持两条路径：

1. **Legacy Stable O1**
   - 当前默认稳定 O1
   - 作为功能与性能回归锚点
2. **Six-Layer Demo O1**
   - 内部开关触发
   - 用于打通六层骨架与逐步迁入 pass

### Why

这样可以避免：

- 新骨架尚未成形时直接冲掉稳定收益
- AI 在骨架施工时破坏当前默认 O1

## AI Execution Constraints

后续如果把这份方案交给 AI 执行，必须附带这些约束：

1. **先搭骨架，再迁 pass，不准先大搬家。**
2. **每层都必须有 printer/verifier。**
3. **无法识别某层高级语义时必须 fallback，而不是拒绝编译。**
4. **旧稳定 O1 在 cutover 前必须保留。**
5. **每迁一个 pass，都要补“层归属 + 回归验证”。**

## Demo Acceptance

第一版六层 demo 不允许只跑玩具样例，至少要覆盖：

1. 直线标量：
   - 常量
   - 算术
   - return
2. 结构化控制流：
   - `if/else`
   - `while`
   - 短路
3. 循环 + 数组：
   - 一个 canonical counted loop
   - 一个二维数组 affine-like 访问
4. 一个当前稳定 pass 真实生效例子：
   - 如 `Mem2Reg` 或 `TailCallElim`

## Success Criteria

本设计成功的标志是：

1. 六层骨架能以内部开关端到端跑通代表性 demo
2. 14 个稳定 pass 都有明确迁移归属，不是悬空资产
3. 默认稳定 O1 仍可作为 baseline
4. AI 可以根据层职责继续加 pass，而不会再把所有优化塞回单一 pipeline 文件
