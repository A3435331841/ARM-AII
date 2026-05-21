# 编译器实现路线图

> 基于完整编译器设计方案（72 Pass）的增量实现计划。
> 注意：Phase 3-6 中大量条目属于**北极星目标结构**，不是“当前源码已经存在的完整文件清单”。
> 当前主线正在迁移到“六层薄骨架 + 14 个稳定 pass 双轨过渡”方案。

## Current Migration Status

- Legacy stable `-O1` path remains the default optimization entry.
- A six-layer thin-skeleton path is being introduced behind an internal development switch.
- Existing 14 stable passes are being remapped by layer before any large physical source-tree reorganization.

## 当前六层 demo 已落地的最小能力

- `--six-layer-demo` 已接到独立 pipeline
- `LoopFunctionView` 已可输出真实 loop metadata
- 最简单 counted loop 已可标记 `counted=true`
- `AffineFunctionView` 已可输出真实 `GEP` 访问 metadata
- `SCFFunctionView` 已可输出最小 loop region metadata
- 六层测试已按 flag / loop / affine / scf 维度拆成多个测试文件
- 以上能力目前是**薄骨架能力**，不是完整层内优化体系

> ✅ = 已完成并验证 · ⚠ = 框架/半成品 · ❌ = 未开始

---

## 总体进度

**当前：默认 `-O1` 接入 34 个 pass，six-layer demo、内部基础设施测试、`functional -O1` 100/100 与 `h_functional -O1` 40/40 已验证运行 ✅**

| Phase | 名称 | Pass 数 | 完成 | 进度 |
|:-----:|------|:-------:|:----:|:----:|
| 1 | 基础框架 | — | — | ✅ |
| 2 | 标量优化 | 8 | 8 | ✅ |
| 3 | 循环 + 重写 | 24 | 7 | ⚠ |
| 4 | 仿射 + SCF + CF | 14 | 1 | ⚠ |
| 5 | 后端硬件 | 18 | 5 | ⚠ |
| 6 | 跨层 + 验证 | 8 | 2 | ⚠ |
| **总计** | | **72** | **23** | **31.9%** |

---

## Phase 1：基础框架

**目标：编译通过，功能测试全部过关。**

| 组件 | 说明 | 状态 |
|------|------|:----:|
| frontend/ | lexer + parser + sema（完整复制） | ✅ |
| ir/hir.h | HIR 数据结构 | ✅ |
| ir/hir_builder.* | AST → HIR | ✅ |
| ir/lir.h | AArch64 指令定义 | ✅ |
| main.cpp | 入口 + -O0/-O1 参数解析 | ✅ |
| CMakeLists.txt | GLOB_RECURSE 自动发现源文件 | ✅ |
| backend/isel.cpp | 指令选择（从原 codegen.cpp 复制） | ✅ |
| backend/asm_emitter.* | 汇编文本发射 | ✅ |
| opt/pass.h | Pass 基类 + REGISTER_PASS 宏 | ✅ |
| tests/run_cases.py | 功能测试脚本 | ✅ |
| tests/bench_cases.py | 性能测试脚本 | ✅ |
| README.md | 项目文档 | ✅ |

---

## 默认 `-O1` 当前已接入（34 Pass）

