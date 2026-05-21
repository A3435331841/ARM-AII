# 新编译器目录结构设计

## 核心原则

1. **加一个 Pass = 新建一个文件 + 一行注册**
2. **所有现有 C++ 代码可直接复制到对应位置**
3. **Pass 管理器读取依赖声明自动排序**
4. **不要过度设计——现在够用，将来能扩**

---

## 目录结构

```
compiler/
├── CMakeLists.txt              ← file(GLOB_RECURSE) 自动发现所有 .cpp
│
├── src/
│   ├── main.cpp                ← 入口：解析参数 → 调用管道
│   │
│   ├── common/
│   │   └── types.h             ← PrimType, Type, Token 等公共定义
│   │
│   ├── frontend/               ← 完全保留现有代码
│   │   ├── ast.h
│   │   ├── lexer.h / lexer.cpp
│   │   ├── parser.h / parser.cpp
│   │   └── sema.h / sema.cpp
│   │
│   ├── ir/                     ← 所有 IR 定义放一起
│   │   ├── hir.h               ← 现有 hir/hir.h（Op, Instr, BasicBlock, Function, Module）
│   │   ├── hir_builder.h/cpp   ← 现有 hir/hir_builder.*（AST→HIR）
│   │   └── lir.h               ← 现有 lir/arm.h（AArch64 指令定义）
│   │
│   ├── analysis/               ← 所有分析模块
│   │   ├── cfg.h/cpp           ← 现有 CFG 分析（从 pass_manager 拆出）
│   │   ├── dominators.h/cpp    ← 支配树
│   │   ├── loop_info.h/cpp     ← 循环检测
│   │   ├── use_count.h/cpp     ← 使用计数
│   │   ├── alias.h/cpp         ← 别名分析（新增，从资料 Section 5 来）
│   │   └── analysis_manager.h/cpp ← 分析管理器 + 失效追踪
│   │
│   ├── opt/                    ← 所有优化 Pass
│   │   ├── pass.h              ← Pass 基类 + REGISTER_PASS 宏
│   │   ├── pass_manager.h/cpp  ← Pass 管理器：自动拓扑排序 + 运行
│   │   │
│   │   ├── passes/             ← 每个 Pass 一个文件
│   │   │   ├── mem2reg.cpp
│   │   │   ├── scalar.cpp          ← 常量折叠 / CSE / DCE
│   │   │   ├── phi_utils.cpp       ← Phi 简化 / 消除 / Lower
│   │   │   ├── copy_propagate.cpp
│   │   │   ├── cfg_simplify.cpp    ← 死块消除 / 分支折叠
│   │   │   ├── licm.cpp
│   │   │   ├── loop_transform.cpp  ← 展开 / 融合 / GEP 削减
│   │   │   ├── inline.cpp          ← 内联 / 尾递归
│   │   │   ├── const_table.cpp     ← 常量表静态化
│   │   │   ├── pattern.cpp         ← 特殊模式
│   │   │   ├── bit_idiom.cpp       ← ★ 位运算识别
│   │   │   └── mul_div_opt.cpp     ← ★ Magic Number 除法
│   │   │
│   │   └── pipeline.cpp        ← 8 阶段编排（清晰可见的 Pass 顺序）
│   │
│   ├── codegen/                ← 代码生成 + 后端
│   │   ├── isel.h/cpp          ← 指令选择（从现有 codegen.cpp 拆出）
│   │   ├── reg_alloc.h/cpp     ← 寄存器分配（新增）
│   │   ├── scheduler.h/cpp     ← 指令调度（新增）
│   │   ├── peephole.h/cpp      ← 窥孔优化（新增）
│   │   └── asm_emitter.h/cpp   ← 现有 lir/asm_emitter.*
│   │
│   └── utils/
│       └── matcher.h/cpp       ← S 表达式模式匹配 DSL
```

## Pass 如何注册

每个 Pass 文件底部写一行：

```cpp
// mem2reg.cpp
class Mem2Reg : public Pass {
public:
    StringRef name() override { return "mem2reg"; }
    AnalysisKey requires() override { return AnalysisKey::DominatorTree | AnalysisKey::LoopInfo; }
    AnalysisKey invalidates() override { return AnalysisKey::CFG | AnalysisKey::UseCount; }
    bool run(Function& func) override { ... }
};
REGISTER_PASS(Mem2Reg);
```

Pass 管理器自动：
1. 收集所有注册的 Pass
2. 读取 `.requires()` 构建拓扑排序
3. 按 pipeline.cpp 定义的阶段顺序执行

## 迁移路线

| 步骤 | 内容 | 时间 |
|------|------|------|
| 1 | 新建目录结构 + CMakeLists.txt | 0.5天 |
| 2 | 复制 common/ frontend/ ir/ 现有代码 | 0.5天 |
| 3 | 从 pass_manager.cpp 拆出 analysis/ 模块 | 0.5天 |
| 4 | 从 pass_manager.cpp 拆出 opt/passes/ | 1天 |
| 5 | 从 codegen.cpp 拆出 isel + asm_emitter | 0.5天 |
| 6 | 写 Pass 基类 + Pass 管理器 | 0.5天 |
| 7 | 新增 reg_alloc / peephole 等缺失 Pass | 按需 |
