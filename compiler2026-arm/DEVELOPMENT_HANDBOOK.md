# compiler2026-arm 完整开发手册

> **更新说明（2026-05-18）：** 本文件保留为旧版开发手册/历史快照。当前权威口径优先看 `DEVELOPMENT_HANDBOOK_v2.md`、`README.md` 与 `workspace_atlas/20_current_project/pass_inventory.md`。
>
> 当前真实状态与本文件中部分旧表述不同，尤其是：
> - 默认 `-O1` 已接入 **34** 个 pass，不再是旧口径里的 17 个
> - `AddressRecurrencePass` 当前是**窄实现 + 真实重写**，不是“只做行基址外提”的纯框架
> - `RMWPromotionPass` 当前是**窄实现 + 真实重写**
> - `GVNPass` 当前为**保守挂接的 no-op**
> - `GEPOptimizePass` 当前只保留**安全子集**（Phase 4 trace + `zero-fill -> MemZero`），危险 GEP 形状改写没有重新放开

> 最后更新：2026-05-18
>
> 本文档的目标：让任何一个拿到这个项目的人，即使从未接触过编译器开发，也能明确知道「现在该做什么、怎么做、做完怎么验证」。
>
> **阅读方式**：从头到尾按顺序读。每个 Phase 都依赖前一个 Phase 的产出。不要跳步。

---

## 第〇部分：你必须先理解的东西

在动手写任何代码之前，你需要理解这个编译器的工作流程和核心数据结构。这一部分不涉及任何修改，只是帮你建立心智模型。

### 0.1 编译器的整体流程

```
SysY 源码 (.sy)
    │
    ▼
┌─────────────┐
│  前端        │  src/frontend/lexer.h, parser.h, sema.h
│  Lexer       │  把源码变成 token 流
│  Parser      │  把 token 流变成 AST（抽象语法树）
│  Sema        │  语义检查（类型检查、作用域）
└─────┬───────┘
      │ AST
      ▼
┌─────────────┐
│  HIR 构建    │  src/ir/hir_builder.h
│             │  把 AST 翻译成 HIR（High-level IR）
│             │  这是我们自己定义的中间表示
└─────┬───────┘
      │ hir::Module（包含多个 hir::Function）
      ▼
┌─────────────┐
│  优化 Pass   │  src/opt/pipeline.cpp
│  （-O1 时）  │  33 个 Pass 依次运行
│             │  每个 Pass 读取 IR、变换 IR、输出 IR
└─────┬───────┘
      │ 优化后的 hir::Module
      ▼
┌─────────────┐
│  后端 CodeGen │  src/backend/isel.cpp
│             │  把 HIR 翻译成 AArch64 汇编指令
│             │  当前是纯栈式：每个虚拟寄存器对应一个栈槽
└─────┬───────┘
      │ 汇编文本 (std::string)
      ▼
┌─────────────┐
│  窥孔优化    │  src/backend/peephole.cpp
│             │  在汇编文本层面做简单优化
│             │  比如合并相邻的 ldr→ldp, str→stp
└─────┬───────┘
      │
      ▼
  输出 .s 文件
```

**关键理解**：我们写的优化代码，绝大部分都在中间那个「优化 Pass」层。你不需要碰前端，也很少需要碰后端。

### 0.2 核心数据结构——HIR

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

### 0.3 Pass 的编写模式

每个 Pass 都是一个继承 `Pass` 基类的类。定义在 `src/opt/pass.h`。

**最小 Pass 模板**：
```cpp
#include "opt/pass.h"
#include "ir/hir.h"

using namespace hir;

class MyNewPass : public Pass {
public:
    // Pass 名字（调试用）
    std::string name() const override { return "my-new-pass"; }

    // 这个 Pass 需要哪些分析结果？（不需要就返回 None）
    AnalysisKey requires() const override { return AnalysisKey::None; }

    // 这个 Pass 运行后会让哪些分析结果失效？
    AnalysisKey invalidates() const override { return AnalysisKey::UseCount; }

    // 核心：对每个函数执行变换
    bool run(Function& func, AnalysisManager& am) override {
        bool changed = false;

        // 遍历所有基本块
        for (auto& block : func.blocks) {
            // 遍历所有指令
            for (auto& inst : block.instrs) {
                // 在这里做你的变换
                // 如果修改了 IR，设 changed = true
            }
        }

        return changed;  // 告诉框架是否有改动
    }
};

// 这一行让 Pass 自动注册到全局注册表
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
    // 获取 CFG 分析
    auto& cfg = am.get<CFGAnalysis>(func);
    // cfg.succs[i] — 块 i 的后继列表
    // cfg.preds[i] — 块 i 的前驱列表
    // cfg.labelToIndex["while.cond"] — 标签→块索引

    // 获取支配树（依赖 CFG）
    auto& dom = am.getWithDep<DominatorAnalysis>(func, cfg);
    // dom.dominates(a, b) — 块 a 是否支配块 b
    // dom.idom[i] — 块 i 的直接支配者

    // ...
}
```

**把 Pass 挂到 pipeline 里**——编辑 `src/opt/pipeline.cpp`，在 `Pipeline::all()` 中合适位置加一行：
```cpp
p.passes.push_back("MyNewPass");
```

### 0.4 循环描述符（CanonicalLoop）

定义在 `src/ir/loop_ir.h`。每次 pipeline 执行一个 Pass 前，框架会自动构建当前函数的循环视图。

```
CanonicalLoop
 ├── header: int          ← 循环头块索引
 ├── preheader: int       ← 循环前导块索引（循环入口前一个块）
 ├── latch: int           ← 回边块索引（跳回 header 的块）
 ├── exit: int            ← 循环出口块索引
 ├── body_entry: int      ← 循环体第一个块索引
 ├── depth: int           ← 嵌套深度（最外层=1）
 ├── is_counted: bool     ← 是否为计数循环（for i=0;i<n;i++）
 ├── index_reg: int       ← 归纳变量的寄存器号
 ├── index_addr_reg: int  ← 归纳变量在栈上的地址寄存器
 ├── init_reg: int        ← 初始值寄存器
 ├── bound_reg: int       ← 上界寄存器
 ├── step_imm: int        ← 步长（通常为 1）
 ├── exact_trip_count: int ← 已知迭代次数（-1 表示运行时才知道）
 ├── region_blocks: vector<int>  ← 循环包含的所有块索引
 ├── has_call_side_effect: bool  ← 循环内有没有函数调用
 └── has_memory_write: bool      ← 循环内有没有 Store
```

**在 Pass 中获取循环信息**：
```cpp
bool run(Function& func, AnalysisManager& am) override {
    const auto* view = loop::getLoopView(func);
    if (!view) return false;  // 没有循环信息

    for (const auto& loop : view->loops) {
        if (!loop.is_counted) continue;  // 只处理计数循环

        // loop.header, loop.preheader, loop.body_entry 都是块索引
        auto& headerBlock = func.blocks[loop.header];
        auto& bodyBlock = func.blocks[loop.body_entry];
        // ...
    }
    return false;
}
```

### 0.5 项目目录结构