| # | Pass 名称 | 文件 | 作用 | 状态 |
|:-:|-----------|------|------|:----:|
| 1 | **Mem2RegPass** | opt/passes/loop/mem2reg.cpp | Alloca/Load/Store → SSA Phi | ✅ |
| 2 | **SimplifyPhiPass** | opt/passes/loop/mem2reg.cpp | 所有入参相同的 Phi → Copy | ✅ |
| 3 | **DeadPhiElimPass** | opt/passes/loop/mem2reg.cpp | 无使用的 Phi 删除 | ✅ |
| 4 | **LowerPhiPass** | opt/passes/loop/mem2reg.cpp | Phi → 前驱块 Copy lowering | ✅ |
| 5 | **EarlyConstFoldPass** | opt/passes/hir/early_scalar.cpp | HIR 级块内常量折叠 | ✅ |
| 6 | **EarlyCSEPass** | opt/passes/hir/early_scalar.cpp | HIR 级块内公共子表达式消除 | ✅ |
| 7 | **ConstantFoldPass** | opt/passes/loop/scalar.cpp | 块内常量折叠：x+0→x, x*1→x | ✅ |
| 8 | **CopyPropagationPass** | opt/passes/loop/scalar.cpp | Copy 链折叠，死 Copy 删除 | ✅ |
| 9 | **DCEPass** | opt/passes/loop/scalar.cpp | 定点迭代死代码消除 | ✅ |
| 10 | **LoadStoreForwardPass** | opt/passes/loop/late_scalar.cpp | 块内 store→load 转发 | ✅ |
| 11 | **DeadStoreElimPass** | opt/passes/loop/late_scalar.cpp | 块内被覆盖 store 删除 | ✅ |
| 12 | **GVNPass** | opt/passes/loop/gvn.cpp | 值编号框架，当前保守 no-op | ⚠ |
| 13 | **PruneUnreachablePass** | opt/passes/cf/simplify_cfg.cpp | 第一版 SimplifyCFG：删除不可达块和纯跳转块 | ✅ |
| 14 | **GEPOptimizePass** | opt/passes/loop/scalar.cpp | 当前仅保留安全子集：trace + zero-fill → MemZero | ⚠ |
| 15 | **SynthConstArrayPass** | rewrite/const_table.cpp | 常量表静态化（窄实现） | ⚠ |
| 16 | **BitIdiomPass** | rewrite/bit_idiom.cpp | `_not/_xor` idiom | ✅ |
| 17 | **MulDivOptPass** | rewrite/mul_div_opt.cpp | 常量除法 / 取模 magic-number lowering | ✅ |
| 18 | **RotateIdiomPass** | rewrite/rotate_idiom.cpp | 乘 2/4/8 → shift lowering | ✅ |
| 19 | **IRRewritePass** | rewrite/ir_rewrite.cpp | 代数重写：x-0/x+0/x*0/x*1 | ✅ |
| 20 | **TailCallElimPass** | opt/passes/hir/tail_call.cpp | call+ret 尾调用标记 | ✅ |
| 21 | **TinyHelperInlinePass** | opt/passes/hir/helper_inline.cpp | 超小 helper 内联 | ✅ |
| 22 | **ReassociatePass** | opt/passes/loop/reassociate.cpp | 表达式重关联框架，当前近似 no-op | ⚠ |
| 23 | **SimplifyInstPass** | opt/passes/loop/simplify_inst.cpp | 代数化简安全子集 | ⚠ |
| 24 | **GlobalOptPass** | opt/passes/loop/global_opt.cpp | 死全局变量删除 | ✅ |
| 25 | **LICMPass** | opt/passes/loop/loop_opt.cpp | 窄 LICM | ⚠ |
| 26 | **LoopSimplifyPass** | opt/passes/loop/loop_simplify.cpp | 循环规范化（可处理多缺失 preheader 循环） | ⚠ |
| 27 | **IndVarSimplifyPass** | opt/passes/loop/indvar.cpp | 归纳变量检测 / 规范化框架 | ⚠ |
| 28 | **AddressRecurrencePass** | opt/passes/loop/address_recurrence.cpp | Phase C 窄实现：单 `int` 数组参数、最内层 counted loop 的真实地址递推重写 | ⚠ |
| 29 | **RMWPromotionPass** | opt/passes/loop/rmw_promotion.cpp | Phase D 窄实现：单地址 counted loop 累加器提升 | ⚠ |
| 30 | **LoopIdiomPass** | opt/passes/loop/loop_opt.cpp | Loop idiom 框架 | ⚠ |
| 31 | **LoopUnrollPass** | opt/passes/loop/loop_opt.cpp | 循环展开框架 | ⚠ |
| 32 | **RegAllocPass** | opt/passes/loop/reg_alloc.cpp | 线性扫描框架 | ⚠ |
| 33 | **CleanupPipelinePass** | opt/cleanup.cpp | 清理用 pass，当前仅最小行为 | ⚠ |
| 34 | **StatsCollectPass** | opt/stats.cpp | 统计采集框架 | ⚠ |

**未接入默认 `-O1`：** `ADCEPass`（仍偏激进）等实验/框架 pass

---

## Phase 3：待实现（18 个）

