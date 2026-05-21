# compiler2026-arm 完整开发手册 — 六层 Dialect 架构

> 最后更新：2026-05-18
>
> 本文档的目标：让任何一个拿到这个项目的人，即使从未接触过编译器开发，也能明确知道「现在该做什么、怎么做、做完怎么验证」。
>
> **核心设计**：六层 Dialect 渐进式 Lowering — HIR → Loop → Affine → SCF → CF → LIR
>
> **阅读方式**：从头到尾按顺序读。每个 Phase 都依赖前一个 Phase 的产出。不要跳步。

---

## 第〇部分：你必须先理解的东西

在动手写任何代码之前，你需要理解这个编译器的架构和核心数据结构。

### 0.1 六层 Dialect 架构——编译器的灵魂

本编译器的核心设计原则是**六层 Dialect 渐进式 Lowering**——不急着把高层结构拍平，每一层保留尽可能多的结构信息，直到确实需要拍平时才降低抽象级别。

```
.sy 源码
    │
    ▼
┌─────────────────────────────────────────────────────────────┐
│  Level 0: AST                                               │
│  前端 (frontend/) 把源码变成抽象语法树                         │
│  你不需要碰这一层                                            │
└─────┬───────────────────────────────────────────────────────┘
      │
      ▼
┌─────────────────────────────────────────────────────────────┐
│  Level 1: HIR — 结构化控制流                                 │
│  WhileOp / IfOp + Alloca                                    │
│  3 个 Pass: EarlyConstFold, EarlyCSE, TailCallElim          │
│  文件: src/opt/passes/hir/                                   │
└─────┬───────────────────────────────────────────────────────┘
      │ RaiseToFor (HIR → Loop Lowering)
      │ 文件: src/lowering/lower_hir_to_loop.cpp
      ▼
┌─────────────────────────────────────────────────────────────┐
│  Level 2: Loop — 显式循环  ★ 70% 的 Pass 在这一层 ★          │
│  ForOp(iv, lb, ub, step)                                    │
│  30 个 Pass，分 10 个子阶段：                                 │
│    标量初始化 → 标量优化 → 全局值 → 清理 →                     │
│    模式匹配 → 函数级 → 值范围 → 循环不变 →                     │
│    循环变换 → 仿射变换                                        │
│  文件: src/opt/passes/loop/                                  │
└─────┬───────────────────────────────────────────────────────┘
      │ LowerGEPToAffine (Loop → Affine Lowering)
      │ 文件: src/lowering/lower_loop_to_affine.cpp
      ▼
┌─────────────────────────────────────────────────────────────┐
│  Level 3: Affine — 仿射数组访问                              │
│  AffineLoad[i*N+j] — 精确依赖分析                            │
│  3 个 Pass: DependenceAnalysis, AffineTiling, AffineVectorize│
│  文件: src/opt/passes/affine/ (待建)                         │
└─────┬───────────────────────────────────────────────────────┘
      │ LowerAffineToSCF
      │ 文件: src/lowering/lower_affine_to_scf.cpp
      ▼
┌─────────────────────────────────────────────────────────────┐
│  Level 4: SCF — 结构化控制流                                 │
│  scf.for / scf.if / scf.yield — 拍平前最后优化               │
│  4 个 Pass: IfConversion, SimplifySCF, LICM, ADCE           │
│  文件: src/opt/passes/scf/ (待建)                            │
└─────┬───────────────────────────────────────────────────────┘
      │ LowerSCFToCF
      │ 文件: src/lowering/lower_scf_to_cf.cpp
      ▼
┌─────────────────────────────────────────────────────────────┐
│  Level 5: CF — 平坦基本块                                    │
│  最终拍平后的 CFG                                            │
│  6 个 Pass: SimplifyCFG, TailMerging, JumpThreading,        │
│             ControlFlowSink, ADCE                           │
│  文件: src/opt/passes/cf/                                    │
└─────┬───────────────────────────────────────────────────────┘
      │ ISel (指令选择)
      │ 文件: src/backend/isel.cpp
      ▼
┌─────────────────────────────────────────────────────────────┐
│  Level 6: LIR — AArch64 后端                                │
│  18 个 Pass: ISel, IfConversion, AddressMode, LoadStoreOpt, │
│  MachineCSE, MachineSink, RegAlloc, PostRASched, AlignOpt,  │
│  Prefetch, BlockPlacement, Peephole(10类), ProEpilogue,     │
│  AsmEmit, AsmPeephole                                       │
│  文件: src/backend/                                          │
└─────┬───────────────────────────────────────────────────────┘
      │
      ▼
   输出 .s 文件 (AArch64 汇编)
```

**为什么要六层而不是一层？**

想象你要优化矩阵乘法的循环交换（`i-j-k` 变成 `i-k-j`）：
- 在 CF 层（平坦基本块）做：你需要先从 CFG 中反推出循环结构，识别嵌套关系，重建循环边界——大约 300 行代码
- 在 Loop 层（显式 ForOp）做：直接交换两个 ForOp 的 iv/lb/ub——大约 30 行代码

**核心原则：不急着拍平。在高层做变换，低层只负责拍平。**

### 0.2 当前实现状态 vs 目标架构

| 层级 | 目标 Pass 数 | 已实现 | 状态 |
|------|:-----------:|:------:|------|
| HIR (Level 1) | 3 | 3 | ✅ 基本完成 |
| Loop (Level 2) | 30 | ~15 | ⚠ 核心层，大量工作 |
| Affine (Level 3) | 3 | 0 | ❌ 待建（Lowering 框架已有） |
| SCF (Level 4) | 4 | 0 | ❌ 待建（Lowering 框架已有） |
| CF (Level 5) | 6 | 1 | ⚠ 只有 PruneUnreachable |
| LIR (Level 6) | 18 | 3 | ⚠ ISel + Peephole 可用 |
| **总计** | **72** | **~22** | 开发进度 ~30% |

**当前有两条 Pipeline 路径**：

1. **flat 34-pass pipeline**（默认 `-O1`）：定义在 `src/opt/pipeline.cpp`
   - 把所有 Pass 排成一条直线执行
   - 每个 Pass 执行前临时构建 LoopView，执行后清除
   - 这是当前实际工作的路径

2. **六层 demo pipeline**（`--six-layer-demo`）：定义在 `src/opt/pipeline_next.cpp`
   - 按 HIR → Loop → Affine → SCF → CF 的正确顺序执行
   - 每层之间调用对应的 Lowering
   - 这是目标架构的原型

**开发方向**：逐步把 flat pipeline 中的 Pass 迁移到六层 pipeline，最终让六层 pipeline 成为默认路径。

### 0.3 核心数据结构——HIR

所有优化 Pass 操作的对象就是 HIR。定义在 `src/ir/hir.h`。

**hir::Module**（整个编译单元）
```
Module
 ├── funcs: vector<Function>     ← 所有函数
 ├── globals: vector<pair<name, Type>>  ← 全局变量声明
 ├── globalInits: vector<pair<name, vector<int32_t>>>  ← 全局变量初始化值
 └── stringLiterals: vector<string>
```

**hir::Function**（一个函数）
```
Function
 ├── name: string                ← 函数名，如 "main"
 ├── retType: Type               ← 返回类型
 ├── paramTypes: vector<Type>    ← 参数类型列表
 ├── paramRegs: vector<int>      ← 每个参数对应的虚拟寄存器号
 ├── blocks: vector<BasicBlock>  ← 基本块列表（block[0] 是入口）
 ├── allocas: vector<pair<name, int>>  ← 局部变量分配
 └── globals: ...
```

**hir::BasicBlock**（一个基本块）
```
BasicBlock
 ├── label: string               ← 块标签，如 "entry", "while.cond"
 └── instrs: vector<Instr>       ← 指令列表（最后一条一定是 Br/CondBr/Ret）
```

**hir::Instr**（一条指令）——这是你最常打交道的结构
```
Instr
 ├── op: Op              ← 操作类型（Add, Mul, Load, Store, GEP, Br, ...）
 ├── dest: int            ← 结果写入哪个虚拟寄存器（-1 表示无结果）
 ├── args: vector<int>    ← 操作数的虚拟寄存器号列表
 ├── imm: int32_t         ← 立即数（Copy imm=5 表示常量 5）
 ├── fImm: float          ← 浮点立即数
 ├── label: string        ← 跳转目标标签（Br/CondBr 用）
 ├── strVal: string       ← 字符串值（GlobalAddr 用来存全局变量名）
 ├── funcName: string     ← Call 调用的函数名
 └── phi_labels: vector<string>  ← Phi 节点的来源块标签
```

**举个具体例子**——`int x = a + b` 在 IR 中大概是：
```
Instr{ op=Op::Add, dest=5, args={3, 4} }
// 意思是：虚拟寄存器 %5 = 虚拟寄存器 %3 + 虚拟寄存器 %4
```

**所有 Op 操作类型**（你需要知道的）：