```
compiler2026-arm/
├── src/
│   ├── main.cpp                    ← 编译器入口
│   ├── frontend/                   ← 前端（不需要改）
│   │   ├── lexer.h / lexer.cpp
│   │   ├── parser.h / parser.cpp
│   │   └── sema.h / sema.cpp
│   ├── ir/                         ← IR 定义
│   │   ├── hir.h                   ← 核心 IR 结构（Instr, Function, Module）
│   │   ├── hir_builder.h           ← AST→HIR 构建器
│   │   ├── loop_ir.h               ← CanonicalLoop 定义
│   │   ├── loop_registry.h         ← 循环视图的全局注册
│   │   ├── affine_ir.h             ← Affine 分析结构
│   │   └── common.h                ← 类型系统（Type, PrimType）
│   ├── analysis/                   ← 分析 Pass
│   │   ├── analysis_manager.h/cpp  ← 分析结果缓存管理器
│   │   └── cfg.h/cpp               ← CFG + 支配树 + LoopInfo
│   ├── opt/                        ← 优化
│   │   ├── pass.h                  ← Pass 基类 + 注册宏
│   │   ├── pipeline.cpp            ← 33-pass pipeline 定义
│   │   ├── ir_verifier.h/cpp       ← IR 合法性检查
│   │   └── passes/                 ← 所有优化 Pass 实现
│   │       ├── hir/                ← HIR 层面的 Pass
│   │       │   ├── early_scalar.cpp    ← EarlyConstFold + EarlyCSE
│   │       │   ├── tail_call.cpp       ← TailCallElim
│   │       │   └── helper_inline.cpp   ← TinyHelperInline
│   │       ├── loop/               ← 循环相关 Pass
│   │       │   ├── scalar.cpp          ← ConstFold + CopyProp + DCE + GEPOpt
│   │       │   ├── late_scalar.cpp     ← LoadStoreForward + DeadStoreElim
│   │       │   ├── gvn.cpp             ← 全局值编号
│   │       │   ├── mem2reg.cpp         ← 内存→寄存器提升
│   │       │   ├── loop_opt.cpp        ← LICM + LoopUnroll + LoopIdiom
│   │       │   ├── loop_simplify.cpp   ← 循环规范化（骨架）
│   │       │   ├── indvar.cpp          ← 归纳变量简化
│   │       │   ├── address_recurrence.cpp ← 地址递推（框架）
│   │       │   ├── reassociate.cpp     ← 表达式重关联（骨架）
│   │       │   ├── simplify_inst.cpp   ← 指令简化
│   │       │   ├── global_opt.cpp      ← 全局优化
│   │       │   ├── reg_alloc.cpp       ← 寄存器分配（框架）
│   │       │   └── adce.cpp            ← 积极死代码消除（未挂接）
│   │       └── cf/
│   │           └── simplify_cfg.cpp    ← CFG 简化
│   ├── backend/                    ← 后端
│   │   ├── codegen.h               ← CodeGen 接口
│   │   ├── isel.cpp                ← 指令选择 + 汇编生成（1518 行）
│   │   └── peephole.cpp            ← 窥孔优化
│   ├── lowering/                   ← 层间转换
│   │   └── lower_hir_to_loop.cpp   ← HIR→Loop 降低
│   └── rewrite/
│       └── ir_rewrite.cpp          ← 代数重写
├── tests/
│   ├── run_cases.py                ← 功能测试运行器
│   ├── bench_cases.py              ← 性能测试运行器
│   ├── sysy_runtime_stub.c         ← SysY 运行时桩
│   └── ...各种 test_*.py
├── scripts/
│   ├── regression_check.sh         ← 回归测试脚本
│   └── bisect_pass.sh              ← Pass 二分定位脚本
├── build/                          ← 构建目录
└── CMakeLists.txt                  ← 构建配置
```

### 0.6 怎么编译、怎么测试、怎么调试

**所有操作都在 WSL 终端里执行**（不是 Windows CMD）。

**编译**：
```bash
cd /mnt/c/Users/34353/Desktop/arm_xjx/compiler2026-arm/build
cmake .. -DCMAKE_BUILD_TYPE=Release
make -j$(nproc)
# 成功后会生成 ./compiler 可执行文件
```

**编译单个测试用例**：
```bash
# 1. 用我们的编译器把 .sy 编译成 .s（汇编）
./compiler -S -o /tmp/test.s /mnt/c/Users/34353/Desktop/arm_xjx/测试样例/functional/functional/000_main.sy -O1

# 2. 用 GCC 交叉编译器把 .s 链接成可执行文件
aarch64-linux-gnu-gcc -static -o /tmp/test /tmp/test.s ../tests/sysy_runtime_stub.o

# 3. 用 QEMU 模拟执行
qemu-aarch64 /tmp/test
echo $?   # 查看返回值
```

**批量功能测试**：
```bash
cd /mnt/c/Users/34353/Desktop/arm_xjx/compiler2026-arm

# 功能测试（100 个用例，O1）
python3 tests/run_cases.py ../测试样例/functional/functional/*.sy --compiler-arg -O1

# H-功能测试（40 个用例，O1）
python3 tests/run_cases.py ../测试样例/functional/h_functional/*.sy --compiler-arg -O1

# 性能用例正确性（60 个用例，O1）
python3 tests/run_cases.py ../测试样例/performance/*.sy --compiler-arg -O1
```

**性能测试**（跑分）：
```bash
# 跑特定家族，对比 GCC -O2
python3 tests/bench_cases.py ../测试样例/performance/sl*.sy \
  --compiler-arg -O1 --repeat 3 --modes ours o2

# 全量跑分（耗时较长）
python3 tests/bench_cases.py ../测试样例/performance/*.sy \
  --compiler-arg -O1 --repeat 3 --modes ours o2 o3 \
  --output-dir benchmarks/latest
```

**调试单个用例（定位是哪个 Pass 出了问题）**：
```bash
# 用 COMPILER_MAX_PASSES 环境变量限制 Pass 数量
# 比如只跑前 11 个 Pass（不含 GVN）
COMPILER_MAX_PASSES=11 ./build/compiler -S -o /tmp/test.s test.sy -O1

# 或者用 bisect 脚本自动二分
bash scripts/bisect_pass.sh /path/to/failing_test.sy
```

### 0.7 当前 33 个 Pass 的执行顺序和实现深度

Pipeline 定义在 `src/opt/pipeline.cpp` 的 `Pipeline::all()` 中，按以下顺序执行：

