# Compiler2026-ARM

SysY2022 → AArch64 编译器，面向 ARM Cortex-A53 的全面优化实现。

## 快速开始

```bash
# 构建
cmake -B build -DCMAKE_BUILD_TYPE=Release
cmake --build build

# 使用
./build/compiler -S -o output.s input.sy          # 无优化
./build/compiler -S -o output.s input.sy -O1       # 性能优化

# 测试
python3 tests/run_cases.py ../测试样例/functional/functional/*.sy --compiler-arg -O1
python3 tests/bench_cases.py ../测试样例/performance/*.sy --compiler-arg -O1 --repeat 5 --modes ours o2 o3
```

## Current Migration Status

- Legacy stable `-O1` path remains the default optimization entry.
- A six-layer thin-skeleton path is being introduced behind an internal development switch.
- The default `-O1` path currently wires 34 passes, but several loop/analysis transforms are still conservative narrow implementations rather than full-strength versions.

## 当前真实结构

```
compiler2026-arm/
├── CMakeLists.txt              ← GLOB_RECURSE 自动发现所有源文件
│
├── src/
│   ├── main.cpp                ← 入口：解析参数 + 驱动 pipeline
│   │
│   ├── frontend/               ← Level 1: AST Dialect
│   │   ├── ast.h               ← AST 节点定义
│   │   ├── lexer.h / lexer.cpp ← 词法分析
│   │   ├── parser.h / parser.cpp ← 语法分析（递归下降）
│   │   └── sema.h / sema.cpp   ← 语义分析（类型检查 + 符号表）
│   │
│   ├── ir/                     ← IR 定义与六层薄骨架 header
│   │   ├── hir.h               ← 当前稳定三地址 HIR
│   │   ├── loop_ir.h           ← Loop view（迁移中）
│   │   ├── affine_ir.h         ← Affine view（迁移中）
│   │   ├── scf_ir.h            ← SCF view（迁移中）
│   │   ├── lir.h               ← AArch64 LIR
│   │   └── layer_kind.h        ← Layer enum
│   │
│   ├── lowering/               ← 六层薄骨架 lowering skeleton
│   │   ├── lower_hir_to_loop.* 
│   │   ├── lower_loop_to_affine.*
│   │   ├── lower_affine_to_scf.*
│   │   └── lower_scf_to_cf.*
│   │
│   ├── analysis/               ← 当前已落地分析基础设施
│   │   ├── analysis_manager.h / .cpp  ← function-scope cache + invalidate
│   │   └── cfg.h / .cpp
│   │
│   ├── opt/
│   │   ├── pass.h                      ← Pass 基类 + REGISTER_PASS 宏
│   │   ├── pipeline.cpp                ← 默认 O1 pipeline（共享 function-scope analysis context）
│   │   ├── pipeline_next.*             ← 新六层 demo pipeline
│   │   ├── pipeline_groups.*           ← 14 stable pass 的归层分组
│   │   ├── ir_verifier.*               ← terminator / phi / use-def verifier
│   │   ├── passes/hir/tail_call.cpp
│   │   ├── passes/loop/mem2reg.cpp
│   │   ├── passes/loop/scalar.cpp
│   │   ├── passes/loop/reassociate.cpp
│   │   ├── passes/loop/global_opt.cpp
│   │   ├── passes/loop/indvar.cpp
│   │   ├── passes/loop/loop_opt.cpp
│   │   ├── passes/loop/loop_simplify.cpp
│   │   ├── passes/loop/gvn.cpp
│   │   ├── passes/loop/adce.cpp
│   │   ├── passes/loop/reg_alloc.cpp
│   │   └── passes/cf/simplify_cfg.cpp
│   │
│   ├── rewrite/                ← 模式匹配 Pass
│   │   ├── ir_rewrite.cpp
│   │   ├── bit_idiom.cpp
│   │   ├── mul_div_opt.cpp
│   │   └── const_table.cpp
│   │
│   ├── backend/
│   │   ├── codegen.h
│   │   ├── isel.cpp
│   │   ├── asm_emitter.h / .cpp
│   │   ├── peephole.cpp
│   │   └── hardware/ifconv.cpp
│   │
├── tests/
│   ├── run_cases.py
│   ├── bench_cases.py
│   ├── sysy_runtime_stub.c
│   ├── six_layer_test_support.py
│   ├── test_six_layer_flag.py
│   ├── test_six_layer_loop_view.py
│   ├── test_six_layer_affine_view.py
│   └── test_six_layer_scf_view.py
```

## 当前状态

**功能测试：** `functional/*.sy -O0` 100/100 ✅ `-O1` 100/100 ✅
**h_functional：** `-O0` 40/40 ✅ `-O1` 40/40 ✅
说明：`23_json.sy` / `29_long_line.sy` 在现有 `run_cases.py` 的 20 秒编译超时设置下会有噪声；当前用放宽超时的单独验证已确认可正确编译运行。
**稳定 Pass：** 默认 `-O1` 当前接入 34 个 pass（见 `workspace_atlas/20_current_project/pass_inventory.md`）
**迁移状态：** 旧稳定 O1 为默认，新六层 path 走 `--six-layer-demo`
**六层 demo：** 当前已具备 Phase F 基础能力：`DependenceAnalysis`、`IfConversionPass`、`SimplifyCFGPass`、`JumpThreadingPass`，并通过 `functional 100/100` 与 `h_functional 40/40`