| 类别 | Op | 含义 | args 格式 |
|------|-----|------|-----------|
| 算术 | Add, Sub, Mul, SDiv, SRem | 整数加减乘除取余 | args={左操作数, 右操作数} |
| 浮点 | FAdd, FSub, FMul, FDiv | 浮点加减乘除 | args={左, 右} |
| 比较 | IEq, INe, ILt, ILe, IGt, IGe | 整数比较 | args={左, 右} |
| 逻辑 | And, Or, Xor, Not | 位运算 | args={左, 右} 或 args={操作数} |
| 内存 | Alloca | 分配栈空间 | imm=大小 |
| 内存 | Load | 从地址读值 | args={地址寄存器} |
| 内存 | Store | 写值到地址 | args={地址寄存器, 值寄存器} |
| 内存 | GEP | 地址计算 | args={基址, 偏移} |
| 内存 | MemZero | 内存清零 | args={基址}, imm=字节数 |
| 控制流 | Br | 无条件跳转 | label=目标块标签 |
| 控制流 | CondBr | 条件跳转 | args={条件寄存器}, label=true块, falseBranch=false块 |
| 控制流 | Ret | 返回 | args={返回值} 或 args={} |
| 调用 | Call | 函数调用 | args={参数们}, funcName=函数名 |
| 调用 | SysYCall | 运行时库调用 | 同 Call |
| SSA | Phi | φ 节点 | args={各来源值}, phi_labels={各来源块标签} |
| SSA | Copy | 拷贝/常量 | args={源} 或 args={} + imm=常量值 |
| 地址 | GlobalAddr | 全局变量地址 | strVal=变量名 |
| 转换 | SIToFP, FPToSI | 整数↔浮点转换 | args={源} |
| 选择 | Select | 条件选择 | args={条件, 真值, 假值} |

**最重要的理解**：
- `Copy` 有两种用法：
  - `Copy args={3}` → 拷贝寄存器 %3 的值
  - `Copy args={} imm=42` → 生成常量 42
- `GEP` 做的是 `基址 + 偏移 * 4`（元素大小是 4 字节）
- `Store args={地址, 值}`——注意顺序是先地址后值

### 0.4 Pass 的编写模式

每个 Pass 都是一个继承 `Pass` 基类的类。定义在 `src/opt/pass.h`。

**最小 Pass 模板**：
```cpp
#include "opt/pass.h"
#include "ir/hir.h"

using namespace hir;

class MyNewPass : public Pass {
public:
    std::string name() const override { return "my-new-pass"; }
    AnalysisKey requires() const override { return AnalysisKey::None; }
    AnalysisKey invalidates() const override { return AnalysisKey::UseCount; }

    bool run(Function& func, AnalysisManager& am) override {
        bool changed = false;
        for (auto& block : func.blocks) {
            for (auto& inst : block.instrs) {
                // 在这里做你的变换
            }
        }
        return changed;
    }
};

REGISTER_PASS(MyNewPass);
```

**可用的 AnalysisKey**（用 `|` 组合）：
- `AnalysisKey::None` — 不需要/不影响任何分析
- `AnalysisKey::CFG` — 控制流图（前驱/后继关系）
- `AnalysisKey::DominatorTree` — 支配树
- `AnalysisKey::LoopInfo` — 循环信息
- `AnalysisKey::UseCount` — 使用计数

**使用分析结果的方法**：
```cpp
bool run(Function& func, AnalysisManager& am) override {
    auto& cfg = am.get<CFGAnalysis>(func);
    // cfg.succs[i] — 块 i 的后继列表
    // cfg.preds[i] — 块 i 的前驱列表

    auto& dom = am.getWithDep<DominatorAnalysis>(func, cfg);
    // dom.dominates(a, b) — 块 a 是否支配块 b
}
```

**把新 Pass 挂到 pipeline**：

根据你的 Pass 属于哪一层，编辑 `src/opt/pipeline_groups.cpp` 的对应分组：
```cpp
// HIR 层
std::vector<std::string> PipelineGroups::hirPasses() {
    return {"TailCallElimPass", "TinyHelperInlinePass",
            "EarlyConstFoldPass", "EarlyCSEPass"};
}

// Loop 层
std::vector<std::string> PipelineGroups::loopPasses() {
    return {"LICMPass", "IndVarSimplifyPass", "AddressRecurrencePass",
            "LoopIdiomPass", "LoopUnrollPass", "RegAllocPass"};
}

// CF 层
std::vector<std::string> PipelineGroups::cfPasses() {
    return {"Mem2RegPass", "SimplifyPhiPass", /* ... */ "StatsCollectPass"};
}
```

同时在 flat pipeline（`pipeline.cpp` 的 `Pipeline::all()`）中也加一行注册，保持两条路径一致。

### 0.5 循环描述符（CanonicalLoop）

定义在 `src/ir/loop_ir.h`。框架在执行每个 Pass 前自动构建循环视图。

```
CanonicalLoop
 ├── header: int          ← 循环头块索引
 ├── preheader: int       ← 循环前导块索引
 ├── latch: int           ← 回边块索引
 ├── exit: int            ← 循环出口块索引
 ├── body_entry: int      ← 循环体第一个块索引
 ├── depth: int           ← 嵌套深度（最外层=1）
 ├── is_counted: bool     ← 是否为计数循环
 ├── index_reg: int       ← 归纳变量寄存器号
 ├── index_addr_reg: int  ← 归纳变量栈地址寄存器
 ├── init_reg: int        ← 初始值寄存器
 ├── bound_reg: int       ← 上界寄存器
 ├── step_imm: int        ← 步长
 ├── exact_trip_count: int ← 已知迭代次数（-1 = 运行时）
 ├── region_blocks: vector<int>  ← 循环包含的所有块
 ├── has_call_side_effect: bool
 └── has_memory_write: bool
```

**在 Pass 中使用**：
```cpp
const auto* view = loop::getLoopView(func);
if (!view) return false;
for (const auto& loop : view->loops) {
    if (!loop.is_counted) continue;
    auto& bodyBlock = func.blocks[loop.body_entry];
    // ...
}
```

### 0.6 项目目录结构——按六层组织

```
compiler2026-arm/
├── src/
│   ├── main.cpp                    ← 编译器入口
│   ├── frontend/                   ← Level 0: AST（不需要改）
│   │   ├── lexer.h / lexer.cpp
│   │   ├── parser.h / parser.cpp
│   │   └── sema.h / sema.cpp
│   ├── ir/                         ← 六层 Dialect 定义
│   │   ├── hir.h                   ← Level 1: HIR 核心结构
│   │   ├── hir_builder.h           ← AST → HIR
│   │   ├── loop_ir.h               ← Level 2: CanonicalLoop
│   │   ├── affine_ir.h             ← Level 3: Affine 结构
│   │   ├── scf_ir.h                ← Level 4: SCF 结构
│   │   ├── loop_registry.h         ← 循环视图全局注册
│   │   └── common.h                ← 类型系统
│   ├── lowering/                   ← 四个层间 Lowering
│   │   ├── lower_hir_to_loop.cpp   ← Level 1→2
│   │   ├── lower_loop_to_affine.cpp← Level 2→3
│   │   ├── lower_affine_to_scf.cpp ← Level 3→4
│   │   └── lower_scf_to_cf.cpp     ← Level 4→5
│   ├── analysis/                   ← 分析 Pass
│   │   ├── analysis_manager.h/cpp
│   │   └── cfg.h/cpp               ← CFG + 支配树
│   ├── opt/                        ← 优化 Pass
│   │   ├── pass.h                  ← Pass 基类 + 注册宏
│   │   ├── pipeline.cpp            ← flat 34-pass（当前默认）
│   │   ├── pipeline_next.cpp       ← 六层 demo（目标路径）
│   │   ├── pipeline_groups.cpp     ← 按层分组的 Pass 列表
│   │   ├── ir_verifier.h/cpp       ← IR 验证
│   │   └── passes/
│   │       ├── hir/                ← Level 1 (3 Pass)
│   │       │   ├── early_scalar.cpp
│   │       │   ├── tail_call.cpp
│   │       │   └── helper_inline.cpp
│   │       ├── loop/               ← Level 2 (目标 30 Pass)
│   │       │   ├── scalar.cpp          ← ConstFold+CopyProp+DCE+GEPOpt
│   │       │   ├── late_scalar.cpp     ← LoadStoreForward+DeadStoreElim
│   │       │   ├── gvn.cpp             ← GVN (✅ 已修复)
│   │       │   ├── mem2reg.cpp         ← Mem2Reg+Phi 系列
│   │       │   ├── loop_opt.cpp        ← LICM+LoopUnroll+LoopIdiom
│   │       │   ├── loop_simplify.cpp   ← 循环规范化 (⚠ 骨架)
│   │       │   ├── indvar.cpp          ← IndVar 简化
│   │       │   ├── address_recurrence.cpp ← 地址递推 (⚠ 框架)
│   │       │   ├── reassociate.cpp     ← 重关联 (⚠ 骨架)
│   │       │   ├── simplify_inst.cpp
│   │       │   ├── global_opt.cpp
│   │       │   ├── reg_alloc.cpp       ← RA (⚠ 框架)
│   │       │   └── adce.cpp            ← ADCE (未挂接)
│   │       └── cf/                 ← Level 5
│   │           └── simplify_cfg.cpp
│   ├── rewrite/
│   │   └── ir_rewrite.cpp          ← 代数重写
│   └── backend/                    ← Level 6: LIR
│       ├── codegen.h
│       ├── isel.cpp                ← ISel (1518 行)
│       └── peephole.cpp            ← 窥孔优化
├── tests/
│   ├── run_cases.py                ← 功能测试
│   ├── bench_cases.py              ← 性能测试
│   └── sysy_runtime_stub.c
├── scripts/
│   ├── regression_check.sh
│   └── bisect_pass.sh
└── CMakeLists.txt
```

### 0.7 怎么编译、怎么测试、怎么调试

**所有操作都在 WSL 终端里执行**（不是 Windows CMD）。

**编译**：
```bash
cd /mnt/c/Users/34353/Desktop/arm_xjx/compiler2026-arm/build
cmake .. -DCMAKE_BUILD_TYPE=Release
make -j$(nproc)
```