| # | Pass 名 | 文件 | 做什么 | 实现状态 |
|---|---------|------|--------|---------|
| 1 | Mem2RegPass | mem2reg.cpp | 栈变量→寄存器 | 基本可用（单块） |
| 2 | SimplifyPhiPass | mem2reg.cpp | 同源 Phi→Copy | ✅ 完整 |
| 3 | DeadPhiElimPass | mem2reg.cpp | 删死 Phi | ✅ 完整 |
| 4 | LowerPhiPass | mem2reg.cpp | Phi→前驱块 Copy | ✅ 完整 |
| 5 | EarlyConstFoldPass | early_scalar.cpp | 早期常量折叠 | ✅ 完整 |
| 6 | EarlyCSEPass | early_scalar.cpp | 早期公共子表达式消除 | ✅ 完整 |
| 7 | ConstantFoldPass | scalar.cpp | 常量折叠+传播 | ✅ 完整 |
| 8 | CopyPropagationPass | scalar.cpp | Copy 链折叠 | ✅ 完整 |
| 9 | DCEPass | scalar.cpp | 死代码消除 | ✅ 完整 |
| 10 | LoadStoreForwardPass | late_scalar.cpp | Store→Load 转发 | ✅ 完整（块内） |
| 11 | DeadStoreElimPass | late_scalar.cpp | 死 Store 消除 | ✅ 完整（块内） |
| 12 | GVNPass | gvn.cpp | 全局值编号 | 历史快照：当前主线为保守 no-op |
| 13 | PruneUnreachablePass | simplify_cfg.cpp | 删不可达块 | ✅ 完整 |
| 14 | GEPOptimizePass | scalar.cpp | GEP 优化+循环融合+零填充 | 历史快照：当前仅保留安全子集 |
| 15 | SynthConstArrayPass | scalar.cpp | 常量数组→静态数据 | ✅ 可用 |
| 16 | BitIdiomPass | — | 位运算 idiom | ✅ 可用 |
| 17 | MulDivOptPass | — | 常量除法→magic number | ✅ 可用 |
| 18 | RotateIdiomPass | — | Mul(x,2)→Shift | ✅ 可用 |
| 19 | IRRewritePass | ir_rewrite.cpp | 代数化简 | ✅ 完整 |
| 20 | TailCallElimPass | tail_call.cpp | 尾调用标记 | 基本 |
| 21 | TinyHelperInlinePass | helper_inline.cpp | 小函数内联 | ✅ 可用 |
| 22 | ReassociatePass | reassociate.cpp | 表达式重关联 | ⚠ 骨架 |
| 23 | SimplifyInstPass | simplify_inst.cpp | 指令简化 | ⚠ 骨架 |
| 24 | GlobalOptPass | global_opt.cpp | 全局变量优化 | 基本 |
| 25 | LICMPass | loop_opt.cpp | 循环不变量外提 | 部分可用 |
| 26 | LoopSimplifyPass | loop_simplify.cpp | 循环规范化 | ⚠ 骨架（空操作） |
| 27 | IndVarSimplifyPass | indvar.cpp | 归纳变量简化 | 部分 |
| 28 | AddressRecurrencePass | address_recurrence.cpp | 地址递推重写 | 历史快照：当前为窄实现 + 真实重写 |
| 29 | LoopIdiomPass | loop_opt.cpp | 零填充→MemZero | 基本可用 |
| 30 | LoopUnrollPass | loop_opt.cpp | 循环展开 | ⚠ 骨架（空操作） |
| 31 | RegAllocPass | reg_alloc.cpp | 寄存器分配 | ⚠ 框架（未被后端使用） |
| 32 | CleanupPipelinePass | — | 清理 | ✅ |
| 33 | StatsCollectPass | — | 统计收集 | ✅ |

标记 ⚠ 的 Pass 是后续开发的重点——它们已经注册到 pipeline 但还没有实际功能。

### 0.8 当前性能差距和根因

| 热点用例 | 我们 (ms) | GCC -O2 (ms) | 差距倍数 | 根因 |
|----------|----------:|------------:|---------:|------|
| sl1 | ~55,585 | ~4,189 | **13.3x** | `a[i*600*600+j*600+k]` 每次重算地址 |
| transpose0 | ~77,241 | ~7,845 | **9.8x** | `matrix[i*rowsize+j]` 每次重算地址 |
| matmul1 | 超时 | ~44,502 | **>4x** | 地址递推 + 累加器未提升 |
| h-5 | ~129,390 | ~26,020 | **5.0x** | 循环热点地址 |

**根因链**（为什么这么慢）：
```
for (j=0; j<n; j++)
    sum += a[i*n + j];    ← 这是 SysY 的典型热点

当前编译出的每次内层迭代做了什么：
  1. Load i 从栈       ← 因为 i 是栈变量
  2. Load n 从栈
  3. mul  w8, w_i, w_n  ← 每次都重新算 i*n
  4. Load j 从栈
  5. add  w9, w8, w_j   ← i*n + j
  6. lsl  w10, w9, #2   ← (i*n+j) * 4 字节
  7. ldr  w11, [base, w10]  ← 终于读到 a[i*n+j]
  8. Load sum 从栈
  9. add  w12, w11, w_sum
  10. Store sum 到栈    ← 又写回栈

GCC -O2 做了什么：
  1. ldr  w11, [x_ptr], #4   ← ptr 每次 +4，直接递推
  2. add  w_sum, w_sum, w11  ← sum 在寄存器里，不碰栈

GCC 每次迭代只有 2 条指令，我们有 10 条。这就是 5-13 倍差距的来源。
```

**需要做的三件事**：
1. **地址递推**：把 `i*n+j` 改写为 `ptr += 4`（最关键，Phase C）
2. **累加器提升**：把 `sum` 从栈上搬到寄存器里（Phase D）
3. **循环规范化**：让上面两个优化能稳定匹配到循环结构（Phase B）

### 0.9 硬性约束

1. **禁止**根据函数名 / 变量名 / 文件名 / benchmark 名做特殊优化
2. **`-O1` 是唯一的优化级别**——所有优化都挂在 `-O1` pipeline 上
3. **目标硬件**：Cortex-A53（顺序双发射、无硬件预取、L1D 32KB）
4. **SysY 语言**：C 子集，只有 int / float / 数组，无指针、无 struct
5. **每改一行代码，都必须跑功能测试确认不破坏正确性**

---

## Phase A：正确性修复 + 安全网 ✅ 已完成

> 这个 Phase 已于 2026-05-18 完成，记录在这里作为参考。

### A.1 做了什么

**问题**：`optimization_scheduling1/2/3` 三个测试用例在 `-O1` 下输出错误，`-O0` 正确。

**根因**：`src/opt/passes/loop/gvn.cpp` 的 GVN Pass 有严重 bug——它没有把 `Load`、`Store`、`SysYCall`、`MemZero`、`MemSet` 排除在值编号之外。

**什么意思**：GVN 看到两条 `Load %5`（从同一个地址读），即使中间有 `Store %5, %new_value` 改写了这个地址，GVN 仍然认为第二次 Load 和第一次 Load 等价，直接替换成了第一次的旧值。

**修复**：在 `gvn.cpp` 第 51 行的跳过列表中增加了这些 Op：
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

1. **`pipeline.cpp` 增加了 `COMPILER_MAX_PASSES` 环境变量支持**——方便调试时只跑前 N 个 Pass
2. **`scripts/regression_check.sh`**——一键回归测试脚本
3. **`scripts/bisect_pass.sh`**——自动逐 Pass 二分定位 bug 的脚本

### A.3 验证结果

```
optimization_scheduling1: PASS ✅
optimization_scheduling2: PASS ✅
optimization_scheduling3: PASS ✅
functional 100/100 (O1): PASS ✅
h_functional 40/40 (O1): PASS ✅
```

### A.4 经验教训

- **所有操作内存的指令（Load/Store/Call/SysYCall/MemZero/MemSet）都不能参与纯值层面的优化**——这是编译器正确性的铁律
- **碰到正确性 bug，第一步永远是二分定位到具体 Pass**——用 `COMPILER_MAX_PASSES` 或 `bisect_pass.sh`
- **每次修改 Pass 后，必须立刻跑 `regression_check.sh`**

---

## Phase B：循环规范化

> 预计工作量：2-3 天
>
> **为什么必须先做这个**：后面的地址递推（Phase C）和累加器提升（Phase D）都需要可靠地找到循环的 preheader、body、latch、exit。当前 `LoopSimplifyPass` 是空壳（只设了 `changed=true` 但什么都没做），循环结构全靠 `lower_hir_to_loop.cpp` 的启发式分析，不够稳定。

### B.1 你要改的文件

```
主要修改：src/opt/passes/loop/loop_simplify.cpp （当前 51 行 → 目标 ~250 行）
可能微调：src/lowering/lower_hir_to_loop.cpp
新建测试：tests/test_loop_simplify.py
```

### B.2 当前 LoopSimplifyPass 长什么样

打开 `src/opt/passes/loop/loop_simplify.cpp`，你会看到：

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

### B.3 需要实现什么

#### B.3.1 Preheader 插入

**什么是 Preheader**：循环头（header）的唯一非回边前驱。确保循环入口只有一个来源。

**为什么需要**：后续所有循环优化都需要在「循环开始前」插入初始化代码（比如地址递推的初始地址、累加器的初始值）。没有 preheader 就无处插入。

**当前状态**：`lower_hir_to_loop.cpp` 已经尝试标记 preheader（取 header 的第一个小于 header 索引的前驱），但没有保证它是唯一的。