---

## 当前稳定基线

当前默认 `-O1` 的 pass 资产分三类：

- **完整/稳定实现**：`Mem2RegPass`、`SimplifyPhiPass`、`DeadPhiElimPass`、`LowerPhiPass`、`EarlyConstFoldPass`、`EarlyCSEPass`、`ConstantFoldPass`、`CopyPropagationPass`、`DCEPass`、`LoadStoreForwardPass`、`DeadStoreElimPass`、`PruneUnreachablePass`、`BitIdiomPass`、`MulDivOptPass`、`RotateIdiomPass`、`IRRewritePass`、`TailCallElimPass`、`TinyHelperInlinePass`、`GlobalOptPass`
- **窄实现 / 安全子集**：`LoopSimplifyPass`、`LICMPass`、`IndVarSimplifyPass`、`AddressRecurrencePass`、`RMWPromotionPass`、`LoopIdiomPass`、`LoopUnrollPass`、`LoopInterchangePass`、`RegAllocPass`
- **保守挂接（已接主线，但当前不做或只做极弱行为）**：`GVNPass`、`GEPOptimizePass`、`ReassociatePass`、`SimplifyInstPass`、`CleanupPipelinePass`、`StatsCollectPass`

新六层 path 目前的定位是：

- 提供 `HIR -> Loop -> Affine -> SCF -> CF` 的最小可运行链路
- 输出真实 layer trace、`trip-count` 与 loop side-effect summary
- 已能对最窄合法形状做真实地址递推重写（单 `int` 数组参数、最内层 counted loop）
- 已能对最窄合法形状做真实 RMW 累加器提升（单地址、单 body counted loop）
- 已能对最窄合法形状做真实小 trip-count 完全展开（≤16、单块 counted loop）
- 已能对最窄合法形状做运行时边界零填充 → `MemZero`
- 已能对最窄合法形状做运行时边界拷贝 → `MemCopy`
- 已能对最窄 perfect nest 做真实 `LoopInterchange`（5-block 外层 / 2-block 内层、无 scalar carry）
- 六层回归测试已按层拆分，不再堆在单一测试文件中
- 暂时不宣称已经具备完整的层内优化体系

## 核心概念

### REGISTER_PASS 机制

每个 Pass 独立文件，底部一行注册。不需要改任何已有文件。

```cpp
// src/opt/passes/loop/gvn.cpp
#include "opt/pass.h"

class GVNPass : public Pass {
    StringRef name() const override { return "gvn"; }
    
    AnalysisKey requires() const override {
        return CFG | DominatorTree;
    }
    
    AnalysisKey invalidates() const override {
        return UseCount;
    }
    
    bool run(Function& func, AnalysisManager& am) override {
        auto& dom = am.get<DominatorTree>(func);
        // ... 算法实现
        return changed;
    }
};

REGISTER_PASS(GVNPass);
```

### 六层薄骨架（当前语义）

| 层级 | 保留的信息 | 作用 |
|------|-----------|------|
| HIR | 当前稳定三地址 HIR | 承接前端、早期结构化 rewrite |
| Loop | canonical loop view | 当前已能识别最窄 counted loop |
| Affine | affine-like access view | 当前已能收集 `GEP` 访问 metadata |
| SCF | structured control-flow view | 当前已能把 loop 映射成最小 region |
| CF | 平坦 CFG + SSA pass 目标层 | 当前 stable scalar pass 主要落在这里 |
| LIR | AArch64 low-level representation | 当前仍以现有 codegen 路径为主 |

### 分析失效追踪（当前真实状态）

```cpp
// AnalysisManager 现在会：
// 1. 以 function 为粒度缓存分析结果
// 2. 在切换 function 时清空缓存
// 3. 按 invalidates() 的 key 精确失效
```

## 北极星路线

下面的 Phase 1-6 是**目标态路线图**，不是“当前仓库已经完整具备这些文件与能力”的声明。

## 实施路线

### Phase 1：基础框架（Week 1-2）

**目标：功能测试全部通过。**

1. 复制 frontend/（lexer/parser/sema）到新目录
2. 复制 ir/hir.h、hir_builder.h/.cpp
3. 实现 ir/lir.h（复制现有 lir/arm.h）
4. 实现 Pass 基类 + REGISTER_PASS 宏
5. 实现 pipeline.cpp（先只跑 HIR→CF→LIR，不跑优化）
6. 实现 ISel（指令选择 mapper）
7. 实现 AsmEmit（汇编发射器）
8. 实现 main.cpp
9. 验证 功能测试全部 PASS

### Phase 2：标量优化（Week 3-4）

**目标：基础优化全部就位。**