| # | Pass 名称 | 文件 | 作用 | 依赖 |
|:-:|-----------|------|------|:----:|
| 1 | **EarlyConstFold** | opt/passes/hir/const_fold.cpp | HIR 级常量折叠（结构化 IR） | — |
| 2 | **EarlyCSE** | opt/passes/hir/early_cse.cpp | 早期公共子表达式消除 | — |
| 3 | **RaiseToFor** | lowering/hir_to_loop.cpp | while(init;cond;step)→ForOp | — |
| 4 | **SROA** | opt/passes/loop/sroa.cpp | 标量替换聚合体 | CFG |
| 5 | **SCCP** | opt/passes/loop/sccp.cpp | 稀疏条件常量传播 | CFG, Dom |
| 6 | **SimplifyInst** | opt/passes/loop/simplify_inst.cpp | 代数化简 + MADD/FMADD 识别 | — |
| 7 | **FunctionAttrs** | opt/passes/loop/function_attrs.cpp | 函数属性推断 | CallGraph |
| 8 | **DeadArgElim** | opt/passes/loop/dead_arg_elim.cpp | 死参数消除 | CallGraph |
| 9 | **Inline** | opt/passes/loop/inline.cpp | 成本模型内联 | CallGraph |
| 10 | **LICM** | opt/passes/loop/licm.cpp | 循环不变代码外提 | LoopInfo |
| 11 | **LSR** | opt/passes/loop/lsr.cpp | 循环强度削减 GEP→Phi+step | LoopInfo, SCEV |
| 12 | **LoopSimplify** | opt/passes/loop/loop_simplify.cpp | 循环规范化 | LoopInfo |
| 13 | **LCSSA** | opt/passes/loop/lcssa.cpp | 循环闭式 SSA | LoopInfo |
| 14 | **LoopRotate** | opt/passes/loop/loop_rotate.cpp | while→do-while 旋转 | LoopInfo |
| 15 | **MemIdiom** | opt/passes/loop/mem_idiom.cpp | memset/memcpy NEON 降级 | LoopInfo |
| 16 | **LoopFusion** | opt/passes/loop/loop_fusion.cpp | 相同边界循环融合 | LoopInfo, Dep |
| 17 | **SynthConstArray** | rewrite/const_table.cpp | 循环常量表→全局静态 | LoopInfo |
| 18 | **RepeatedReduc** | rewrite/repeated_reduc.cpp | 重复削减外提 | — |

**当前真实状态：** `AnalysisManager` 已具备 function-scope cache 与按 key invalidate；受阻点已收窄为 loop 主线仍缺更强的 descriptor / canonicalization，而不是缓存失效机制完全不可用。

---

## Phase 4：仿射 + SCF + CF Lowering（14 个）

**目标：渐进式 Lowering 管线跑通。** 前置条件：Phase 3 分析框架稳定。

| # | Pass 名称 | 文件 | 作用 | 状态 |
|:-:|-----------|------|------|:----:|
| 1 | **LowerGEPToAffine** | lowering/loop_to_affine.cpp | GEP→AffineLoad/Store | ❌ |
| 2 | **DependenceAnalysis** | src/analysis/dependence.cpp | 基础 affine dependence edge 分析 | ✅基础实现 |
| 3 | **AffineTiling** | opt/passes/affine/tiling.cpp | 精确分块 32x32 | ❌ |
| 4 | **AffineVectorize** | opt/passes/affine/vectorize.cpp | 仿射感知 SIMD | ❌ |
| 5 | **LowerAffineToSCF** | lowering/affine_to_scf.cpp | Affine→SCF | ❌ |
| 6 | **IfConversion(SCF)** | src/opt/passes/cf/if_conversion.cpp | 最窄 diamond: if-else → Select/csel | ✅基础实现 |
| 7 | **SimplifySCF** | opt/passes/scf/simplify_scf.cpp | 空 for/常量化 if 折叠 | ❌ |
| 8 | **LICM(SCF)** | opt/passes/scf/licm_scf.cpp | SCF 层二次 LICM | ❌ |
| 9 | **ADCE(SCF)** | opt/passes/scf/adce_scf.cpp | SCF 层死代码消除 | ❌ |
| 10 | **LowerSCFToCF** | lowering/scf_to_cf.cpp | SCF→基本块（最终拍平） | ❌ |
| 11 | **SimplifyCFG** | src/opt/passes/cf/simplify_cfg.cpp | 空块删除 + 单前驱块合并 + 不可达清理 | ✅基础实现 |
| 12 | **TailMerging** | opt/passes/cf/tail_merge.cpp | 尾部相同代码合并 | ❌ |
| 13 | **JumpThreading** | src/opt/passes/cf/simplify_cfg.cpp | 最窄常量条件线程化 | ⚠窄实现 |
| 14 | **CFSink** | opt/passes/cf/cf_sink.cpp | CF 层代码下沉 | ❌ |

---

## Phase 5：后端硬件优化（18 个）

**目标：全面超越 GCC -O2。** 大部分 Pass 独立于分析框架。