**什么时候需要插入新的 preheader**：当 header 有多个非回边前驱时。

**实现步骤**：

```
输入: 
  header 块索引 = h
  header 的前驱列表 = [p1, p2, ..., latch1, latch2, ...]
  其中 pi < h 的是前向边（进入循环的），latchi >= h 的是回边

如果前向边前驱只有 1 个：不需要做任何事
如果前向边前驱 > 1 个：
  1. 创建一个新的空基本块 preheader，标签 = header.label + ".ph"
  2. preheader 的最后一条指令是 Br 跳到 header
  3. 把所有前向边前驱的终止跳转目标从 header 改为 preheader
  4. 更新 header 中 Phi 节点的标签：前向边的来源标签改为 preheader 的标签
  5. 把新块插入到 func.blocks 中 header 之前的位置
```

**具体代码框架**：

```cpp
bool run(Function& func, AnalysisManager& am) override {
    auto& cfg = am.get<CFGAnalysis>(func);
    bool changed = false;

    // 找所有循环头
    // 循环头的特征：有一条从后面块来的回边（即存在前驱 p，p >= 当前块索引）
    for (size_t bi = 1; bi < func.blocks.size(); ++bi) {
        bool hasBackEdge = false;
        std::vector<int> forwardPreds;   // 前向前驱
        std::vector<int> backPreds;      // 回边前驱

        for (int p : cfg.preds[bi]) {
            if (static_cast<size_t>(p) >= bi) {
                hasBackEdge = true;
                backPreds.push_back(p);
            } else {
                forwardPreds.push_back(p);
            }
        }

        if (!hasBackEdge) continue;           // 不是循环头
        if (forwardPreds.size() <= 1) continue; // 已经只有一个前向前驱，不需要插入

        // --- 需要插入 preheader ---

        // 1. 创建新块
        BasicBlock preheader;
        preheader.label = func.blocks[bi].label + "_ph";
        Instr br;
        br.op = Op::Br;
        br.label = func.blocks[bi].label;
        preheader.instrs.push_back(std::move(br));

        // 2. 把前向前驱的跳转目标改为 preheader
        for (int p : forwardPreds) {
            auto& predBlock = func.blocks[p];
            for (auto& inst : predBlock.instrs) {
                if (inst.label == func.blocks[bi].label)
                    inst.label = preheader.label;
                // CondBr 还要改 falseBranch
                // （如果你的 CondBr 用 inst.strVal 存 false 分支的话）
            }
        }

        // 3. 更新 header 中 Phi 的来源标签
        for (auto& inst : func.blocks[bi].instrs) {
            if (inst.op != Op::Phi) continue;
            for (size_t li = 0; li < inst.phi_labels.size(); ++li) {
                for (int p : forwardPreds) {
                    if (inst.phi_labels[li] == func.blocks[p].label) {
                        inst.phi_labels[li] = preheader.label;
                    }
                }
            }
        }

        // 4. 插入新块到 header 之前
        func.blocks.insert(func.blocks.begin() + static_cast<long>(bi), std::move(preheader));
        changed = true;

        // 注意：插入后所有块索引都变了，需要重新分析 CFG
        // 最安全的做法是 break 出来，让框架重新跑这个 Pass
        break;
    }

    return changed;
}
```

**注意事项**：
- 插入新块后，所有块的索引都会改变！所以每次只插入一个块，然后 `return true` 让 pipeline 重新构建 CFG 再跑一次
- 要确保 `CondBr` 的两个分支目标都被正确更新
- 测试时先用最简单的 `while(i<n) { ... }` 验证

#### B.3.2 确认 CondBr 的分支标签存储方式

在你动手之前，先搞清楚 `CondBr` 的跳转目标是怎么存的。看 `hir.h` 中 `BasicBlock` 的定义：

```cpp
struct BasicBlock {
    std::string label;
    std::vector<Instr> instrs;
    std::string trueBranch, falseBranch;  // ← 这两个字段
};
```

**但实际上**，`CondBr` 的跳转目标可能存在 `Instr` 的 `label` 字段里（true 分支）和 `BasicBlock` 的 `falseBranch` 字段里。你需要确认具体用的是哪种。

**怎么确认**：用调试输出看一个带 if-else 的用例编译后的 IR 结构。你可以临时在 `pipeline.cpp` 的 `dumpFunctionForDebug` 里加打印。

### B.4 验证方法

**每改一步都要验证**：

```bash
# 1. 编译
cd /mnt/c/Users/34353/Desktop/arm_xjx/compiler2026-arm/build
make -j$(nproc)

# 2. 功能测试
python3 ../tests/run_cases.py ../../测试样例/functional/functional/*.sy --compiler-arg -O1
# 必须 100/100

python3 ../tests/run_cases.py ../../测试样例/functional/h_functional/*.sy --compiler-arg -O1
# 必须 40/40

# 3. 性能用例正确性
python3 ../tests/run_cases.py ../../测试样例/performance/*.sy --compiler-arg -O1
# 必须全 PASS（包括 optimization_scheduling）

# 4. 保护领先家族
python3 ../tests/bench_cases.py ../../测试样例/performance/fft*.sy \
  ../../测试样例/performance/conv2d*.sy \
  --compiler-arg -O1 --repeat 1 --modes ours o2
# fft 和 conv2d 的 score 不能明显下降
```

### B.5 Phase B 完成标准

```
□ LoopSimplifyPass 能为多前向前驱的循环头插入 preheader
□ functional 100/100 (O1)
□ h_functional 40/40 (O1)
□ performance 正确性全 PASS
□ fft/conv2d 分数未退化
```

### B.6 常见踩坑

1. **块索引漂移**：插入新块后所有后续块的索引都 +1，CFG/支配树/循环描述符全部失效。必须让框架重新分析。
2. **Phi 标签不一致**：改了前驱跳转目标但忘了改 Phi 的 `phi_labels`，会导致 Phi 取到错误的值。
3. **CondBr 只改了一个方向**：`CondBr` 有 true 和 false 两个分支，两个都要检查。
4. **忘了测 O0**：`LoopSimplifyPass` 只在 `-O1` 运行，但你也要确保 `-O0` 没被影响。

---

## Phase C：地址递推重写（最高优先级、最大收益）

> 预计工作量：3-5 天
>
> **这是整个项目最重要的一步**。根据 benchmark 数据，地址递推不做，sl/transpose/matmul 永远差 5-13 倍。做了，差距能缩小到 2 倍以内。

### C.1 你要改的文件

```
主要重写：src/opt/passes/loop/address_recurrence.cpp （当前 182 行 → 目标 ~450 行）
可能微调：src/opt/passes/loop/loop_opt.cpp 中的 LICMPass
新建测试：tests/test_address_recurrence.py
```

### C.2 当前 AddressRecurrencePass 做了什么

当前实现（182 行）只做了一件事：**行基址外提**。

对于 `a[i*n+j]`，当前 Pass 能识别出 GEP 的索引是 `i*n+j` 这种形式，然后把 `GEP(a, i*n)` 提到 preheader，body 中改为 `GEP(row_base, j)`。

**但这还远远不够**。因为：
- body 中的 `GEP(row_base, j)` 仍然是 `row_base + j*4`——每次迭代都在重算 `j*4`
- 应该改为指针递推：`ptr = row_base; ptr += 4` 每次直接递增

### C.3 目标：把什么变成什么

**优化前**（每次内层迭代）：
```
%idx = Load %j_addr                    ; 从栈读 j
%offset = Mul %i_times_n, %idx         ; 或直接用 j
%addr = GEP %array_base, %offset       ; base + offset*4
%val = Load %addr                      ; 读值
```