1. 实现 analysis/ 全部 10 项分析
2. Mem2Reg + SROA（内存→SSA）
3. SCCP + GVN + GCM + ADCE + DSE（标量核心）
4. SimplifyCFG + TailMerging + JumpThreading（CFG）
5. CopyProp + SimplifyInst + Reassociate + IRRewrite（代数）
6. Inline + FunctionAttrs + DeadArgElim（函数级）
7. 验证：与 O0 对比，确认基本优化有效

### Phase 3：循环优化（Week 5-8）

**目标：循环密集型测试大幅提速。**

1. Lowering 框架：HIR→Loop→Affine→SCF→CF
2. Loop 层：LoopSimplify → LCSSA → LoopRotate
3. LICM + IndVarSimplify + LSR
4. LoopUnroll + LoopUnrollAndJam + MemIdiom
5. LoopFusion + LoopDistribute
6. LoopInterchange + LoopTiling + LoopPeeling
7. SoftwarePipeline
8. Affine 层：DependenceAnalysis + AffineTiling + AffineVectorize
9. SCF 层：IfConversion + SimplifySCF
10. ValueRangeProp
11. 验证：01_mm/matmul/conv2d/sl/h-10 等应有明显提升

### Phase 4：重写 Pass（Week 5-6，与 Phase 3 并行）

1. BitIdiom（位运算仿真识别）
2. MulDivOpt（Magic Number 全覆盖）
3. SynthConstArray（常量表静态化）
4. RepeatedReduc（重复削减外提）
5. 验证：crc/crypto/huffman 应有 3-10x 提升

### Phase 5：后端硬件优化（Week 7-8）

**目标：全面超越 GCC -O2，接近/超越 -O3。**

当前已落地的最小闭环：

1. integer `madd/msub` 融合
2. `ldp/stp` 相邻栈访问合并
3. `%2` compare-chain 的 `tbz/tbnz` 分支化简
4. 现有 codegen-level immediate/scaled addressing

仍未完整落地：

1. 真正 machine-level RA
2. post-RA scheduler
3. block layout / prefetch / alignment
4. 更一般的 if-conversion / address mode / pair memory optimization

### Phase 6：调优与交付（Week 9-10）

**目标：60 测试全部超越 GCC -O2，关键测试超越 -O3。**

1. 全面 benchmark 评分
2. 逐 Pass 调优
3. 功能测试回归检查
4. 代码清理 + 文档完善

## Pass 依赖速查

| Pass | 需要分析 | 失效分析 |
|------|---------|---------|
| Mem2Reg | CFG, DomTree | CFG, UseCount |
| SCCP | CFG, DomTree | UseCount |
| GVN | CFG, DomTree | UseCount |
| GCM | CFG, DomTree, LoopInfo | — |
| LICM | LoopInfo, DomTree, Alias | UseCount |
| IndVarSimplify | LoopInfo, SCEV | LoopInfo |
| LSR | LoopInfo, SCEV | CFG, UseCount |
| LoopUnroll | LoopInfo, BlockFreq | CFG, LoopInfo |
| LoopInterchange | LoopInfo, DepAnalysis | CFG, LoopInfo |
| LoopTiling | LoopInfo, DepAnalysis | CFG, LoopInfo |
| SWPipeline | LoopInfo, SCEV | CFG, UseCount |
| IfConversion | CFG, DomTree | CFG |
| RegAlloc | Liveness | — |
| PostRASched | — | — |
| Inline | CallGraph, UseCount, BlockFreq | CFG, UseCount |

## 硬件参考

**Cortex-A53 关键参数：**
- 8 级 in-order 双发射流水线
- L1D 32KB, L1I 32KB, L2 1MB
- NEON 128-bit (4×int32 或 4×float32)
- ldr 3-4 周期，MUL 3 周期，SDIV 4-20 周期
- FDIV 14-29 周期
- 静态分支预测（后向=取, 前向=不取）
- 支持 VFPv4 (FMADD/FMSUB)

**优化要点：**
- 软件流水（in-order 需要手动隐藏延迟）
- 循环分块 32×32（L1 32KB）
- ldp/stp 代替 ldr/str（节省指令+取指带宽）
- 消除分支为 csel（预测失败代价大）
- prfm 软件预取（无硬件预取）

## 合规说明

所有 Pass 按 IR 结构匹配，不做以下任何形式的硬编码：
- ❌ 按函数名匹配（如 "fft", "crc32"）
- ❌ 按用例名匹配
- ❌ 按文件路径匹配
- ❌ 按源代码内容匹配

BitIdiom 匹配的是数学表达式模式（`_and = a+b-(a*a*b+a-b)`），与函数名无关。这是通用优化。

## 参考资料

- Cytron et al., "Efficiently Computing SSA", TOPLAS 1991
- Cliff Click, "Global Code Motion/Global Value Numbering", PLDI 1995
- Wegman & Zadeck, "Constant Propagation with Conditional Branches", TOPLAS 1991
- compiler2026-arm/docs/references/arm.md — 完整 AArch64 优化指南
- Cortex-A53 Optimization Guide (ARM DUI 0931)
- 华为鲲鹏社区 "编译器优化那些事儿" 系列（15 篇）