| # | Pass 名称 | 文件 | 作用 | 状态 |
|:-:|-----------|------|------|:----:|
| 1 | **ISel** | backend/isel.cpp | 指令选择（MIR CF→ArmInstr） | ✅ |
| 2 | **Peephole** | backend/peephole.cpp | 汇编级窥孔：冗余 mov 消除、LDP/STP 合并 | ✅ |
| 3 | **IfConversion** | backend/hardware/ifconv.cpp | 当前已通过 codegen-level `%2` compare 链走 `tbz/tbnz` | ✅ |
| 4 | **RegAlloc** | backend/hardware/reg_alloc.cpp | 线性扫描 + 循环深度加权寄存器分配 | ⚠ 框架 |
| 5 | **LoadStoreOpt** | backend/hardware/ls_opt.cpp | ldp/stp 合并、load-hit-store 转发 | ❌ |
| 6 | **AddressMode** | backend/hardware/addr_mode.cpp | 当前已有 codegen-level immediate/scaled addressing 闭环 | ⚠ |
| 7 | **PostRASched** | backend/hardware/scheduler.cpp | A53 感知 post-RA 指令调度 | ❌ |
| 8 | **AlignOpt** | backend/hardware/alignment.cpp | 循环头 16B 对齐、跳转 8B 对齐 | ❌ |
| 9 | **Prefetch** | backend/hardware/prefetch.cpp | 软件 prfm 插入（A53 无硬件预取） | ❌ |
| 10 | **BlockLayout** | backend/hardware/block_place.cpp | 热路径连续排放、冷代码下沉 | ❌ |
| 11 | **MachineCSE** | backend/hardware/machine_cse.cpp | LIR 级公共子表达式消除 | ❌ |
| 12 | **MachineSink** | backend/hardware/machine_sink.cpp | LIR 级代码下沉 | ❌ |
| 13 | **SWPipeline** | opt/passes/loop/swp.cpp | 软件流水 prolog→kernel→epilog | ❌ |
| 14 | **LoopTiling** | backend/hardware/tiling.cpp | A53 L1 32KB 感知分块 | ❌ |
| 15 | **LoopInterchange** | src/opt/passes/loop/loop_interchange.cpp | 窄版 perfect-nest 循环交换，提高局部性 | ⚠窄实现 |
| 16 | **ProEpilogue** | backend/hardware/pro_epi.cpp | 3 模式 prologue/epilogue | ❌ |
| 17 | **AsmEmit** | backend/asm_emitter.cpp | 汇编文本发射 | ✅ |
| 18 | **AsmPeephole** | backend/asm_peephole.cpp | 汇编文本级二次窥孔 | ❌ |

---

## Phase 6：跨层 + 验证（8 个）

| # | Pass 名称 | 文件 | 作用 | 状态 |
|:-:|-----------|------|------|:----:|
| 1 | **ValueRangeProp** | opt/passes/loop/vrp.cpp | 整型范围推导 | ❌ |
| 2 | **IRVerifier** | opt/ir_verifier.cpp | terminator / phi / use-def 基本验证 | ✅ |
| 3 | **CleanupPipeline** | opt/cleanup.cpp | 清理死代码/简化 CFG | ❌ |
| 4 | **StatsCollect** | opt/stats.cpp | 统计收集 | ❌ |
| 5 | **GlobalOpt** | opt/passes/loop/global_opt.cpp | 全局变量优化 | ❌ |
| 6 | **FunctionAttrs** | opt/passes/loop/function_attrs.cpp | 函数属性推断 | ❌ |
| 7 | **DeadArgElim** | opt/passes/loop/dead_arg_elim.cpp | 死参数消除 | ❌ |
| 8 | **IOVerify** | opt/ir_verifier.cpp | 输入输出正确性验证 | ❌ |

---

## 稳定基线

```bash
# 当前默认 `-O1` pass（34 个）：
Mem2RegPass → SimplifyPhiPass → DeadPhiElimPass → LowerPhiPass →
EarlyConstFoldPass → EarlyCSEPass → ConstantFoldPass → CopyPropagationPass →
DCEPass → LoadStoreForwardPass → DeadStoreElimPass → GVNPass →
PruneUnreachablePass → GEPOptimizePass → SynthConstArrayPass → BitIdiomPass →
MulDivOptPass → RotateIdiomPass → IRRewritePass → TailCallElimPass →
TinyHelperInlinePass → ReassociatePass → SimplifyInstPass → GlobalOptPass →
LICMPass → LoopSimplifyPass → IndVarSimplifyPass → AddressRecurrencePass →
RMWPromotionPass → LoopIdiomPass → LoopUnrollPass → RegAllocPass →
CleanupPipelinePass → StatsCollectPass

# 后端：Peephole（汇编级窥孔：冗余 mov 消除 + LDP/STP 合并）

# 功能测试：
python3 tests/run_cases.py ../测试样例/functional/functional/*.sy --compiler-arg -O0
python3 tests/run_cases.py ../测试样例/functional/functional/*.sy --compiler-arg -O1
python3 tests/run_cases.py ../测试样例/functional/h_functional/*.sy --compiler-arg -O0
python3 tests/run_cases.py ../测试样例/functional/h_functional/*.sy --compiler-arg -O1
```