**优化后**（每次内层迭代）：
```
; 在 preheader 中：
;   %ptr_init = GEP %array_base, %i_times_n   ← 行基址
; 在 header 中：
;   %ptr = Phi [%ptr_init, preheader], [%ptr_next, latch]
; 在 body 中：
%val = Load %ptr                                ← 直接用指针读
%ptr_next = GEP %ptr, %const_1                  ← ptr += 4 bytes
```

### C.4 分步实现

把这个大任务拆成 4 个小步骤，每步都可以独立验证。

#### 步骤 C.4.1：一维顺序地址递推

先只处理最简单的模式：`a[i]` 其中 `i` 是循环归纳变量，步长为 1。

**匹配条件**：
```
循环是 counted loop，step_imm = 1
body 中有 GEP(base, index_load)
其中 index_load = Load(loop.index_addr_reg)  ← 即读取循环变量 i
base 是循环不变量
```

**变换方法**：
```
1. 在 preheader 中计算初始地址：
   %init_addr = GEP base, init_value      ; base + init*4

2. 在 header 中插入 Phi：
   %ptr = Phi [%init_addr, preheader], [%ptr_next, latch]

3. 在 body 中替换原来的 GEP：
   原来: %addr = GEP base, j_load    → 替换为: %addr = Copy %ptr

4. 在 latch 中（或 body 末尾）插入递增：
   %ptr_next = GEP %ptr, %const_1    ; ptr += 1*4 = 4 bytes
```

**具体代码**：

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

        // 安全检查：所有块索引合法
        int maxBlock = static_cast<int>(func.blocks.size());
        if (loopDesc.preheader >= maxBlock || loopDesc.body_entry >= maxBlock ||
            loopDesc.header >= maxBlock || loopDesc.latch >= maxBlock) continue;

        auto& preheader = func.blocks[loopDesc.preheader];
        auto& header = func.blocks[loopDesc.header];
        auto& body = func.blocks[loopDesc.body_entry];

        // 确保 preheader 和 body 非空，且 preheader 最后是 Br
        if (preheader.instrs.empty() || preheader.instrs.back().op != Op::Br) continue;
        if (body.instrs.empty()) continue;

        // 在 body 中找模式：GEP(base, index_load) 其中 index_load 读的是循环变量
        for (size_t ii = 0; ii < body.instrs.size(); ++ii) {
            auto& inst = body.instrs[ii];
            if (inst.op != Op::GEP || inst.args.size() != 2) continue;

            int baseReg = inst.args[0];
            int indexReg = inst.args[1];

            // indexReg 必须是 Load(index_addr_reg)
            if (!isLoadFromLoopIndex(func, indexReg, loopDesc)) continue;

            // baseReg 必须是循环不变量
            if (!isInvariantForLoop(func, loopDesc, baseReg)) continue;

            // ✅ 匹配成功！开始重写

            int ptrInitReg = nextReg++;    // preheader 中的初始地址
            int ptrPhiReg = nextReg++;     // header 中的 Phi
            int ptrNextReg = nextReg++;    // body 中的 ptr += 4
            int constOneReg = nextReg++;   // 常量 1

            // --- 1. preheader 中：%ptr_init = GEP base, init_value ---
            Instr gepInit;
            gepInit.op = Op::GEP;
            gepInit.dest = ptrInitReg;
            gepInit.args = {baseReg, loopDesc.init_reg};
            gepInit.type = common::ptrTy();
            // 插在 preheader 最后一条 Br 之前
            preheader.instrs.insert(preheader.instrs.end() - 1, std::move(gepInit));

            // --- 2. header 中：%ptr = Phi [ptr_init, preheader], [ptr_next, latch] ---
            Instr phi;
            phi.op = Op::Phi;
            phi.dest = ptrPhiReg;
            phi.args = {ptrInitReg, ptrNextReg};
            phi.phi_labels = {preheader.label, func.blocks[loopDesc.latch].label};
            phi.type = common::ptrTy();
            // 插在 header 的开头（Phi 必须在所有其他指令之前）
            header.instrs.insert(header.instrs.begin(), std::move(phi));

            // --- 3. body 中：把原来的 GEP 替换为 Copy ptr ---
            // 注意：因为在 header 插了一条指令，如果 body == header，ii 要调整
            // 但如果 body_entry != header（通常如此），就不需要
            inst.op = Op::Copy;
            inst.args = {ptrPhiReg};

            // --- 4. body/latch 中：常量 1 + ptr_next = GEP ptr, 1 ---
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

            // 插在 latch 块的最后一条 Br 之前
            auto& latch = func.blocks[loopDesc.latch];
            latch.instrs.insert(latch.instrs.end() - 1, std::move(constOne));
            latch.instrs.insert(latch.instrs.end() - 1, std::move(gepNext));

            changed = true;
            break;  // 每个循环只处理一个 GEP，避免复杂交互
        }
    }

    return changed;
}
```

**验证**：
```bash
# 编译
make -j$(nproc)