**编译单个测试用例**：
```bash
# 1. 编译 .sy → .s
./compiler -S -o /tmp/test.s /mnt/c/Users/34353/Desktop/arm_xjx/测试样例/functional/functional/000_main.sy -O1

# 2. 链接
aarch64-linux-gnu-gcc -static -o /tmp/test /tmp/test.s ../tests/sysy_runtime_stub.o

# 3. 执行
qemu-aarch64 /tmp/test
echo $?
```

**批量功能测试**：
```bash
cd /mnt/c/Users/34353/Desktop/arm_xjx/compiler2026-arm

# functional 100 个用例
python3 tests/run_cases.py ../测试样例/functional/functional/*.sy --compiler-arg -O1

# h_functional 40 个用例
python3 tests/run_cases.py ../测试样例/functional/h_functional/*.sy --compiler-arg -O1

# performance 正确性
python3 tests/run_cases.py ../测试样例/performance/*.sy --compiler-arg -O1
```

**性能测试**：
```bash
# 跑特定家族
python3 tests/bench_cases.py ../测试样例/performance/sl*.sy \
  --compiler-arg -O1 --repeat 3 --modes ours o2

# 全量跑分
python3 tests/bench_cases.py ../测试样例/performance/*.sy \
  --compiler-arg -O1 --repeat 3 --modes ours o2 o3
```

**调试定位**：
```bash
# 限制 Pass 数量
COMPILER_MAX_PASSES=11 ./build/compiler -S -o /tmp/test.s test.sy -O1

# 自动二分
bash scripts/bisect_pass.sh /path/to/failing_test.sy

# 六层 demo 模式（带 verbose）
./build/compiler -S -o /tmp/test.s test.sy --six-layer-demo 2>&1 | head -50
```

### 0.8 72 Pass 总览——按六层分布

这是目标架构中完整的 72 个 Pass 列表。标 ✅ 的已实现，标 ⚠ 的是骨架/框架，标 ❌ 的待建。

| 层级 | Pass 数 | Pass 列表 |
|------|:-------:|-----------|
| **HIR (Level 1)** | 3 | ✅EarlyConstFold · ✅EarlyCSE · ✅TailCallElim |
| **↓ RaiseToFor** | 1 | ✅HIR→Loop Lowering |
| **Loop 标量初始化** | 3 | ✅Mem2Reg · ❌SROA · ✅GlobalOpt |
| **Loop 标量优化** | 3 | ❌SCCP · ⚠SimplifyInst · ⚠Reassociate |
| **Loop 全局值** | 2 | ✅GVN · ❌GCM |
| **Loop 清理** | 3 | ✅DeadStoreElim · ✅CopyProp · ⚠ADCE |
| **Loop 模式匹配** | 5 | ✅IRRewrite · ✅BitIdiom · ✅MulDivOpt · ✅SynthConstArray · ❌RepeatedReduc |
| **Loop 函数级** | 3 | ❌FunctionAttrs · ❌DeadArgElim · ✅TinyHelperInline |
| **Loop 循环不变** | 4 | ❌ValueRangeProp · ⚠LICM · ⚠IndVarSimplify · ❌LSR · ❌LoopSink |
| **Loop 循环变换** | 8 | ⚠LoopSimplify · ❌LCSSA · ❌LoopRotate · ⚠LoopUnroll · ❌UnrollAndJam · ✅MemIdiom · ❌LoopFusion · ❌LoopDistribute |
| **Loop 仿射变换** | 4 | ⚠LoopInterchange · ❌LoopTiling · ❌LoopPeeling · ❌SoftwarePipeline |
| **Affine (Level 3)** | 3 | ✅DependenceAnalysis · ❌AffineTiling · ❌AffineVectorize |
| **↓ Affine→SCF→CF** | 2 | ✅LowerAffineToSCF · ✅LowerSCFToCF |
| **SCF (Level 4)** | 4 | ✅IfConversion · ❌SimplifySCF · ❌LICM · ❌ADCE |
| **CF (Level 5)** | 5 | ✅PruneUnreachable · ✅SimplifyCFG · ❌TailMerging · ✅JumpThreading · ❌ControlFlowSink |
| **LIR 后端 (Level 6)** | 18 | ✅ISel · ❌IfConversion · ❌AddressMode · ❌LoadStoreOpt · ❌MachineCSE · ❌MachineSink · ⚠RegAlloc · ❌PostRASched · ❌AlignOpt · ❌Prefetch · ❌BlockPlacement · ✅Peephole · ❌ProEpilogue · ✅AsmEmit · ❌AsmPeephole |
| **跨层** | 3 | ✅IRVerifier · ✅CleanupPipeline · ✅StatsCollect |
| **总计** | **72** | ✅~22 已实现 · ⚠~7 骨架 · ❌~43 待建 |

### 0.9 21 阶段 Pipeline 编排

这是目标架构中的完整 Pipeline 执行顺序，21 个阶段从高层到低层依次执行：

```
// ── HIR（结构化控制流保留）──
 1: ①  hir-early       EarlyConstFold, EarlyCSE, TailCallElim
 2: ②  raise-to-for    RaiseToFor                         → 进入 Loop 层

// ── Loop 层主力优化区（30 Pass，10 个子阶段）──
 3: ③  loop-init       Mem2Reg, SROA, GlobalOpt            → 内存→SSA
 4: ④  loop-scalar     SCCP, SimplifyInst, Reassociate     → 标量简化
 5: ⑤  loop-global     GVN, GCM                            → 全局值编号
 6: ⑥  loop-clean      DSE, CopyProp, ADCE                 → 清理
 7: ⑦  loop-rewrite    IRRewrite, BitIdiom, MulDivOpt,     → 模式匹配
                        SynthConstArray, RepeatedReduc
 8: ⑧  loop-func       FunctionAttrs, DeadArgElim, Inline  → 函数级
 9: ⑨  loop-vrp        ValueRangeProp                      → 值范围
10: ⑩  loop-opt        LICM, IndVarSimplify, LSR, LoopSink → 循环不变
11: ⑪  loop-trans      LoopSimplify, LCSSA, LoopRotate,    → 循环变换
                        LoopUnroll, UnrollAndJam,
                        MemIdiom, LoopFusion, LoopDistribute
12: ⑫  loop-xchg       LoopInterchange, LoopTiling,        → 仿射变换
                        LoopPeeling, SoftwarePipeline

// ── Affine 层（精确依赖分析）──
13: ⑬  affine          LowerGEPToAffine,                   → 进入 Affine
                        DependenceAnalysis,
                        AffineTiling, AffineVectorize

// ── SCF 层（拍平前结构化优化）──
14: ⑭  scf             LowerAffineToSCF,                   → 进入 SCF
                        IfConversion, SimplifySCF,
                        LICM, ADCE

// ── CF 层（平坦基本块）──
15: ⑮  flatten         LowerSCFToCF,                       → 最终拍平
                        SimplifyCFG, TailMerging,
                        JumpThreading, ControlFlowSink, ADCE

// ── LIR 后端（AArch64, 18 Pass）──
16: ⑯  isel            ISel                                → 指令选择
17: ⑰  lir-opt         IfConversion, AddressMode,          → 硬件优化
                        LoadStoreOpt, MachineCSE, MachineSink
18: ⑱  ra              RegAlloc                            → 寄存器分配
19: ⑲  post-ra         PostRASched, AlignOpt,              → 调度+对齐
                        Prefetch, BlockPlacement
20: ⑳  peephole        Peephole, AsmPeephole               → 窥孔
21: ㉑  final           ProEpilogue, AsmEmit,               → 发射
                        IRVerifier, CleanupPipeline, Stats
```

### 0.10 Benchmark → 关键 Pass 映射（按层标注）

| 测试 | 瓶颈 | 关键 Pass (所属层) | 预期提升 |
|------|------|-------------------|---------|
| **fft** | 递归 multiply + mod | **Inline**(Loop⑧) · **MulDivOpt**(Loop⑦) · LoopUnroll(Loop⑪) · SWPipeline(Loop⑫) | **5-12x** |
| **matmul** | k-i-j 循环序 + 无分块 | **LoopInterchange**(Loop⑫) · **LoopTiling**(Loop⑫) · AffineVectorize(Affine⑬) | **4-10x** |
| **conv2d** | 6 嵌套 + K=5 | LoopUnroll(Loop⑪) · AffineVectorize(Affine⑬) · **MulDivOpt**(Loop⑦) | **4-6x** |
| **crc** | 32 步位仿真 | **BitIdiom**(Loop⑦) · Inline(Loop⑧) | **3-10x** |
| **crypto** | 算术仿真 xor/not + 64 轮 | **BitIdiom**(Loop⑦) · LoopUnroll(Loop⑪) · GCM(Loop⑤) | **3-6x** |
| **huffman** | 位仿真 + 解码表 | **BitIdiom**(Loop⑦) · SynthConstArray(Loop⑦) | **2-4x** |
| **sl** | 864MB 缓存缺陷 | **LoopTiling**(Loop⑫) · **Prefetch**(LIR⑲) · LSR(Loop⑩) | **3-5x** |
| **transpose** | 缓存自驱逐 | **LoopTiling**(Loop⑫) · **Prefetch**(LIR⑲) · IfConversion(SCF⑭) | **2-3x** |
| **h-5 (LU)** | O(n³) 内层规约 | LoopUnroll(Loop⑪) · LoopTiling(Loop⑫) · GVN(Loop⑤) | **2-3x** |
| **h-1/4/9** | 多模数除法 | Inline(Loop⑧) · **MulDivOpt**(Loop⑦) · GVN(Loop⑤) | **2-3x** |

