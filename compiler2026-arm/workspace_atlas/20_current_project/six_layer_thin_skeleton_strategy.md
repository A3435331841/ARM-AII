# 六层薄骨架与 14 Pass 迁移策略

这份文件是给后续 AI 和人工接力都能直接使用的执行口径。

目标不是“重写全部”，而是：

> **在保留当前 14 个稳定 pass 的前提下，把主线收敛成真正能演进到北极星方案的六层骨架。**

## 1. 选择的路线

采用：

```text
AST -> HIR -> Loop -> Affine -> SCF -> CF -> LIR/ASM
```

这里的关键不是“六层这个名字”，而是：

1. 每一层职责清楚
2. 每一层都先做薄骨架
3. 当前 14 个稳定 pass 先逻辑迁移，不先推倒

## 2. 三条硬规则

### 2.1 逻辑迁移优先，物理搬家延后

先确定：

- 这个 pass 属于哪一层
- 这个 pass 在新 pipeline 里什么时候跑

再决定要不要马上搬源码文件位置。

这能避免为了“目录漂亮”先制造大规模 churn。

### 2.2 新六层 path 先走内部开关，不替换默认 O1

迁移期必须保持双轨：

1. 旧 `-O1`
   - 当前稳定基线
   - 用于功能/性能回归对照
2. 新 `--six-layer-demo -O1`
   - 用于打通六层骨架
   - 用于逐步迁移稳定 pass

### 2.3 每层都必须有 printer / verifier / fallback

不能出现：

- 某层只有数据结构，没有可视化
- 某层识别失败就直接卡死

必须做到：

- 能打印
- 能做最小合法性检查
- 识别不了高级语义时安全降级

## 3. 六层的第一版职责

| 层 | 第一版职责 | 第一版不做什么 |
|---|---|---|
| HIR | 结构化控制流、前端语义承接、早期结构化 rewrite | 不做重型 SSA |
| Loop | 显式 canonical counted loop 视图 | 不要求覆盖所有 while |
| Affine | 只记录可证明 affine 的访问 | 不做完整 polyhedral |
| SCF | 结构化但不带 affine 数学承诺 | 不做大量独有优化 |
| CF | 平坦 CFG + SSA，承接当前大部分稳定标量 pass | 不强行一次补齐所有高级分析 |
| LIR | machine-ish AArch64 ops，最终出汇编 | 第一版不要求完整 machine optimizer 套餐 |

## 4. 为什么叫“薄骨架”

因为第一版允许：

- 多层共享底层 `Function/BasicBlock/Instr` 容器
- 用 wrapper / metadata 表示层语义
- 先让 lowering 跑通，再逐渐加厚每层表达能力

这比一开始造 6 套重量级 IR 更适合现在的节奏，也更适合 AI 施工。

## 5. 14 个稳定 pass 的处理方式

## 5.1 总原则

对现有 14 个稳定 pass：

- 不删除
- 不立刻重写算法
- 先归层
- 再适配
- 最后才考虑物理重排

## 5.2 迁移表

| Pass | 当前文件 | 第一目标层 | 第一动作 | 后续动作 |
|---|---|---|---|---|
| `TailCallElimPass` | `src/opt/passes/hir/tail_call.cpp` | HIR | 直接保留 | 后续增强结构化尾递归 |
| `Mem2RegPass` | `src/opt/passes/loop/mem2reg.cpp` | CF | 逻辑迁移 | 后续规范 SSA 构造 |
| `SimplifyPhiPass` | 同上 | CF | 直接保留 | 并入 SSA cleanup |
| `DeadPhiElimPass` | 同上 | CF | 直接保留 | 并入 SSA cleanup |
| `ConstantFoldPass` | `src/opt/passes/loop/scalar.cpp` | CF | 直接保留 | 未来补 HIR early fold |
| `CopyPropagationPass` | 同上 | CF | 直接保留 | 扩成更系统 copy cleanup |
| `DCEPass` | 同上 | CF | 直接保留 | 后续与 ADCE 分层 |
| `GEPOptimizePass` | 同上 | CF/Loop 过渡 | 保留为 transitional | 未来拆成 LoopAddressCanonicalize |
| `BitIdiomPass` | `src/rewrite/bit_idiom.cpp` | CF | 直接保留 | 未来按层拆分 |
| `IRRewritePass` | `src/rewrite/ir_rewrite.cpp` | CF | 直接保留 | 未来拆 HIR/CF 两版 |
| `ReassociatePass` | `src/opt/passes/loop/reassociate.cpp` | CF | 直接保留 | 扩成 scalar canonicalize |
| `GlobalOptPass` | `src/opt/passes/loop/global_opt.cpp` | Module/CF | 直接保留 | 独立 module pipeline |
| `IndVarSimplifyPass` | `src/opt/passes/loop/indvar.cpp` | Loop | 逻辑迁移 | 依赖 canonical loop descriptor |
| `LoopUnrollPass` | `src/opt/passes/loop/loop_opt.cpp` | Loop | 逻辑迁移 | 未来重做成本模型 |

## 6. 两个必须接受的现实

### 6.1 第一版新六层不会比旧 O1 更强

这是正常的。

第一版目标是：

- 跑通
- 不崩
- 层次清楚
- 能挂已有 pass

不是第一天就超越旧 O1。

### 6.2 第一版新六层也不应该比旧 O1 差很多

因为我们不是从零开始，而是把已有 14 个稳定 pass 当作第一批有效载荷。

## 7. demo 验收标准

第一版六层 demo 至少要覆盖：

1. 直线标量
2. `if/else + while`
3. 一个 counted loop
4. 一个二维数组 affine-like 访问
5. 至少一个稳定 pass 的真实生效

不能只用 `return 0` 当“跑通”。

## 8. cutover 条件

新六层 path 只有在以下条件满足后，才允许替换旧 O1：

1. `--six-layer-demo -O1` 能通过 demo 样例
2. 14 个稳定 pass 都已有明确层归属
3. 功能样例代表性切片无回归
4. 各层的 printer / verifier 都已就位

## 9. 给 AI 的直接施工口径

如果后续交给 AI，口径应当是：

1. 先搭六层薄骨架
2. 旧稳定 O1 保持不动
3. 14 pass 先逻辑迁移
4. 能 fallback 的必须 fallback
5. 每迁一个 pass，都要补回归验证
6. 六层相关测试按职责拆文件，不继续堆进单一测试文件

## 10. 一句话总结

这条路线不是“放弃北极星”，而是：

> **先把北极星方案做成一个 AI 能稳定施工的版本，再逐步把 14 个现有稳定 pass 迁入其中。**