# 功能测试（这一步必须 100% 通过才能继续）
python3 ../tests/run_cases.py ../../测试样例/functional/functional/*.sy --compiler-arg -O1
python3 ../tests/run_cases.py ../../测试样例/functional/h_functional/*.sy --compiler-arg -O1

# 看看简单的一维遍历有没有改善
python3 ../tests/bench_cases.py ../../测试样例/performance/sl*.sy \
  --compiler-arg -O1 --repeat 1 --modes ours o2
```

#### 步骤 C.4.2：二维地址递推（`a[i*n+j]` 模式）

在 C.4.1 的基础上，增加对 `GEP(base, i*n+j)` 的处理。

**匹配条件**：
```
GEP(base, index_expr) 其中 index_expr 由以下之一定义：
  - Add(Mul(outer_iv, stride), inner_iv_load)   ← 即 i*n + j
  - Add(invariant, inner_iv_load)                ← 即 某个不变量 + j
```

**变换方法**：
```
1. 外提行基址到 preheader：
   %row_base = GEP base, invariant_part   ; base + i*n (或其他不变部分)

2. 对内层循环应用一维递推（同 C.4.1）：
   %ptr = Phi [%row_base, inner_preheader], [%ptr_next, inner_latch]
   %ptr_next = GEP %ptr, 1
```

**关键点**：这需要区分内层循环和外层循环。当前 `CanonicalLoop` 有 `depth` 字段和 `parent_header` 字段可以用来判断嵌套关系。

**简化策略**：先只处理 `body_entry == latch` 的简单循环（循环体只有一个基本块），这覆盖了 sl/transpose 的核心热点。

**验证**：
```bash
make -j$(nproc)
python3 ../tests/run_cases.py ../../测试样例/functional/functional/*.sy --compiler-arg -O1  # 必须 100/100
python3 ../tests/run_cases.py ../../测试样例/performance/*.sy --compiler-arg -O1  # 必须全 PASS

# 关键指标
python3 ../tests/bench_cases.py ../../测试样例/performance/sl*.sy \
  --compiler-arg -O1 --repeat 3 --modes ours o2
# sl1 目标：从 ~55s 降到 <15s
```

#### 步骤 C.4.3：多 GEP 支持

一个循环体内可能有多个 GEP 访问同一个数组或不同数组。比如：
```c
x[i][j][k] = (x[i-1][j][k] + x[i+1][j][k] + ...) / f;
```

**策略**：对每个可递推的 GEP 各自建立独立的递推链。每个 GEP 有自己的 Phi 和递增指令。

**注意**：不要一次处理太多。先确保单 GEP 的版本稳定了再做这一步。

#### 步骤 C.4.4：与 LICM 协同

`LICMPass`（第 25 个 Pass）在 `AddressRecurrencePass`（第 28 个）之前运行。LICM 应该已经把 `i*n` 这种外层循环不变量提到了外层 preheader。

但如果 LICM 没有做到（因为它目前只提纯标量不变量），你可能需要：
1. 让 LICM 也能提 `Mul(循环外变量, 循环外变量)` 这种模式
2. 或者在 AddressRecurrencePass 内部自己做外提

**建议**：先跑 benchmark 看 C.4.1 和 C.4.2 的效果，如果不够好再回来强化 LICM。

### C.5 Phase C 完成标准

```
□ 一维顺序地址 a[i] → 指针递推
□ 二维地址 a[i*n+j] → 行基址外提 + 内层指针递推
□ functional 100/100 (O1)
□ h_functional 40/40 (O1)
□ performance 正确性全 PASS
□ sl1: 从 ~55s 降到 <15s（目标 <8s）
□ transpose0: 从 ~77s 降到 <15s
□ fft/conv2d 分数未退化
```

### C.6 常见踩坑

1. **Phi 节点位置**：Phi 必须在基本块的最开头，在所有其他指令之前。如果你插在中间会导致验证器报错。
2. **body_entry vs latch**：很多简单循环 `body_entry == latch`（循环体只有一个块）。这时候递增指令也要插在这个块里，要注意顺序：先用 ptr 做 load，再递增 ptr。
3. **init_reg 可能是 0 的 Copy**：`loopDesc.init_reg` 通常是一个 `Copy imm=0` 的寄存器。GEP 到 0 偏移 = base 本身，这是正确的。
4. **GEP 的语义是 base + index * 4**：不是 base + index。所以 `GEP(ptr, 1)` 是地址 +4 字节（一个 int 的大小），不是 +1。
5. **不要在遍历 instrs 的同时 insert**：先收集要改的位置，遍历完再统一修改。或者每次只改一个循环就 break + return true。
6. **改完必须跑功能测试**：地址计算哪怕错一位就是段错误或读错值，非常容易出错。

---

## Phase D：RMW 累加器提升

> 预计工作量：2-3 天
>
> **为什么排在地址递推后面**：地址递推解决的是「怎么更快地找到数据」，累加器提升解决的是「找到数据后怎么更快地处理」。两者叠加效果最好。

### D.1 问题是什么

看 `sum += a[i]` 在当前编译器中变成了什么：

```
; 每次循环迭代：
Load  %sum_val, %sum_addr    ; 从栈读 sum
Load  %a_val, %a_ptr         ; 从数组读 a[i]
Add   %new_sum, %sum_val, %a_val
Store %sum_addr, %new_sum    ; 写回栈
```

每次迭代都要读栈 + 写栈。GCC 则把 `sum` 放在寄存器里，整个循环只在最后写一次。

### D.2 你要改的文件

```
新建：src/opt/passes/loop/rmw_promotion.cpp （~200 行）
修改：src/opt/pipeline.cpp （加一行注册）
新建：tests/test_rmw_promotion.py
```

### D.3 RMW 模式定义

**RMW = Read-Modify-Write**。在一个循环中，如果某个栈地址被这样使用：
```
Load  %val,     %addr    ; Read
XXX   %new_val, %val, ?  ; Modify（Add/Sub/Mul/...）
Store %addr,    %new_val ; Write
```

并且这个 `%addr` 在循环中没有被其他地方写（Store），没有被 Call/SysYCall 可能修改（因为是局部变量），那么就可以提升。

### D.4 变换方法

```
优化前：
  preheader:
    ...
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
    %acc = Phi [%init, preheader], [%new, body]   ← 寄存器累加
    CondBr → body / exit

  body:
    %new = Add %acc, %something   ← 直接用 Phi 值，不再 Load
    Br → header                    ← 不再 Store

  exit:
    Store %addr, %acc_or_new      ← 循环后写一次
```

### D.5 实现步骤

#### 步骤 D.5.1：检测 RMW 模式

```cpp
struct RMWCandidate {
    int addr_reg;         // 被读写的地址寄存器
    int load_block;       // Load 所在的块索引
    int load_index;       // Load 在块中的指令索引
    int store_block;      // Store 所在的块索引
    int store_index;      // Store 在块中的指令索引
    int load_dest;        // Load 的目标寄存器
    int store_value;      // Store 写入的值寄存器
    Op modify_op;         // 修改操作（Add/Sub/Mul/...）
};
```

**检测算法**：
```
对每个循环中的每个 Store(addr, new_val)：
  1. 在同一循环中找 Load(addr) → old_val
  2. 追踪 new_val 的定义链，看是否是 old_val 经过纯运算得到的
  3. 确认 addr 不被循环内其他 Store 写
  4. 确认循环内没有 Call/SysYCall（它们可能修改任何内存）
  5. 如果以上都满足，记录为 RMW 候选
```

**SysY 简化**：SysY 没有指针，局部变量的栈地址不可能被别名访问。所以只要 `addr` 是 Alloca 产生的地址，并且循环内只有一处 Store 到这个地址，就一定安全。

#### 步骤 D.5.2：执行提升

```cpp
bool promoteRMW(Function& func, const loop::CanonicalLoop& loop,
                const RMWCandidate& candidate, int& nextReg) {
    auto& preheader = func.blocks[loop.preheader];
    auto& header = func.blocks[loop.header];
    auto& body = func.blocks[loop.body_entry];

    int initReg = nextReg++;      // preheader 中 Load 的结果
    int phiReg = nextReg++;       // header 中 Phi 的结果

    // 1. preheader 中插入 Load
    Instr initLoad;
    initLoad.op = Op::Load;
    initLoad.dest = initReg;
    initLoad.args = {candidate.addr_reg};
    preheader.instrs.insert(preheader.instrs.end() - 1, std::move(initLoad));

    // 2. header 中插入 Phi
    Instr phi;
    phi.op = Op::Phi;
    phi.dest = phiReg;
    phi.args = {initReg, candidate.store_value};
    phi.phi_labels = {preheader.label, func.blocks[loop.latch].label};
    header.instrs.insert(header.instrs.begin(), std::move(phi));

    // 3. body 中：把 Load 替换为 Copy(phi)
    body.instrs[candidate.load_index].op = Op::Copy;
    body.instrs[candidate.load_index].args = {phiReg};

    // 4. body 中：删除 Store（或替换为无操作）
    //    最安全的做法是标记为 Copy dest=-1（无效指令），后续 DCE 会清除
    body.instrs[candidate.store_index].op = Op::Copy;
    body.instrs[candidate.store_index].dest = -1;
    body.instrs[candidate.store_index].args = {};

    // 5. exit 中插入 Store 写回最终值
    if (loop.exit >= 0 && loop.exit < static_cast<int>(func.blocks.size())) {
        auto& exitBlock = func.blocks[loop.exit];
        Instr finalStore;
        finalStore.op = Op::Store;
        finalStore.args = {candidate.addr_reg, candidate.store_value};
        // 插在 exit 块的开头（在任何使用 sum 的指令之前）
        exitBlock.instrs.insert(exitBlock.instrs.begin(), std::move(finalStore));
    }

    return true;
}
```

**注意 `candidate.store_value`**：这是循环中最后一次 modify 产生的寄存器。Phi 的回边参数应该是这个值，exit 块的 Store 也写这个值。

#### 步骤 D.5.3：挂到 Pipeline

在 `pipeline.cpp` 中，把 `RMWPromotionPass` 加到 `AddressRecurrencePass` 之后：

```cpp
p.passes.push_back("AddressRecurrencePass");
p.passes.push_back("RMWPromotionPass");   // ← 新增
p.passes.push_back("LoopIdiomPass");
```

### D.6 验证方法

```bash
make -j$(nproc)

# 功能测试
python3 ../tests/run_cases.py ../../测试样例/functional/functional/*.sy --compiler-arg -O1
python3 ../tests/run_cases.py ../../测试样例/functional/h_functional/*.sy --compiler-arg -O1
python3 ../tests/run_cases.py ../../测试样例/performance/*.sy --compiler-arg -O1

# 关键指标：matmul 和 h-5 应该有明显改善
python3 ../tests/bench_cases.py ../../测试样例/performance/matmul*.sy \
  --compiler-arg -O1 --repeat 3 --modes ours o2

python3 ../tests/bench_cases.py ../../测试样例/performance/h-5*.sy \
  --compiler-arg -O1 --repeat 3 --modes ours o2
```

### D.7 Phase D 完成标准

```
□ 循环内 Load+Op+Store 同一地址 → Phi 寄存器累加
□ functional 100/100 (O1)
□ h_functional 40/40 (O1)
□ performance 正确性全 PASS
□ matmul 家族在 Phase C 基础上进一步改善
□ fft/conv2d 未退化
```

### D.8 常见踩坑

1. **Store 的 args 顺序是 {地址, 值}**：不是 {值, 地址}。搞反了就会把数据写到错误地址。
2. **Phi 的 args 顺序必须和 phi_labels 顺序一一对应**：`args={init, new}` 对应 `phi_labels={preheader_label, latch_label}`。
3. **exit 块可能不存在或不唯一**：检查 `loop.exit >= 0`。如果循环有多个出口，暂时跳过。
4. **不要提升全局变量的 RMW**：全局变量可能被 Call 修改。只提升 Alloca 产生的局部地址。
5. **Load 和 Store 必须在同一个循环体内**：如果 Load 在 header、Store 在 body，模式不同，需要分别处理。

---

## Phase E：循环变换（展开 / Idiom 增强）

> 预计工作量：3-4 天
>
> **前提**：Phase B-D 已完成并且功能测试全过。

### E.1 你要改的文件

```
重写：src/opt/passes/loop/loop_opt.cpp 中的 LoopUnrollPass（当前骨架 → ~300 行）
增强：src/opt/passes/loop/loop_opt.cpp 中的 LoopIdiomPass
新建：tests/test_loop_unroll.py
```

### E.2 循环展开（LoopUnrollPass）

当前 `LoopUnrollPass` 在 `loop_opt.cpp` 的 238-311 行，是纯骨架——检测了一些结构但没有做任何展开。

#### E.2.1 先做完全展开（最简单）

**什么是完全展开**：如果循环的迭代次数很小且编译期已知（比如 `for(i=0;i<4;i++)`），直接把循环体复制 N 次，删掉循环结构。

**匹配条件**：
```
loop.is_counted == true
loop.exact_trip_count > 0 && loop.exact_trip_count <= 16
loop.body_entry == loop.latch  (循环体只有一个块)
body 的指令数 <= 32
循环内没有 Call/SysYCall
```

**变换方法**：
```
原来：
  preheader → header → body (→ 回到 header) → exit

展开为：
  preheader:
    body_copy_0（i=0 时的 body 拷贝）
    body_copy_1（i=1 时的 body 拷贝）
    body_copy_2（i=2 时的 body 拷贝）
    body_copy_3（i=3 时的 body 拷贝）
    Br → exit
```

**具体操作**：
```
1. 取出 body 中的有效载荷指令（去掉 Br 和循环变量更新 Store）
2. 复制 trip_count 次
3. 每次复制时，所有 dest 寄存器重新编号（避免冲突）
4. 每次复制时，把 Load(index_addr_reg) 替换为 Copy imm=当前迭代号
5. 把所有复制后的指令插入 preheader（在最后的 Br 之前）
6. 把 preheader 的 Br 目标改为 exit 块
```

**验证**：写一个测试用例 `for(i=0;i<4;i++) a[i]=i+1;`，确认展开后没有循环结构了。

#### E.2.2 再做固定因子展开（进阶）

对于 `trip_count` 未知但 `step_imm == 1` 的循环，展开 4 倍 + 余数处理。

**变换方法**：
```
原来：for(i=0; i<n; i++) body(i)

展开为：
  // 主循环（4 次一组）
  for(i=0; i<(n/4)*4; i+=4) {
      body(i)
      body(i+1)
      body(i+2)
      body(i+3)
  }
  // 余数循环
  for(; i<n; i++) body(i)
```

**这比完全展开复杂很多**，建议：先做完全展开，跑分看效果，再决定要不要做固定因子展开。

### E.3 循环 Idiom 增强（LoopIdiomPass）

**当前实现状态（2026-05-18）：安全子集已落地。**

当前 `LoopIdiomPass` 已经能识别固定边界的零填充（`for(i=0;i<N;i++) a[i]=0` → `MemZero`）。

**需要增强的**：

#### E.3.1 运行时边界的零填充

当前只处理 `exact_trip_count > 0`（编译期已知边界）。需要扩展为也处理 `bound_reg` 是运行时值的情况：

```
for(i=0; i<n; i++) a[i] = 0;
→ MemZero(a, n*4)
```

**修改点**：在 `LoopIdiomPass::run()` 中，放宽 `tryGetConstInt(func, loop.bound_reg, boundConst)` 的检查——如果不是常量，就用 `bound_reg` 本身来计算字节数。

#### E.3.2 内存拷贝

```
for(i=0; i<n; i++) a[i] = b[i];
→ MemCopy(a, b, n*4)
```

当前仓库已新增 `Op::MemCopy`，并在后端 `isel.cpp` 中直接 lower 为 `bl memcpy`。

### E.4 Phase E 完成标准

```
□ 小 trip-count 循环（≤16）被完全展开
□ 运行时边界零填充 → MemZero
□ functional 100/100 (O1)
□ h_functional 40/40 (O1)
□ performance 正确性全 PASS
□ crypto 家族有改善（密集小循环受益于展开）
□ fft/conv2d 不退化
```

---

## Phase F：后端强化

> 预计工作量：3-5 天
>
> **前提**：Phase C/D 已完成，IR 层面的主要优化已经到位。

### F.1 为什么需要后端强化

即使 IR 层面已经做了地址递推和累加器提升，后端仍然把所有虚拟寄存器映射到栈上——这意味着每次使用一个虚拟寄存器都要从栈上 Load，用完再 Store 回去。

**当前后端的工作方式**（`isel.cpp`）：
```
每个虚拟寄存器 %r 有一个栈偏移 off(r)
要用 %r 时：ldr w8, [sp, #off(r)]      ← 从栈读到临时寄存器 w8
计算完后：  str w8, [sp, #off(result)]  ← 写回栈

w8, w9, w10 是固定的临时寄存器
```

这导致即使 IR 中已经用 Phi 做了累加器提升，后端仍然要频繁访问栈。

### F.2 你可以做的事（按优先级排序）

#### F.2.1 Post-index 寻址合并（最简单、收益明确）

**在 `peephole.cpp` 中新增规则**：
```asm
; 优化前（Phase C 产出的典型模式）：
ldr  w0, [x1]
add  x1, x1, #4

; 优化后：
ldr  w0, [x1], #4     ; post-index addressing，一条指令完成 load + 地址递增
```

**匹配条件**：
- `ldr wN, [xM]` 后面紧跟 `add xM, xM, #imm`
- imm 在 -256..255 范围内
- xM 在 ldr 和 add 之间没被其他指令使用

**实现**：在 `peephole.cpp` 的 `applyPeephole` 函数中加一个新规则。

#### F.2.2 MADD/MSUB 生成增强

当前 `isel.cpp` 已经有 madd/msub 支持。检查是否覆盖了所有 `Add(x, Mul(y,z))` 和 `Sub(x, Mul(y,z))` 模式。

#### F.2.3 LDP/STP 合并增强

当前 peephole 只合并相邻的 `ldr`/`str`。可以扩展为允许中间有 1-2 条无关指令的情况。

#### F.2.4 寄存器分配（高级，可选）

如果时间允许，可以让后端真正使用寄存器而不是全部走栈。但这改动量很大（需要重写大部分 `isel.cpp`），建议作为最后的优化手段。

### F.3 Phase F 完成标准

```
□ post-index addressing 合并可用
□ MADD/MSUB 覆盖率确认
□ LDP/STP 合并增强
□ functional 100/100 (O1)
□ 全量 benchmark 跑分，确认整体改善
□ fft/conv2d/huffman 不退化
```

---

## Phase G：高级能力（受控引入）

> 这个阶段是可选的。只有当 Phase B-F 全部完成、功能测试全过、主要热点家族已经显著改善之后，才考虑做这里的内容。

### G.1 可选能力列表

| 能力 | 难度 | 预期收益 | 说明 |
|------|------|---------|------|
| 软件预取 (prfm) | 低 | 中 | A53 无硬件预取，对大数组遍历有帮助 |
| 更强的常量传播 (SCCP) | 中 | 低-中 | 跨块传播常量，消除死分支 |
| 简单向量化 (NEON) | 高 | 高 | 4-wide int32/float32 SIMD |
| 完整寄存器分配 | 高 | 高 | 消除栈流量 |

### G.2 软件预取

Cortex-A53 没有硬件预取器，大数组遍历时 cache miss 严重。

**实现**：在循环体的开头插入 `prfm pldl1keep, [ptr, #N]`，提前预取 N 字节后的数据。

**N 的选择**：L1D 延迟 3-4 cycle，每次迭代大约 2-5 条指令，所以预取 4-8 次迭代后的地址。对于 int 数组，`N = 32`（8 个 int * 4 bytes）是合理的起点。

**在 peephole 或 isel 中添加**：
```asm
; 在循环体 load 之前插入
prfm pldl1keep, [x_ptr, #32]
ldr  w0, [x_ptr], #4
```

### G.3 NEON 向量化（窄范围）

只处理最简单的模式：
```c
for(i=0; i<n; i++) a[i] = b[i] + c[i];  // int32
```
→ 4-wide NEON：`ld1 + ld1 + add + st1`

**不做**：reduction、条件向量化、非连续访问。

---

## 附录 A：开发工作流总结

```
┌──────────────────────────────────────────────────────────┐
│                   每次改代码的流程                         │
│                                                          │
│  1. 改代码（只改必要的文件，不碰不相关的代码）              │
│  2. 编译：make -j$(nproc)                                │
│  3. 功能测试：                                           │
│     python3 tests/run_cases.py                           │
│       ../测试样例/functional/functional/*.sy              │
│       --compiler-arg -O1                                 │
│     → 必须 100/100                                       │
│  4. 如果功能测试有失败：                                  │
│     → 用 bisect_pass.sh 定位是哪个 Pass 出了问题          │
│     → 修复后重新跑                                       │
│  5. 功能测试全过后，跑性能测试看效果                       │
│  6. 确认领先家族未退化                                    │
│  7. 提交代码                                             │
└──────────────────────────────────────────────────────────┘
```

## 附录 B：速查命令表

```bash
# ===== 编译 =====
cd /mnt/c/Users/34353/Desktop/arm_xjx/compiler2026-arm/build
cmake .. && make -j$(nproc)

# ===== 功能测试 =====
cd /mnt/c/Users/34353/Desktop/arm_xjx/compiler2026-arm

# O0
python3 tests/run_cases.py ../测试样例/functional/functional/*.sy

# O1
python3 tests/run_cases.py ../测试样例/functional/functional/*.sy --compiler-arg -O1

# H-功能 O1
python3 tests/run_cases.py ../测试样例/functional/h_functional/*.sy --compiler-arg -O1

# 性能用例正确性 O1
python3 tests/run_cases.py ../测试样例/performance/*.sy --compiler-arg -O1

# ===== 性能测试 =====

# 特定家族
python3 tests/bench_cases.py ../测试样例/performance/sl*.sy \
  --compiler-arg -O1 --repeat 3 --modes ours o2

# 全量
python3 tests/bench_cases.py ../测试样例/performance/*.sy \
  --compiler-arg -O1 --repeat 3 --modes ours o2 o3 \
  --output-dir benchmarks/latest

# ===== 调试 =====

# 只跑前 N 个 Pass
COMPILER_MAX_PASSES=11 ./build/compiler -S -o /tmp/test.s test.sy -O1

# 自动二分定位
bash scripts/bisect_pass.sh /path/to/failing.sy

# 回归测试一键跑
bash scripts/regression_check.sh

# ===== 编译单个用例 =====
./build/compiler -S -o /tmp/test.s test.sy -O1        # 编译
aarch64-linux-gnu-gcc -static -o /tmp/test /tmp/test.s tests/sysy_runtime_stub.o  # 链接
qemu-aarch64 /tmp/test < test.in                       # 运行
```

## 附录 C：禁止事项

1. **禁止**根据函数名/变量名/文件名/benchmark 名做特殊优化
2. **禁止**在没跑完功能测试的情况下做性能优化
3. **禁止**跳过 Phase（B→C→D→E→F 必须按顺序）
4. **禁止**一次改多个 Pass 而不做中间验证
5. **禁止**为了「看起来更好」而重构不相关的代码
6. **禁止**让 `-O1` pipeline 依赖实验性 flag

## 附录 D：当前 Pipeline 33 个 Pass 的完整执行顺序

```
 1. Mem2RegPass           ← 栈变量→寄存器
 2. SimplifyPhiPass       ← 同源 Phi 折叠
 3. DeadPhiElimPass       ← 删死 Phi
 4. LowerPhiPass          ← Phi→前驱块 Copy
 5. EarlyConstFoldPass    ← 早期常量折叠
 6. EarlyCSEPass          ← 早期公共子表达式消除
 7. ConstantFoldPass      ← 常量折叠+传播
 8. CopyPropagationPass   ← Copy 链折叠
 9. DCEPass               ← 死代码消除
10. LoadStoreForwardPass  ← Store→Load 转发
11. DeadStoreElimPass     ← 死 Store 消除
12. GVNPass               ← 全局值编号
13. PruneUnreachablePass  ← 不可达块删除
14. GEPOptimizePass       ← GEP 优化+循环融合+零填充
15. SynthConstArrayPass   ← 常量数组→静态数据
16. BitIdiomPass          ← 位运算 idiom
17. MulDivOptPass         ← 常量除法→magic number
18. RotateIdiomPass       ← Mul(x,2)→Shift
19. IRRewritePass         ← 代数化简
20. TailCallElimPass      ← 尾调用标记
21. TinyHelperInlinePass  ← 小函数内联
22. ReassociatePass       ← 表达式重关联
23. SimplifyInstPass      ← 指令简化
24. GlobalOptPass         ← 全局变量优化
25. LICMPass              ← 循环不变量外提
26. LoopSimplifyPass      ← 循环规范化     ← Phase B 改这个
27. IndVarSimplifyPass    ← 归纳变量简化
28. AddressRecurrencePass ← 地址递推重写     ← Phase C 改这个
                          ← [这里插入 RMWPromotionPass]  ← Phase D
29. LoopIdiomPass         ← 循环 idiom 识别
30. LoopUnrollPass        ← 循环展开         ← Phase E 改这个
31. RegAllocPass          ← 寄存器分配
32. CleanupPipelinePass   ← 清理
33. StatsCollectPass      ← 统计
```