### 0.11 当前性能差距和根因

| 热点用例 | 我们 (ms) | GCC -O2 (ms) | 差距 | 根因 |
|----------|----------:|------------:|-----:|------|
| sl1 | ~55,585 | ~4,189 | **13.3x** | `a[i*600*600+j*600+k]` 每次重算地址 |
| transpose0 | ~77,241 | ~7,845 | **9.8x** | `matrix[i*rowsize+j]` 每次重算地址 |
| matmul1 | 超时 | ~44,502 | **>4x** | 地址递推 + 累加器未提升 |

**根因链——为什么比 GCC 慢 5-13 倍**：
```
for (j=0; j<n; j++)
    sum += a[i*n + j];    ← SysY 典型热点

我们每次内层迭代（10 条指令）：
  1. Load i 从栈
  2. Load n 从栈
  3. mul  w8, w_i, w_n      ← 每次都重算 i*n
  4. Load j 从栈
  5. add  w9, w8, w_j       ← i*n + j
  6. lsl  w10, w9, #2       ← (i*n+j) * 4
  7. ldr  w11, [base, w10]  ← 读 a[i*n+j]
  8. Load sum 从栈
  9. add  w12, w11, w_sum
  10. Store sum 到栈

GCC -O2 每次内层迭代（2 条指令）：
  1. ldr  w11, [x_ptr], #4  ← ptr 递推，+4
  2. add  w_sum, w_sum, w11 ← sum 在寄存器，不碰栈

需要做的三件事（对应 Loop 层的三个子阶段）：
  1. 地址递推：i*n+j → ptr += 4         → Phase C (Loop⑩ loop-opt)
  2. 累加器提升：sum 从栈→寄存器         → Phase D (Loop⑩ loop-opt)
  3. 循环规范化：让上面两个能稳定匹配     → Phase B (Loop⑪ loop-trans)
```

### 0.12 Cortex-A53 硬件特性——所有优化的硬约束

| A53 特性 | 对应优化 Pass (层) | 策略 |
|----------|-------------------|------|
| in-order 双发射 | PostRASched (LIR⑲) | ldr 提前 3-4 周期 |
| L1D 32KB | LoopTiling (Loop⑫) | 32×32 tile = 4096 int × 2 = 32KB |
| 无硬件预取 | Prefetch (LIR⑲) | prfm pldl1keep, stride 检测 |
| 分支预测 ≤4 条 | IfConversion (SCF⑭) | 分支→csel |
| ldp/stp = 1 条 | LoadStoreOpt (LIR⑰) | 相邻 ldr/str 合并 |
| SDIV 4-20 周期 | MulDivOpt (Loop⑦) | magic number 除法 |
| NEON 128bit | AffineVectorize (Affine⑬) | VF=4, 4×int32 |

### 0.13 硬性约束

1. **禁止**根据函数名 / 变量名 / 文件名 / benchmark 名做特殊优化
2. **`-O1` 是唯一的优化级别**——所有优化都挂在 `-O1` pipeline 上
3. **目标硬件**：Cortex-A53（顺序双发射、无硬件预取、L1D 32KB）
4. **SysY 语言**：C 子集，只有 int / float / 数组，无指针、无 struct
5. **每改一行代码，都必须跑功能测试确认不破坏正确性**

---

## Phase A：正确性修复 + 安全网 ✅ 已完成

> 所属层：跨层（Loop⑤ GVN + 基础设施）
>
> 完成于 2026-05-18，记录在这里作为参考。

### A.1 做了什么

**问题**：`optimization_scheduling1/2/3` 三个测试在 `-O1` 下输出错误。

**根因**：`src/opt/passes/loop/gvn.cpp` 的 GVN Pass 没有把 `Load`/`Store`/`SysYCall`/`MemZero`/`MemSet` 排除在值编号之外——两条 `Load %5` 中间有 `Store %5, %new_value`，GVN 仍认为第二次 Load 等于第一次。

**修复**（gvn.cpp 第 51 行）：
```cpp
// 修复前：
if (inst.op == Op::Phi || inst.op == Op::Call || inst.op == Op::Alloca)
    continue;

// 修复后：
if (inst.op == Op::Phi || inst.op == Op::Call || inst.op == Op::Alloca ||
    inst.op == Op::Load || inst.op == Op::Store ||
    inst.op == Op::SysYCall || inst.op == Op::MemZero || inst.op == Op::MemSet)
    continue;
```

### A.2 同时做的基础设施

1. **`pipeline.cpp` 增加 `COMPILER_MAX_PASSES` 环境变量**——限制 Pass 数量用于调试
2. **`scripts/regression_check.sh`**——一键回归测试
3. **`scripts/bisect_pass.sh`**——逐 Pass 二分定位 bug

### A.3 验证结果

```
optimization_scheduling 1/2/3: PASS ✅
functional 100/100 (O1): PASS ✅
h_functional 40/40 (O1): PASS ✅
```

### A.4 经验教训

- **所有操作内存的指令（Load/Store/Call/SysYCall/MemZero/MemSet）都不能参与纯值层面的优化**
- **碰到正确性 bug，第一步是用 `COMPILER_MAX_PASSES` 或 `bisect_pass.sh` 二分定位**
- **每次修改后必须立刻跑 `regression_check.sh`**

---

## Phase B：循环规范化（Loop 层 ⑪ loop-trans）

> 所属层：**Level 2 Loop** — 阶段 ⑪ loop-trans
>
> 预计工作量：2-3 天
>
> **为什么必须先做**：后面的地址递推（Phase C）和累加器提升（Phase D）都需要可靠地找到循环的 preheader、body、latch、exit。当前 `LoopSimplifyPass` 是空壳。

### B.1 在六层架构中的位置

```
Stage ⑪ loop-trans:
  LoopSimplify  ← 本 Phase 的核心任务
  LCSSA          (后续扩展)
  LoopRotate     (后续扩展)
  LoopUnroll     (Phase E)
  ...
```

`LoopSimplifyPass` 是 Loop 层循环变换子阶段的第一个 Pass。它的职责是把循环规范化为标准形式，让后续所有循环 Pass 可以假设统一的循环结构。

### B.2 你要改的文件

```
主要修改：src/opt/passes/loop/loop_simplify.cpp （当前 51 行 → 目标 ~250 行）
可能微调：src/lowering/lower_hir_to_loop.cpp
新建测试：tests/test_loop_simplify.py
```

### B.3 当前 LoopSimplifyPass 长什么样

```cpp
class LoopSimplifyPass : public Pass {
public:
    std::string name() const override { return "loop-simplify"; }
    AnalysisKey requires() const override { return AnalysisKey::CFG; }
    AnalysisKey invalidates() const override {
        return AnalysisKey::CFG | AnalysisKey::DominatorTree |
               AnalysisKey::LoopInfo | AnalysisKey::UseCount;
    }

    bool run(Function& func, AnalysisManager& am) override {
        auto& cfg = am.get<CFGAnalysis>(func);
        bool changed = false;
        // ... 只是检测了循环头，什么也没改 ...
        changed = true;  // 骗框架说改了
        return changed;
    }
};
```

**问题**：它什么都没做。没有真正插入 preheader，没有规范化 latch。

### B.4 需要实现什么

#### B.4.1 Preheader 插入

**什么是 Preheader**：循环头（header）的唯一非回边前驱。确保循环入口只有一个来源。

**为什么需要**：后续所有循环优化都需要在「循环开始前」插入初始化代码（地址递推的初始地址、累加器初始值）。没有 preheader 就无处插入。

**什么时候需要插入新 preheader**：当 header 有多个非回边前驱时。

**实现步骤**：
```
输入:
  header 块索引 = h
  前驱列表 = [p1, p2, ..., latch1, latch2, ...]
  其中 pi < h 是前向边，latchi >= h 是回边

如果前向边前驱只有 1 个：不需要做
如果前向边前驱 > 1 个：
  1. 创建新块 preheader，标签 = header.label + "_ph"
  2. preheader 最后一条指令是 Br 跳到 header
  3. 所有前向边前驱的跳转目标从 header 改为 preheader
  4. header 中 Phi 节点的前向边标签改为 preheader 的标签
  5. 新块插到 func.blocks 中 header 之前
```

**具体代码框架**：
```cpp
bool run(Function& func, AnalysisManager& am) override {
    auto& cfg = am.get<CFGAnalysis>(func);
    bool changed = false;

    for (size_t bi = 1; bi < func.blocks.size(); ++bi) {
        bool hasBackEdge = false;
        std::vector<int> forwardPreds;
        std::vector<int> backPreds;

        for (int p : cfg.preds[bi]) {
            if (static_cast<size_t>(p) >= bi) {
                hasBackEdge = true;
                backPreds.push_back(p);
            } else {
                forwardPreds.push_back(p);
            }
        }

        if (!hasBackEdge) continue;
        if (forwardPreds.size() <= 1) continue;

        // 创建 preheader
        BasicBlock preheader;
        preheader.label = func.blocks[bi].label + "_ph";
        Instr br;
        br.op = Op::Br;
        br.label = func.blocks[bi].label;
        preheader.instrs.push_back(std::move(br));

        // 改前向前驱的跳转目标
        for (int p : forwardPreds) {
            auto& predBlock = func.blocks[p];
            for (auto& inst : predBlock.instrs) {
                if (inst.label == func.blocks[bi].label)
                    inst.label = preheader.label;
                // CondBr 还要改 falseBranch
            }
        }

        // 更新 Phi 标签
        for (auto& inst : func.blocks[bi].instrs) {
            if (inst.op != Op::Phi) continue;
            for (size_t li = 0; li < inst.phi_labels.size(); ++li) {
                for (int p : forwardPreds) {
                    if (inst.phi_labels[li] == func.blocks[p].label)
                        inst.phi_labels[li] = preheader.label;
                }
            }
        }

        // 插入新块
        func.blocks.insert(func.blocks.begin() + static_cast<long>(bi),
                          std::move(preheader));
        changed = true;
        break;  // 插入后索引变了，return true 让框架重跑
    }

    return changed;
}
```

**注意**：插入新块后所有块索引改变，必须 break + return true 让框架重新构建 CFG。

### B.5 验证方法

```bash
# 1. 编译
cd /mnt/c/Users/34353/Desktop/arm_xjx/compiler2026-arm/build && make -j$(nproc)

# 2. 功能测试（必须 100%）
python3 ../tests/run_cases.py ../../测试样例/functional/functional/*.sy --compiler-arg -O1
python3 ../tests/run_cases.py ../../测试样例/functional/h_functional/*.sy --compiler-arg -O1
python3 ../tests/run_cases.py ../../测试样例/performance/*.sy --compiler-arg -O1

# 3. 保护领先家族
python3 ../tests/bench_cases.py ../../测试样例/performance/fft*.sy \
  ../../测试样例/performance/conv2d*.sy \
  --compiler-arg -O1 --repeat 1 --modes ours o2
```

### B.6 完成标准

```
□ LoopSimplifyPass 能为多前向前驱的循环头插入 preheader
□ functional 100/100
□ h_functional 40/40
□ performance 正确性全 PASS
□ fft/conv2d 分数未退化
```

### B.7 常见踩坑

1. **块索引漂移**：插入新块后所有后续块索引 +1，CFG/支配树/循环描述符全部失效
2. **Phi 标签不一致**：改了前驱跳转目标但忘了改 Phi 的 `phi_labels`
3. **CondBr 只改了一个方向**：true 和 false 两个分支都要检查
4. **忘了测 O0**：`LoopSimplifyPass` 只在 `-O1` 运行，但 `-O0` 也不能被影响

---

## Phase C：地址递推重写（Loop 层 ⑩ loop-opt）— 最大收益

> 所属层：**Level 2 Loop** — 阶段 ⑩ loop-opt
>
> 预计工作量：3-5 天
>
> **这是整个项目最重要的一步。** sl/transpose/matmul 差 5-13 倍的根因就是地址每次重算。

### C.1 在六层架构中的位置

```
Stage ⑩ loop-opt:
  LICM               ← 循环不变量外提
  IndVarSimplify      ← 归纳变量简化
  AddressRecurrence   ← ★ 本 Phase 的核心 ★
  LSR                 (后续: 强度削减)
  LoopSink            (后续)
```

地址递推属于 Loop 层的「循环不变/归纳变量优化」子阶段。它把 `GEP(base, i*n+j)` 转换为指针递推 `ptr += 4`。

### C.2 你要改的文件

```
主要重写：src/opt/passes/loop/address_recurrence.cpp （当前 182 行 → 目标 ~450 行）
可能微调：src/opt/passes/loop/loop_opt.cpp 中的 LICMPass
```

### C.3 当前 AddressRecurrencePass 做了什么

**当前实现状态（2026-05-18）：窄实现，已落地真实重写，但不是全面版。**

当前 `AddressRecurrencePass` 已经不再只是“识别”或“行基址外提”，而是对**最窄合法形状**做了真实地址递推重写：

- 只处理单 `int` 数组参数
- 只处理最内层 counted loop
- 只处理 `body_entry == latch` 的简单循环
- 只处理 `a[i*n+j]` 这类 runtime-stride 形状
- 采用 **preheader 物化不变量 + 指针槽位递推**，而不是跨块 pointer Phi

也就是说，现在已经能把热点从“每轮重新算完整 GEP”推进到“每轮 Load 当前指针 + GEP(ptr, 1) + 回写指针槽位”的真实重写。

**仍然不够**：这还不是 handbook 目标中的全面版地址递推。多数组参数、浮点数组、复杂嵌套循环、跨块 body、全局数组写路径等形状还没有放开。

### C.4 目标：把什么变成什么

**优化前**（每次内层迭代）：
```
%idx  = Load %j_addr                    ; 从栈读 j
%addr = GEP %array_base, %offset       ; base + offset*4
%val  = Load %addr                      ; 读值
```

**优化后**：
```
; preheader:
;   %ptr_init = GEP %array_base, %i_times_n
; header:
;   %ptr = Phi [%ptr_init, preheader], [%ptr_next, latch]
; body:
%val = Load %ptr                         ; 直接用指针
%ptr_next = GEP %ptr, %const_1           ; ptr += 4 bytes
```

### C.5 分步实现

#### 步骤 C.5.1：一维顺序地址递推（`a[i]`）

先处理最简单的 `GEP(base, index_load)` 其中 `index_load = Load(loop.index_addr_reg)`。

```cpp
bool run(Function& func, AnalysisManager& /*am*/) override {
    const auto* view = loop::getLoopView(func);
    if (!view) return false;

    int nextReg = nextVirtualReg(func);
    bool changed = false;

    for (const auto& loopDesc : view->loops) {
        if (!loopDesc.is_counted || loopDesc.step_imm != 1) continue;
        if (loopDesc.preheader < 0 || loopDesc.body_entry < 0) continue;
        if (loopDesc.header < 0 || loopDesc.latch < 0) continue;

        auto& preheader = func.blocks[loopDesc.preheader];
        auto& header = func.blocks[loopDesc.header];
        auto& body = func.blocks[loopDesc.body_entry];

        if (preheader.instrs.empty() || preheader.instrs.back().op != Op::Br) continue;

        for (size_t ii = 0; ii < body.instrs.size(); ++ii) {
            auto& inst = body.instrs[ii];
            if (inst.op != Op::GEP || inst.args.size() != 2) continue;

            int baseReg = inst.args[0];
            int indexReg = inst.args[1];

            if (!isLoadFromLoopIndex(func, indexReg, loopDesc)) continue;
            if (!isInvariantForLoop(func, loopDesc, baseReg)) continue;

            // ✅ 匹配成功
            int ptrInitReg = nextReg++;
            int ptrPhiReg = nextReg++;
            int ptrNextReg = nextReg++;
            int constOneReg = nextReg++;

            // 1. preheader: %ptr_init = GEP base, init_value
            Instr gepInit;
            gepInit.op = Op::GEP;
            gepInit.dest = ptrInitReg;
            gepInit.args = {baseReg, loopDesc.init_reg};
            gepInit.type = common::ptrTy();
            preheader.instrs.insert(preheader.instrs.end() - 1, std::move(gepInit));

            // 2. header: %ptr = Phi [ptr_init, preheader], [ptr_next, latch]
            Instr phi;
            phi.op = Op::Phi;
            phi.dest = ptrPhiReg;
            phi.args = {ptrInitReg, ptrNextReg};
            phi.phi_labels = {preheader.label,
                             func.blocks[loopDesc.latch].label};
            phi.type = common::ptrTy();
            header.instrs.insert(header.instrs.begin(), std::move(phi));

            // 3. body: 原 GEP → Copy ptr
            inst.op = Op::Copy;
            inst.args = {ptrPhiReg};

            // 4. latch: 常量 1 + ptr_next = GEP ptr, 1
            Instr constOne;
            constOne.op = Op::Copy;
            constOne.dest = constOneReg;
            constOne.args = {};
            constOne.imm = 1;

            Instr gepNext;
            gepNext.op = Op::GEP;
            gepNext.dest = ptrNextReg;
            gepNext.args = {ptrPhiReg, constOneReg};
            gepNext.type = common::ptrTy();

            auto& latch = func.blocks[loopDesc.latch];
            latch.instrs.insert(latch.instrs.end() - 1, std::move(constOne));
            latch.instrs.insert(latch.instrs.end() - 1, std::move(gepNext));

            changed = true;
            break;  // 每个循环只处理一个 GEP
        }
    }
    return changed;
}
```

**验证**：
```bash
make -j$(nproc)
python3 ../tests/run_cases.py ../../测试样例/functional/functional/*.sy --compiler-arg -O1
python3 ../tests/bench_cases.py ../../测试样例/performance/sl*.sy \
  --compiler-arg -O1 --repeat 1 --modes ours o2
```

#### 步骤 C.5.2：二维地址递推（`a[i*n+j]`）

增加对 `GEP(base, Add(Mul(outer_iv, stride), inner_iv_load))` 的处理。
- 外提行基址到外层 preheader：`%row_base = GEP base, i*n`
- 对内层循环应用一维递推

**简化策略**：先只处理 `body_entry == latch` 的简单循环。

#### 步骤 C.5.3：多 GEP 支持

循环体内多个 GEP 各自建立独立递推链。

#### 步骤 C.5.4：与 LICM 协同

LICM 应该已经把 `i*n` 外提到外层 preheader。如果没有，在 AddressRecurrencePass 内部自己做外提。

### C.6 完成标准

```
□ 一维顺序地址 a[i] → 指针递推
□ 二维地址 a[i*n+j] → 行基址外提 + 内层递推
□ functional 100/100
□ h_functional 40/40
□ performance 正确性全 PASS
□ sl1: 从 ~55s 降到 <15s（目标 <8s）
□ transpose0: 从 ~77s 降到 <15s
```

### C.7 常见踩坑

1. **Phi 必须在块的最开头**——在所有其他指令之前
2. **body_entry vs latch**：很多简单循环这两个是同一个块，递增要插在 Load 之后
3. **GEP 语义是 base + index × 4**——`GEP(ptr, 1)` 是地址 +4 字节
4. **不要在遍历 instrs 时 insert**——先收集位置，遍历完再统一修改
5. **改完必须跑功能测试**——地址算错一位就是段错误

---

## Phase D：RMW 累加器提升（Loop 层 ⑩ loop-opt）

> 所属层：**Level 2 Loop** — 阶段 ⑩ loop-opt
>
> 预计工作量：2-3 天
>
> **为什么排在地址递推后面**：地址递推解决「怎么更快找到数据」，累加器提升解决「找到后怎么更快处理」。两者叠加效果最好。

### D.1 在六层架构中的位置

```
Stage ⑩ loop-opt:
  LICM
  IndVarSimplify
  AddressRecurrence    ← Phase C
  RMWPromotion         ← ★ 本 Phase（新增 Pass）★
  LSR
```

### D.2 问题是什么

`sum += a[i]` 在当前编译器中每次迭代都要从栈读 sum 再写回栈：
```
Load  %sum_val, %sum_addr    ; 从栈读 sum
Load  %a_val, %a_ptr         ; 读 a[i]
Add   %new_sum, %sum_val, %a_val
Store %sum_addr, %new_sum    ; 写回栈
```

GCC 把 sum 放在寄存器里，整个循环只在最后写一次。

### D.3 你要改的文件

```
新建：src/opt/passes/loop/rmw_promotion.cpp （~200 行）
修改：src/opt/pipeline.cpp         （加一行注册）
修改：src/opt/pipeline_groups.cpp  （加到 loopPasses）
```

**当前实现状态（2026-05-18）：窄实现，已落地真实重写，但不是全面版。**

当前 `RMWPromotionPass` 已经存在并接到默认 `-O1` / six-layer loop group 中，但只覆盖最窄合法形状：

- counted loop
- `body_entry == latch`
- loop region 只有 `header + body`
- 候选地址来自 `Alloca`
- 整个 loop region 中该地址只有一次 body `Load` 和一次 body `Store`
- `new_value` 在同一 body 块中由 `Add/Sub/Mul` 直接从旧值导出

也就是说，它已经能做真实的：

- preheader 初始 `Load`
- header `Phi`
- body 去掉 accumulator `Load/Store`
- exit 单次最终 `Store`

**仍然不够**：多块循环体、多个候选地址、全局地址、带 alias 风险的地址、body 外仍被读取的迭代变量形状，目前都不会放开。

### D.4 RMW 模式 = Read-Modify-Write

```
在一个循环中，如果某个栈地址 %addr 被这样使用：
  Load  %val,     %addr    ; Read
  XXX   %new_val, %val, ?  ; Modify (Add/Sub/Mul/...)
  Store %addr,    %new_val ; Write

并且：
  - %addr 在循环中没有被其他 Store 写
  - 循环内没有 Call/SysYCall（可能修改任何内存）
  - %addr 是 Alloca 产生的局部地址
→ 可以提升为寄存器累加
```

### D.5 变换方法

```
优化前：
  preheader:
    Br → header

  header:
    CondBr → body / exit

  body:
    %old = Load %addr
    %new = Add %old, %something
    Store %addr, %new
    Br → header

优化后：
  preheader:
    %init = Load %addr        ← 循环前读一次
    Br → header

  header:
    %acc = Phi [%init, preheader], [%new, body]
    CondBr → body / exit

  body:
    %new = Add %acc, %something   ← 用 Phi 值，不再 Load
    Br → header                    ← 不再 Store

  exit:
    Store %addr, %acc             ← 循环后写一次
```

### D.6 实现步骤

#### D.6.1 检测 RMW 模式

```cpp
struct RMWCandidate {
    int addr_reg;         // 被读写的地址
    int load_index;       // Load 在块中的位置
    int store_index;      // Store 在块中的位置
    int load_dest;        // Load 的目标寄存器
    int store_value;      // Store 写入的值寄存器
};
```

**检测算法**：
```
对每个循环中的 Store(addr, new_val):
  1. 同循环找 Load(addr) → old_val
  2. 追踪 new_val 定义链，看是否由 old_val 经纯运算得到
  3. addr 不被循环内其他 Store 写
  4. 循环内没有 Call/SysYCall
  5. addr 是 Alloca 产生的地址
→ 记录为 RMW 候选
```

#### D.6.2 执行提升

```cpp
bool promoteRMW(Function& func, const loop::CanonicalLoop& loop,
                const RMWCandidate& cand, int& nextReg) {
    auto& preheader = func.blocks[loop.preheader];
    auto& header = func.blocks[loop.header];
    auto& body = func.blocks[loop.body_entry];

    int initReg = nextReg++;
    int phiReg = nextReg++;

    // 1. preheader: Load 初始值
    Instr initLoad;
    initLoad.op = Op::Load;
    initLoad.dest = initReg;
    initLoad.args = {cand.addr_reg};
    preheader.instrs.insert(preheader.instrs.end() - 1, std::move(initLoad));

    // 2. header: Phi
    Instr phi;
    phi.op = Op::Phi;
    phi.dest = phiReg;
    phi.args = {initReg, cand.store_value};
    phi.phi_labels = {preheader.label, func.blocks[loop.latch].label};
    header.instrs.insert(header.instrs.begin(), std::move(phi));

    // 3. body: Load → Copy(phi)
    body.instrs[cand.load_index].op = Op::Copy;
    body.instrs[cand.load_index].args = {phiReg};

    // 4. body: 删除 Store
    body.instrs[cand.store_index].op = Op::Copy;
    body.instrs[cand.store_index].dest = -1;
    body.instrs[cand.store_index].args = {};

    // 5. exit: Store 最终值
    if (loop.exit >= 0 && loop.exit < static_cast<int>(func.blocks.size())) {
        Instr finalStore;
        finalStore.op = Op::Store;
        finalStore.args = {cand.addr_reg, cand.store_value};
        func.blocks[loop.exit].instrs.insert(
            func.blocks[loop.exit].instrs.begin(), std::move(finalStore));
    }
    return true;
}
```

#### D.6.3 挂到 Pipeline

在 `pipeline.cpp` 中加在 `AddressRecurrencePass` 后面：
```cpp
p.passes.push_back("AddressRecurrencePass");
p.passes.push_back("RMWPromotionPass");   // ← 新增
p.passes.push_back("LoopIdiomPass");
```

在 `pipeline_groups.cpp` 的 `loopPasses()` 中也加上。

### D.7 完成标准

```
□ 循环内 Load+Op+Store 同一地址 → Phi 寄存器累加
□ functional 100/100
□ h_functional 40/40
□ performance 正确性全 PASS
□ matmul 在 Phase C 基础上进一步改善
```

### D.8 常见踩坑

1. **Store args 顺序是 {地址, 值}**——搞反了就写到错误地址
2. **Phi args 和 phi_labels 一一对应**——`args={init, new}` 对 `labels={preheader, latch}`
3. **exit 块可能不存在**——检查 `loop.exit >= 0`
4. **不要提升全局变量的 RMW**——全局变量可能被 Call 修改，只提升 Alloca 产生的局部地址

---

## Phase E：循环展开 + 仿射变换（Loop 层 ⑪⑫）

> 所属层：**Level 2 Loop** — 阶段 ⑪ loop-trans + ⑫ loop-xchg
>
> 预计工作量：4-6 天
>
> **前提**：Phase B-D 已完成且功能测试全过。

### E.1 在六层架构中的位置

```
Stage ⑪ loop-trans:              Stage ⑫ loop-xchg:
  LoopSimplify (Phase B 已完成)      LoopInterchange  ← E.3
  LCSSA          (可选)              LoopTiling       ← E.4
  LoopRotate     (可选)              LoopPeeling      (后续)
  LoopUnroll     ← E.2              SoftwarePipeline (后续)
  UnrollAndJam   (可选)
  MemIdiom       ← E.5
  LoopFusion     (后续)
  LoopDistribute (后续)
```

### E.2 循环展开（LoopUnrollPass）

**当前实现状态（2026-05-18）：窄实现，已落地真实重写，但不是全面版。**

当前 `LoopUnrollPass` 已不再是纯骨架，而是对**最窄合法形状**做了真实完全展开：

- `exact_trip_count > 0 && exact_trip_count <= 16`
- `body_entry == latch`
- 单块循环体
- body 指令数受限
- 无 `Call/SysYCall`
- 无 `GEP` / 复杂内存 payload

当前实现采用：

- 提取 body 有效载荷
- 按 trip count 克隆到 preheader
- `Load(index_addr_reg)` → `Copy imm=<iteration>`
- preheader 末尾把循环 index 写成终值
- preheader 跳转直接改到 exit

这已经是**真实重写**，但还不是 handbook 下面那种“更一般的完全展开 / 固定因子展开”。

#### E.2.1 先做完全展开

**匹配条件**：
```
loop.is_counted == true
loop.exact_trip_count > 0 && loop.exact_trip_count <= 16
loop.body_entry == loop.latch  (单块循环体)
body 指令数 <= 32
循环内没有 Call/SysYCall
```

**变换**：
```
原来：preheader → header → body (→ header) → exit

展开为：
  preheader:
    body_copy_0 (i=0)    ← 所有 dest 重新编号
    body_copy_1 (i=1)    ← Load(index_addr) → Copy imm=1
    body_copy_2 (i=2)
    body_copy_3 (i=3)
    Br → exit
```

**具体操作**：
```
1. 取出 body 中有效载荷指令（去掉 Br 和循环变量更新 Store）
2. 复制 trip_count 次
3. 每次复制：dest 寄存器重编号，Load(index_addr_reg) → Copy imm=当前迭代号
4. 插入 preheader，改 Br 目标为 exit
```

#### E.2.2 固定因子展开（进阶，可选）

对 trip_count 未知的循环展开 4 倍 + 余数处理。复杂度高，建议先做完全展开跑分后再决定。

### E.3 循环交换（LoopInterchange）— 关键优化

**当前实现状态（2026-05-18）：窄实现，已落地真实 CFG 重写，但不是通用版。**

当前 `LoopInterchangePass` 已支持最窄合法 perfect nest：

- 两层 counted loop
- `outer.region_blocks.size() == 5`
- `inner.region_blocks.size() == 2`
- `outer.body_entry == inner.preheader`
- `outer.latch == inner.exit`
- inner body 无 `Call/SysYCall`
- 无 scalar carry / 无额外标量写回
- 访问形状仅允许最窄 array-style `GEP` 读写

当前实现通过**直接交换旧 outer/inner header/body/latch 的职责**完成真实重写：

- entry 改跳旧 inner header
- 旧 inner header 变新 outer header
- 旧 outer header 变新 inner header
- 旧 outer body 改为重置旧 outer iv
- 旧 inner body 改为递增旧 outer iv
- 旧 outer latch 改为递增旧 inner iv

这已经能覆盖最窄 perfect-nest array loop，但还不支持 handbook 下方描述的更一般 stride/依赖判定，也还不能覆盖 `if/continue` 丰富 body 或多块 inner body。

**影响 benchmark**：matmul (`i-j-k` → `i-k-j`)、many_mat_cal

**匹配条件**：
```
两层嵌套循环
内层循环的内存访问按外层循环变量 stride-1
（即 a[j*n+i] 中 j 是内层变量，i 是外层）
```

**变换**：交换内外层循环的 iv/lb/ub/step，使内层访问变为 stride-1。

**在 Loop 层做的优势**：ForOp 的 iv/lb/ub/step 直接可交换（~30 行），不需要从 CFG 反推循环结构。

**文件**：新建 `src/opt/passes/loop/loop_interchange.cpp`

### E.4 循环分块（LoopTiling）— 缓存优化

**影响 benchmark**：sl（864MB 缓存缺陷）、transpose、matmul

**策略**：A53 L1D = 32KB，tile size = 32×32 = 4096 int × 2 = 32KB
```
原来：for(i=0;i<N;i++) for(j=0;j<N;j++) body(i,j)

分块后：
  for(ii=0;ii<N;ii+=32) for(jj=0;jj<N;jj+=32)
    for(i=ii;i<min(ii+32,N);i++) for(j=jj;j<min(jj+32,N);j++)
      body(i,j)
```

**文件**：新建 `src/opt/passes/loop/loop_tiling.cpp`

### E.5 LoopIdiom 增强（MemIdiom）

当前只处理固定边界零填充。需要增强：

- **运行时边界零填充**：`for(i=0;i<n;i++) a[i]=0` → `MemZero(a, n*4)`
- **内存拷贝**：`for(i=0;i<n;i++) a[i]=b[i]` → `MemCopy(a, b, n*4)`

**当前实现状态（2026-05-18）：安全子集已落地。**

当前 `LoopIdiomPass` 已支持：

- 常量边界零填充 → `MemZero`
- 最窄合法形状的运行时边界零填充 → `MemZero`
- 最窄合法形状的运行时边界拷贝 → `MemCopy`

仍未支持：

- 更复杂的多块 loop body
- 更一般的 fill/fusion/idiom 识别

### E.6 完成标准

```
□ 小 trip-count 循环（≤16）被完全展开
□ matmul 有循环交换支持（可选）
□ 运行时边界零填充 → MemZero
□ functional 100/100
□ sl/transpose 在 Phase C 基础上进一步改善
```

---

## Phase F：Affine / SCF / CF 层（Level 3-5）

> 所属层：**Level 3 Affine** (⑬) + **Level 4 SCF** (⑭) + **Level 5 CF** (⑮)
>
> 预计工作量：5-8 天
>
> **前提**：Phase B-E 已完成。

**当前实现状态（2026-05-18）：基础版完成。**

当前仓库已经完成 Phase F 完成标准要求的基础能力：

- `DependenceAnalysis` 已落地为真实分析，基于 `Loop -> Affine` metadata 产出基本 dependence edge
- `IfConversionPass` 已落地为真实重写，支持最窄合法 diamond：纯分支前缀 + 最终 `Store/Ret` → `Select`
- `Select` 已有后端 lowering，能生成 `csel/fcsel`
- `SimplifyCFGPass` 已落地，支持空块删除、不可达块删除、单前驱块合并
- `JumpThreadingPass` 已落地，支持前驱常量传播到后继条件分支的最窄线程化
- `--six-layer-demo` 已可跑通 `functional 100/100` 与 `h_functional 40/40`（`23_json` / `29_long_line` 需放宽 compile timeout 单独验证）

仍未完成的部分：

- `AffineTiling`
- `AffineVectorize`
- `SimplifySCF / SCF-LICM / SCF-ADCE`
- `TailMerging / ControlFlowSink`

### F.1 在六层架构中的位置

```
Stage ⑬ affine:        Stage ⑭ scf:           Stage ⑮ flatten:
  LowerGEPToAffine       LowerAffineToSCF       LowerSCFToCF
  DependenceAnalysis     IfConversion ← F.4     SimplifyCFG     ← F.5
  AffineTiling   ← F.2  SimplifySCF            TailMerging
  AffineVectorize← F.3  LICM                   JumpThreading   ← F.6
                         ADCE                   ControlFlowSink
                                                ADCE
```

### F.2 AffineTiling（Affine 层）

**当前实现状态（2026-05-18）：未实现。**

**与 Loop 层 LoopTiling 的区别**：Affine 层有精确的数组依赖信息（DependenceAnalysis），可以证明分块是合法的。Loop 层 LoopTiling 靠启发式判断。

**文件**：新建 `src/opt/passes/affine/affine_tiling.cpp`

**实现思路**：
1. 用 `DependenceAnalysis` 验证循环间没有跨 tile 的依赖
2. 对通过验证的循环应用分块变换
3. 分块大小根据 A53 L1D 32KB 计算

### F.3 AffineVectorize（Affine 层）— NEON 向量化

**当前实现状态（2026-05-18）：未实现。**

**影响 benchmark**：h-10 (float SAXPY)、matmul、conv2d

**只处理最简单的模式**：
```c
for(i=0; i<n; i++) a[i] = b[i] + c[i];  // int32 或 float32
```
→ 4-wide NEON：`ld1 {v0.4s}, [x0] + ld1 {v1.4s}, [x1] + add v2.4s, v0.4s, v1.4s + st1 {v2.4s}, [x2]`

**不做**：reduction、条件向量化、非连续访问。

**文件**：新建 `src/opt/passes/affine/affine_vectorize.cpp`

### F.4 IfConversion（SCF 层）

**当前实现状态（2026-05-18）：基础实现已落地。**

当前 `IfConversionPass` 支持：

- 最窄合法 if-else diamond
- 两个分支仅包含纯前缀计算
- 最终动作为同地址 `Store` 或直接 `Ret`
- 结果在 header 合成为 `Select`
- 后端 `Select` lowering 到 `csel/fcsel`

仍未支持：

- 多块分支体
- 带 side-effect 的 branch body
- 复杂 merge / 多变量同时选择

**影响 benchmark**：h-8 (条件链 max→csel)、sort、transpose

把简单的 if-else 分支转换为 `csel` 条件选择：
```
if (a > b) x = a; else x = b;
→ cmp a, b; csel x, a, b, gt
```

A53 分支预测失败代价 12+ 周期，csel 只需 1 周期。

### F.5 SimplifyCFG（CF 层）

**当前实现状态（2026-05-18）：基础实现已落地。**

**基本能力**：
- 删除空基本块（只有一条 Br 的块→直接重定向）
- 合并只有一个前驱的块
- 删除不可达块（当前 PruneUnreachable 已做部分）

### F.6 JumpThreading（CF 层）

**当前实现状态（2026-05-18）：窄实现已落地。**

当前 `JumpThreadingPass` 支持：

- 前驱为无条件 `Br`
- 后继为最窄合法 `CondBr`
- 条件值可由前驱常量和后继纯比较链推断

仍未支持：

- 多前驱 join 场景
- 需要路径条件合并的复杂 thread

当一个条件分支的条件可以从前驱块推断时，直接跳到目标块：
```
B1: x = 1; Br → B2
B2: CondBr (x == 1) → B3, B4
→ B1 直接跳 B3
```

### F.7 完成标准

```
✓ Affine 层有基本的 DependenceAnalysis
✓ SCF 层 IfConversion 可用（简单 if-else → Select）
✓ CF 层 SimplifyCFG 可用（空块删除 + 块合并）
✓ functional 100/100
✓ 六层 demo pipeline (--six-layer-demo) 可用于 functional 100/100 与 h_functional 40/40
```

---

## Phase G：LIR 后端（Level 6）

> 所属层：**Level 6 LIR** — 阶段 ⑯-㉑
>
> 预计工作量：5-10 天
>
> **前提**：Phase C/D 已完成，IR 层面主要优化到位。

### G.1 在六层架构中的位置

```
Stage ⑯ isel:      ISel                    ← 已有（1518 行）
Stage ⑰ lir-opt:   IfConversion, AddressMode, LoadStoreOpt,
                    MachineCSE, MachineSink
Stage ⑱ ra:        RegAlloc                ← G.5（高级）
Stage ⑲ post-ra:   PostRASched, AlignOpt, Prefetch, BlockPlacement
Stage ⑳ peephole:  Peephole, AsmPeephole   ← 已有基础
Stage ㉑ final:     ProEpilogue, AsmEmit
```

### G.2 Post-index 寻址合并（最简单、收益明确）

在 `peephole.cpp` 中新增规则：
```asm
; 优化前（Phase C 产出的典型模式）：
ldr  w0, [x1]
add  x1, x1, #4

; 优化后：
ldr  w0, [x1], #4     ; post-index，一条完成 load + 递增
```

**匹配条件**：
- `ldr wN, [xM]` 后紧跟 `add xM, xM, #imm`
- imm 在 -256..255 范围
- xM 之间没被其他指令用

### G.3 MADD/MSUB 增强

检查 isel.cpp 是否覆盖所有 `Add(x, Mul(y,z))` 和 `Sub(x, Mul(y,z))` 模式。

### G.4 软件预取（Prefetch）

A53 无硬件预取，大数组遍历 cache miss 严重。

```asm
; 在循环体 load 之前插入
prfm pldl1keep, [x_ptr, #32]    ; 预取 8 个 int 后的数据
ldr  w0, [x_ptr], #4
```

N = 32 bytes（8 int × 4B）是合理起点。

### G.5 寄存器分配（高级，可选）

当前后端把所有虚拟寄存器映射到栈：
```
用 %r 时：ldr w8, [sp, #off(r)]  ← 从栈读
算完后：  str w8, [sp, #off(r)]  ← 写回栈
```

改动量大（重写大部分 isel.cpp），建议作为最后手段。

### G.6 窥孔优化扩展（10 类规则）

目标架构中的 10 类窥孔规则：
```
1. 冗余 mov 消除:     mov wD,wD → 删除
2. CBZ/CBNZ 融合:     cmp wN,#0; b.eq L → cbz wN,L
3. LDP/STP 合并:      相邻 str → stp（已有基础）
4. MADD/MSUB 融合:    mul+add → madd
5. Shift-ALU 融合:    lsl+add → add wD,wM,wN,lsl#k
6. 立即数优化:        movz wD,#0 → mov wD,wzr
7. CSEL 优化:         csinc wzr,wzr,ne → cset eq
8. 冗余 flag 消除:    重复 cmp → 删除前一个
9. ADRP+:lo12: 合并:  adrp+add+ldr → adrp+ldr:lo12:
10. 后增寻址:         ldr+add → ldr [xN],#imm（同 G.2）
```

### G.7 完成标准

```
□ post-index addressing 合并可用
□ MADD/MSUB 覆盖率确认
□ 软件预取对 sl/transpose 有效果
□ functional 100/100
□ 全量 benchmark 整体改善
```

---

## Phase H：六层 Pipeline 切换（架构迁移）

> 所属层：跨层
>
> **前提**：Phase B-G 的核心内容已完成。

### H.1 目标

把六层 demo pipeline（`pipeline_next.cpp`）从 `--six-layer-demo` 提升为默认 `-O1` 路径，替换 flat 34-pass pipeline。

### H.2 步骤

1. 把所有新写的 Pass 注册到 `pipeline_groups.cpp` 的对应层分组中
2. 确保六层 demo 模式通过所有功能测试
3. 性能对比 flat pipeline vs 六层 pipeline
4. 把 `main.cpp` 中的默认路径从 `runPipeline()` 改为 `runSixLayerDemo()`
5. 保留 flat pipeline 作为 fallback（`--flat-pipeline` 标志）

### H.3 验证

```bash
# 六层 demo 全量测试
./build/compiler -S -o /tmp/test.s test.sy --six-layer-demo
python3 tests/run_cases.py ../测试样例/functional/functional/*.sy --compiler-arg --six-layer-demo
python3 tests/run_cases.py ../测试样例/functional/h_functional/*.sy --compiler-arg --six-layer-demo

# 性能对比
python3 tests/bench_cases.py ../测试样例/performance/*.sy \
  --compiler-arg -O1 --repeat 3 --modes ours o2  # flat
python3 tests/bench_cases.py ../测试样例/performance/*.sy \
  --compiler-arg --six-layer-demo --repeat 3 --modes ours o2  # six-layer
```

---

## 附录 A：开发工作流总结

```
┌──────────────────────────────────────────────────────────┐
│                   每次改代码的流程                         │
│                                                          │
│  1. 确认你的 Pass 属于哪一层                              │
│     HIR(1) / Loop(2) / Affine(3) / SCF(4) / CF(5) / LIR(6)│
│  2. 改代码（只改对应层的文件）                             │
│  3. 编译：make -j$(nproc)                                │
│  4. 功能测试：                                           │
│     python3 tests/run_cases.py                           │
│       ../测试样例/functional/functional/*.sy              │
│       --compiler-arg -O1                                 │
│     → 必须 100/100                                       │
│  5. 如果失败：bisect_pass.sh 定位 → 修复 → 重跑           │
│  6. 功能测试过了 → 跑性能测试看效果                        │
│  7. 确认领先家族未退化                                    │
│  8. 提交代码                                             │
└──────────────────────────────────────────────────────────┘
```

## 附录 B：速查命令表

```bash
# ===== 编译 =====
cd /mnt/c/Users/34353/Desktop/arm_xjx/compiler2026-arm/build
cmake .. && make -j$(nproc)

# ===== 功能测试 =====
cd /mnt/c/Users/34353/Desktop/arm_xjx/compiler2026-arm

python3 tests/run_cases.py ../测试样例/functional/functional/*.sy --compiler-arg -O1
python3 tests/run_cases.py ../测试样例/functional/h_functional/*.sy --compiler-arg -O1
python3 tests/run_cases.py ../测试样例/performance/*.sy --compiler-arg -O1

# ===== 性能测试 =====
python3 tests/bench_cases.py ../测试样例/performance/sl*.sy \
  --compiler-arg -O1 --repeat 3 --modes ours o2

python3 tests/bench_cases.py ../测试样例/performance/*.sy \
  --compiler-arg -O1 --repeat 3 --modes ours o2 o3

# ===== 调试 =====
COMPILER_MAX_PASSES=11 ./build/compiler -S -o /tmp/test.s test.sy -O1
bash scripts/bisect_pass.sh /path/to/failing.sy
bash scripts/regression_check.sh

# ===== 六层 demo =====
./build/compiler -S -o /tmp/test.s test.sy --six-layer-demo

# ===== 编译单个用例 =====
./build/compiler -S -o /tmp/test.s test.sy -O1
aarch64-linux-gnu-gcc -static -o /tmp/test /tmp/test.s tests/sysy_runtime_stub.o
qemu-aarch64 /tmp/test < test.in
```

## 附录 C：禁止事项

1. **禁止**根据函数名/变量名/文件名/benchmark 名做特殊优化
2. **禁止**在没跑完功能测试的情况下做性能优化
3. **禁止**跳过 Phase（B→C→D→E→F→G 必须按顺序）
4. **禁止**一次改多个 Pass 而不做中间验证
5. **禁止**为了「看起来更好」而重构不相关的代码
6. **禁止**让 `-O1` pipeline 依赖实验性 flag

## 附录 D：六层 Pipeline 的当前实现路径对照

**flat 34-pass pipeline** (`pipeline.cpp` `Pipeline::all()`)：
```
 1. Mem2RegPass          →  loop-init (③)
 2. SimplifyPhiPass      →  loop-init (③)
 3. DeadPhiElimPass      →  loop-init (③)
 4. LowerPhiPass         →  loop-init (③)
 5. EarlyConstFoldPass   →  hir-early (①)
 6. EarlyCSEPass         →  hir-early (①)
 7. ConstantFoldPass     →  loop-scalar (④)
 8. CopyPropagationPass  →  loop-clean (⑥)
 9. DCEPass              →  loop-clean (⑥)
10. LoadStoreForwardPass →  loop-scalar (④)
11. DeadStoreElimPass    →  loop-clean (⑥)
12. GVNPass              →  loop-global (⑤)
13. PruneUnreachablePass →  flatten (⑮)
14. GEPOptimizePass      →  loop-scalar (④)
15. SynthConstArrayPass  →  loop-rewrite (⑦)
16. BitIdiomPass         →  loop-rewrite (⑦)
17. MulDivOptPass        →  loop-rewrite (⑦)
18. RotateIdiomPass      →  loop-rewrite (⑦)
19. IRRewritePass        →  loop-rewrite (⑦)
20. TailCallElimPass     →  hir-early (①)
21. TinyHelperInlinePass →  loop-func (⑧)
22. ReassociatePass      →  loop-scalar (④)
23. SimplifyInstPass     →  loop-scalar (④)
24. GlobalOptPass        →  loop-init (③)
25. LICMPass             →  loop-opt (⑩)
26. LoopSimplifyPass     →  loop-trans (⑪)
27. IndVarSimplifyPass   →  loop-opt (⑩)
28. AddressRecurrencePass→  loop-opt (⑩)
29. LoopIdiomPass        →  loop-trans (⑪)
30. LoopUnrollPass       →  loop-trans (⑪)
31. RegAllocPass         →  ra (⑱)
32. CleanupPipelinePass  →  final (㉑)
33. StatsCollectPass     →  final (㉑)
```

右侧箭头标注了每个 Pass 在目标 21 阶段 Pipeline 中的归属位置。这个映射表帮助你理解迁移方向——最终 flat pipeline 中的 Pass 都会被重新排列到对应的层级和阶段中。
