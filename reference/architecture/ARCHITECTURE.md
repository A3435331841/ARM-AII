# SysY2022 → ARMv8-A 编译器架构设计

> **目标比赛**：2026年全国大学生计算机系统能力大赛-编译系统实现赛-ARM赛道
> **核心要求**：`compiler -S -o testcase.s testcase.sy [-O1]` → ARMv8-A 64位汇编

---

## 0. 题目约束对照

### 0.1 基本约束

| # | 要求 | 架构响应 |
|---|------|----------|
| 1 | C++17，无外部库 | 纯 C++17 + STL |
| 2 | 项目只有一个 `main` | `src/main.cpp` 唯一入口 |
| 3 | 编译器名 `compiler` | CMake target = `compiler` |
| 4 | 功能测试：`compiler -S -o out.s in.sy` | 默认管线 |
| 5 | 性能测试：`compiler -S -o out.s in.sy -O1` | `-O1` 触发优化管线 |
| 6 | 输出可被 `aarch64-linux-gnu-gcc` 汇编+链接 `libsysy.a` | AAPCS64 + ELF |
| 7 | SysY 源文件无 `#include`，运行时函数由编译器隐式提供 | §0.4 运行时库内置注入 |
| 8 | 评测机 `clang++ -std=c++17` 编译 | 仅 `.h/.cpp` 文件 |
| 9 | ARMv8-A 64位 | ISel 目标 = A64 |
| 10 | CE/RE/TLE/WA/AC | §0.6 错误处理 |

### 0.2 语义边界（关键补全）

| # | 语义点 | 处理方式 | 遗漏风险 |
|---|--------|----------|----------|
| 1 | **putf 字符串字面量** | SysY 无 string 类型但支持 `"format"` 字面量给 putf。前端将其作为 `.rodata` 常量，传入地址 | WA |
| 2 | **短路求值** | `&&`/`||` 不能翻译为位运算指令，必须展开为 basic-block 分支 | WA |
| 3 | **隐式类型转换** | int↔float: `scvtf`/`fcvtzs`，或调用 `__aeabi_i2f`/`__aeabi_f2iz` | WA |
| 4 | **main 返回值** | main 返回结果被测评程序捕获作 exit code，必须确保 `w0` 为正确值 | WA |
| 5 | **数组形参第一维省略** | `int A[][N]`：推导 stride = N × elemSize | CE |
| 6 | **变量/函数同名** | 符号表分 namespace：var_namespace / func_namespace | CE |

### 0.3 SysY 语义的优化机会

| # | 机会 | 原因 | 受益 |
|---|------|------|------|
| 1 | **激进别名分析** | 无指针、无取地址、无类型双关。`A[i][j]` 和 `B[k][l]` 只要 A≠B 就永不 alias | 所有类（GVN/向量化/LICM 前提） |
| 2 | **函数调用目标全已知** | 无函数指针，所有 callee 编译时确定 | 调用图精确→内联更安全 |
| 3 | **const 全局完全内联** | `const int N=1024; int A[N][N]` → 直接替换 N=1024 为立即数，stride 直接计算 | 01_mm,conv2d,fft,h-10 |
| 4 | **数组初始化编译时展平** | `int a[5][3]={{1,2},{3},{5}}` → 语义分析直接展开为线性 `{1,2,0,3,0,0,5,0,0,...}` | 所有含数组初始化的类 |

### 0.4 运行时库内置注入

编译器在语义分析阶段，**在任何用户代码分析之前**，向全局作用域注入 13 个隐含声明：

```cpp
// 前端 SemAnalyzer::injectRuntimeLibrary()
globalScope.declareFunc("getint",     Int,   {});
globalScope.declareFunc("getch",      Int,   {});
globalScope.declareFunc("getfloat",   Float, {});
globalScope.declareFunc("getarray",   Int,   {Ptr(Int)});        // 参数类型检查宽松
globalScope.declareFunc("getfarray",  Int,   {Ptr(Float)});
globalScope.declareFunc("putint",     Void,  {Int});
globalScope.declareFunc("putch",      Void,  {Int});
globalScope.declareFunc("putfloat",   Void,  {Float});
globalScope.declareFunc("putarray",   Void,  {Int, Ptr(Int)});
globalScope.declareFunc("putfarray",  Void,  {Int, Ptr(Float)});
globalScope.declareFunc("putf",       Void,  {Ptr(Char)}, /*variadic*/);
globalScope.declareFunc("starttime",  Void,  {});
globalScope.declareFunc("stoptime",   Void,  {});
```

**注意**：
- `putf` 第一参数是字符串字面量地址，由前端识别字符串字面量→`.rodata`→`adrp+add` 传递
- `getarray` 参数类型不严格检查第一维（允许 `int A[1400][1400]; getarray(A);`）
- starttime/stoptime 的行号由运行时通过 libsysy.a 内建机制处理，编译器无需特殊处理

### 0.5 前端关键实现点

| 需求 | 实现 |
|------|------|
| `&&` 短路 | `if (a && b)` → `cond_br a, lhs_true, merge; lhs_true: cond_br b, true, merge` |
| `\|\|` 短路 | `if (a \|\| b)` → `cond_br a, true, rhs; rhs: cond_br b, true, merge` |
| `float→int` | AST 中插入 `FloatToInt` 隐式转换节点→HIR `FPToSI`→MIR `SIToFP`→LIR `fcvtzs` |
| `int→float` | AST 中插入 `IntToFloat` 转换→HIR `SIToFP`→MIR `SIToFP`→LIR `scvtf` |
| 数组初始化 | 前端 `flattenArrayInit()` 展平嵌套 `{{}, {3,4}, 5, 6}`→线性 + 补零 |
| 字符串字面量 | `"hello"`→放入 `.rodata` 段，引用处用 `adrp+add` 加载地址 |
| const 内联 | 前端记录每个 const 的 compile-time value，后续使用时直接替换为立即数 |

### 0.6 错误处理

| 评测结果 | 触发条件 | 应对 |
|----------|----------|------|
| CE (项目) | clang++ 编译 compiler 失败 | C++17 有效，无外部依赖 |
| CE (测试点) | compiler 崩溃 | try-catch 在 main 中捕获，stderr 输出，return 1 |
| RE | 找不到 .s 文件 | 始终写入输出文件 |
| RE | gcc 汇编链接失败 | 生成合法 ARMv8-A 语法 |
| TLE | 超 30 分钟 | O(n) 算法 |
| WA | 输出错误 | 语义正确性 |
| AC | — | — |

---

## 1. 总体架构

```
$ compiler -S -o testcase.s testcase.sy [-O1]

testcase.sy ──→ Lexer ──→ Parser ──→ Semantic ──→ AST
  (注释/空白过滤)  (递归下降)    (类型+作用域+注入13个运行时函数)
                                    │
  ┌─────────────────────────────────┘
  ▼
┌──────────────────────────────────────────────────────────┐
│  HIR — 保留 SysY 语义, 三地址码 + CFG                       │
│  AstToHir → ConstFold → DeadCode → FuncInline(≤50条)       │
└──────────────────────────────────────────────────────────┘
  │
  ▼
┌──────────────────────────────────────────────────────────┐
│  HIR → MIR + O0 管线 (功能测试用此管线)                      │
│  LowerHirToMir → Mem2Reg → GVN → EarlyCSE                  │
│  产出: 功能正确的 ARM 汇编                                   │
└──────────────────────────────────────────────────────────┘
  │
  ▼  [-O1]
┌──────────────────────────────────────────────────────────┐
│  MIR 优化层 (性能测试, -O1 启用)                             │
│                                                           │
│  IPO/CallGraph: SCCP → FuncInline → IPConstProp → GlobalOpt│
│                                                           │
│  标量/循环: SimplifyCFG → LoopSimplify → LoopRotate →      │
│            IndVarSimplify → LSR → LICM → GVN → SCCP →     │
│            InstCombine → DivRemExpand → LoopIdiom          │
│                                                           │
│  深度语义: TailCallElim → BitwiseIdiomRecog →              │
│            RotateIdiomRecog → RecursivePeel →              │
│            FunctionSpecialize                              │
│                                                           │
│  Poly/Affine: SimpleTilePass (cache-aware) → LoopFusion    │
│                                                           │
│  SIMD/Par: LoopVectorize → SLPVectorize → ParallelForPass  │
│            → LoopUnroll                                    │
│  产出: 优化后的 MIR                                         │
└──────────────────────────────────────────────────────────┘
  │
  ▼
┌──────────────────────────────────────────────────────────┐
│  MIR → LIR → ARM .s                                        │
│  ISel(含MADD/MVN/CBZ融合表) → Legalize → GlobalMerge →     │
│  RegAlloc(线性扫描) → Peephole(A53规则) → AsmEmitter         │
│  产出: testcase.s (AAPCS64, 可链接 libsysy.a)               │
└──────────────────────────────────────────────────────────┘
```

---

## 2. 命令行接口

```cpp
int main(int argc, char** argv) {
    std::string inputFile, outputFile;
    bool opt = false;
    for (int i = 1; i < argc; ++i) {
        std::string arg = argv[i];
        if (arg == "-S") continue;
        else if (arg == "-o") outputFile = argv[++i];
        else if (arg == "-O1") opt = true;
        else inputFile = arg;
    }
    // ... 读取 → 前端 → HIR → MIR → [O1管线] → LIR → .s ...
}
```

---

## 3. 四层 IR 概要

| 层 | 特征 | 关键类型 |
|----|------|----------|
| **AST** | 树结构，直接对应语法 | CompUnit, FuncDef, WhileStmt, BinaryExpr, LVal |
| **HIR** | 结构化控制流 + 数组语义 + SysYCall | AffineFor, ArrayLoad/Store, Call, Branch, Alloca |
| **MIR** | SSA + CFG + Phi + 向量类型 | Phi, Load, Store, GEP, Select, ParallelFor |
| **LIR** | ARM 虚拟寄存器指令 | ADD, MADD, CSEL, LDR, FDIV_V4S, PSEUDO_CALL |

---

## 4. 完整 Pass 清单

### 4.1 前端 (Phase 0)

| # | Pass | 说明 |
|---|------|------|
| F0 | Lexer | Tokenizer (识别字符串字面量/注释/八进制/十六进制) |
| F1 | Parser | 递归下降，按 SysY EBNF 文法 |
| F2 | RuntimeLibInjector | 注入 13 个运行时函数到全局作用域 |
| F3 | SymbolTableBuilder | 作用域链，var/func 分 namespace |
| F4 | ConstExprEvaluator | 编译时求值所有 ConstExp(含数组维度→stride) + const 全替换 |
| F5 | ArrayInitFlattener | 嵌套 `{}` → 线性列表 + 补零 |
| F6 | SemanticAnalyzer | 类型检查，隐式转换插入，短路求值展开 |

### 4.2 HIR 层 (Phase 1)

| # | Pass | 说明 | 受益类 |
|---|------|------|--------|
| H1 | AstToHir | AST→HIR：while→AffineFor/CFG，字符串→.rodata，SysYCall 标记 | 全 |
| H2 | ConstFoldHIR | 常量折叠 | 全 |
| H3 | DeadCodeElimHIR | 死代码消除 | 全 |
| H4 | FuncInlineEarly | 内联≤50条指令的小函数 | h-4(max), crypto(rotl) |

### 4.3 HIR→MIR Lowering (Phase 2)

| # | Pass | 说明 | 受益类 |
|---|------|------|--------|
| L1 | LowerHirToMir | AffineFor→CFG+Phi, ArrayLoad→GEP+Load, SysYCall→Call | 全 |
| L2 | **Mem2Reg** | ⭐ SSA 构造（insert phi + rename） | 20/20 |
| L3 | GVN | 全局值编号 | 全 |
| L4 | EarlyCSE | 块内 CSE | 全 |

**当前实现状态补充**：

- 现阶段代码仍主要停留在 HIR 层做 O1 优化，但 `Phase C` 已经完成了面向 scalar alloca 的 SSA/Mem2Reg 基础建设，包括 first-class `Phi`、loop-aware rename、shared-exit / multi-exit / multi-latch 形状支持。
- `Phase D` 已开始把这套 SSA 基础转化为更干净的优化输入，优先推进 broader trivial-phi simplification、dead phi/copy cleanup、以及后续更高层标量/循环优化进入前的 SSA 噪声收敛。
- 当前 `Phase D2` 已继续把这套 SSA 基础用到 CFG 清理上：在常量分支折叠和不可达块裁剪之后，进一步坍缩只剩单条 `Br` 的空过渡块，为后续更强的 loop/scalar pass 提供更紧凑的 HIR CFG。
- 当前 `Phase D3` 已开始把这套更干净的 CFG 接到真正的 loop 优化入口上：一方面收掉 loop 内只负责回跳的空 trampoline 块，另一方面把最窄的零填充循环识别为现成的 `MemZero` / `memset` 形态，为后续更广的 loop idiom、强度削弱与循环优化铺路。
- 当前 `Phase D4` 已继续把这套 loop 优化入口用到最窄的循环不变量外提上：对受支持 loop 体里每轮重复 materialize 的 `GlobalAddr` 做 preheader hoist，减少循环体内的重复基址建立，为更一般的 LICM / LSR 打基础。
- 当前 `Phase D5` 已继续把 loop cleanups 推到最窄的地址强度削弱上：对受支持线性数组遍历，把每轮重复的 `GEP(base, i)` 重建变成地址 `Phi` + `GEP(addr, 1)` 的增量更新，为后续更一般的 LSR / LICM 提供第一层可工作的地址递推形态。
- 当前 `Phase I3` 已新增 fixed local const-table staticization：对一维局部 `int` 数组、固定 trip-count 单 latch 构表循环、且循环后只读的形态，离线求值生成合成全局常量表，并绕过运行时构表循环。这一层先消掉 `pseudo_md5` 风格 `k/s` 表的 setup 成本，为下一步 fixed-trip loop cleanup 继续收掉表访问常量化缺口。
- 当前 `Phase D6` 已继续把这套 loop 入口推进到第一层真正的 LICM：对受支持 loop body 里、所有操作数都来自循环外的简单纯标量表达式做 preheader hoist，但仍刻意限制在无副作用、无内存访问、无全量一般化 dataflow 的保守子集上。
- 当前 `Phase E1` 已把 D5 中原本因正确性问题收窄回零基起始值的地址递推，重新安全扩回“显式常量非零起始值、`+1` 步长”的线性遍历家族：preheader 会先构造正确的起始地址，再进入地址 `Phi` 递推。
- 当前 `Phase E2` 已继续把这类线性地址递推从“固定 `+1`”扩到“显式正常量步长”，使当前 O1 能覆盖一小族“常量起始值 + 常量正步长”的线性数组遍历。
- 当前 `Phase E3` 已开始让 narrow LICM 与 LSR 发生真正协同：对 loop body 中纯不变的 `GEP(base, invariant)` 可先做 preheader hoist，再在同一轮 O1 中重跑线性地址递推，把 `GEP(row_base, i)` 继续收敛成地址 `Phi` 递推。
- 当前 `Phase E4` 已继续把 loop 入口往真实可消费的方向推了一层：对 `i < C`、`i <= C`、`C > i`、`C >= i` 这类前向常量上界 guard，当前 O1 会先统一识别真正参与 compare 的 induction `Phi` 和 exclusive upper bound，再把这层 guard 事实同时交给 zero-fill idiom 与线性地址递推使用。
- 当前 `Phase E5` 已把同一 induction 下的多地址独立线性递推接入同一轮 O1：当 loop body 内存在多个共享同一 induction / 同一步长的 `GEP(base_k, i)` 时，当前 O1 会为每个地址流各自建立 preheader 起始地址、header 地址 `Phi` 与 latch 增量地址更新，而不是在遇到第二个地址流后整轮放弃。
- 当前 `Phase E5` 还顺手暴露并修正了一个 codegen 正确性边界：随着更多 pointer-like `Phi -> Copy` 进入后端，普通 32 位 `Copy` 路径会截断地址高位，因此 `lir/codegen.cpp` 现在会先识别 pointer-like vreg，并对这类 copy 使用 64 位搬运。
- 当前 `Phase E6` 已继续把地址递推往 dependent family 扩了一层：当 loop body 内出现 `GEP(parent_candidate, invariant_offset)`，且 parent 已经是当前轮支持的 carried address、offset 又在 preheader 可见时，当前 O1 也会为这层 dependent stream 单独构造 preheader 起始地址、header 地址 `Phi` 与 latch 增量地址更新。
- 当前 `Phase F1` 已继续把共享前向 guard matcher 从一小族有序比较，扩到一小族 exact-trip `!=` family：当 header guard 是 `i != C` 或 `C != i`，且能保守证明“常量初值 + 正常量步长 + 常量 bound + 可整除 exact-trip”时，zero-fill 与线性地址递推会继续复用同一份规范化 guard 事实，而不是再加各自独立的 `!=` 特判。
- 当前 `Phase F2` 已继续把这层共享前向 guard matcher 扩到 branch polarity 与一小层 compare-to-zero wrapper 归一化：matcher 不再假设 `CondBr` true-edge 一定进入 body，而是会根据 matched induction `Phi` 的 backedge incoming 识别真实 body edge；同时会保守解析 `IEq(inner_cmp, 0)` / `INe(inner_cmp, 0)` 这类前端常见包装，让 branch-inverted 或 `!cmp` spelling 的前向循环继续复用同一份 guard 事实。
- 当前 `Phase F3` 已继续把这层共享前向 guard matcher 的“上界必须是字面量”约束，扩到一小层可折叠 invariant-bound family：常量复制、常量算术表达式、以及所有非自引用 incoming 都能折到同一常量的 invariant `Phi`，现在也能继续产出同一份编译期常量 `exclusiveUpperBound` 给 zero-fill 与线性地址递推 consumer。
- 当前 `Phase F4` 已继续把 narrow LICM 与 zero-fill 的协同边界补齐：对 loop body 中先构造 invariant row-base、再按 induction 写 `0` 的 family，narrow LICM 先把 row-base `GEP` hoist 到 preheader，随后第二轮 zero-fill 会接受 preheader 中已 materialize 的 invariant base、以及可折叠到 `0` / `1` 的 helper reg，从而把这类 loop 也继续收敛成 `MemZero` / `memset`，而不只让 hoisted row-base 服务第二轮 LSR。
- 当前 `Phase F5` 已完成整段 HIR loop-entry broadening 的阶段审计：fresh O1 已通过 `functional 100/100` 与 `h_functional 40/40`，并且热点对齐显示 `conv2d-1`、`fft0`、`crc1`、`crypto-1` 在现有 O1 下已有明确收益，`01_mm1` 也已从 O0 的 60s 超时推进到 O1 下在 60s 预算内完成；与此同时 `huffman-01` 与 `matmul1` 仍提示后续更应优先转向低层热点 codegen 强化，而不是继续往当前 HIR compare family 里堆入口。
- 当前 `Phase G1` 已把热点导向的低层 codegen 强化落到第一刀：对同一 basic block 内紧邻的整数 `Mul -> Add/Sub` 单 use 形态，AArch64 后端现在会直接发射 `madd/msub`，而不是先 `mul` 再 `add/sub`。
- 当前 `Phase G2` 已建立与现代编译器 `O2/O3` 对齐的五次均值基准、百分制总表、热点排序和最新 asm 归档链路，`latest` 目录现在是性能结论与热点证据的固定来源。
- 当前 `Phase G3` 已把热点证明过的少数非 2 幂常量除模从 `sdiv` 收口到 narrow magic-multiply lowering，覆盖 `%97`、`%65535`、`%998244353`、`%19260817`。
- 当前 `Phase G4` 已补上第一层窄范围模块级 tiny-helper inlining：只对单块、纯标量、无副作用 helper 做调用点克隆，从而消掉 `idx` 以及一批 rotate/bitwise tiny helper 的调用边界，让已有局部 codegen 优化能继续穿透 caller 热路径。
- 当前 `Phase G5` 已从只读参考项目 `arm_136` 提炼出 32 次 `%2` / `/2` 循环模拟位运算的高收益 idiom，并按当前 HIR 管线结构化改写为 `And/Or/Xor`，再由 AArch64 后端发射 `and/orr/eor`；该实现不按函数名替换，也不修改 `arm_136`。
- 当前 `Phase H1` 已把日常性能迭代改成缓存 O2/O3 五次基准、只跑 ours 单次 quick 的模式；`benchmarks/latest` 是固定基准，`benchmarks/quick` 是开发反馈。
- 当前 `Phase H2` 已把 G5 bit-loop idiom 改为非负 fast path + 原循环 fallback，保留负数 `%2`/`/2` 语义。
- 当前 `Phase H3` 已完成 scope-aware scalar global const propagation，使未被局部 shadow 的标量全局 `const int/float` 直接进入 HIR 立即数；同时修正 self-referential invariant Phi 简化，避免 zero-fill 后残留 `phi(init, self)` 引用未定义虚拟寄存器。
- 当前 `Phase H3` 还新增内部 HIR op `SMul64RemConst`，并在第一轮 mem2reg/CFG 清理后结构识别递归二分模乘 helper：匹配 `b==0`、`b==1`、`self(a,b/2)`、double-and-rem、odd add-and-rem、even return 的完整语义形态后，插入 `b>=0` fast path；负数 multiplier 保留原递归 fallback。AArch64 目前降为 `smull + 64-bit sdiv + msub`，后续可评估 64-bit 常量 rem magic lowering。
- 当前 `Phase H4` 已新增内部 HIR op `ShiftRemAdd`，把 `x * 2^k + x % 2^k` 这类表达式级 shift/remainder 组合收成保 signed remainder 语义的单 op；还结构识别一类全局 state-step loop，在 `0 <= state < mod` guard 下插入闭式 fast path `state = (state + step * (state % count)) % mod`，不满足 guard 时落回原循环。
- 当前 `Phase H5` 已完成阶段审计：full O1 unittest 通过，repeat-3 证据确认 `crypto-1` 是稳定主热点，`crc1` 单次慢跑属于 quick-run 波动。
- 当前 `Phase I1` 已把 tiny-helper inlining 从纯标量 helper 保守扩展到单块 scalar global-state helper：允许 `GlobalAddr`、非数组标量 `Load/Store` 和纯标量计算，仍拒绝分支、调用、数组和非法副作用。
- 当前 `Phase I2` 已新增 block-local scalar convergence：在同一 basic block 内对无副作用整数标量表达式做保守 value numbering，并化简 `+0`、`*1`、`x-x`、`x&0`、`x|0`、`x^0` 等中性形态；该 pass 不跨 block、不移动 memory/call，且常量判断只用块内已知常量以避免长函数编译时间膨胀。
- 当前真实边界应表述为：SSA 噪声清理、基础 CFG 收缩、零填充 loop idiom、简单纯标量 LICM、面向线性数组遍历的常量起始值/常量正步长地址递推、一小族前向常量上界 compare 归一化、一小族 exact-trip 前向 `!=` compare 归一化、这些 compare family 的 branch-inverted `CondBr` 朝向归一化、一小层 `!cmp` compare-to-zero 包装归一化、一小层可折叠 invariant-bound 归一化、同一 induction 下多个独立地址流的并行递推、一小类 dependent layered address recurrence、LICM-hoisted invariant row-base 再被 zero-fill / `memset` 复用、热点导向 codegen 强化、缓存基准评分链路、scope-aware global const propagation、递归二分模乘 fast path、shift-rem-add 合并、state-step loop 闭式 fast path、global-state helper inlining、block-local scalar convergence 都已经落地；`Phase I2` 已完成，下一步主线进入 `Phase I3`，重点看 `crypto-1` 固定局部常量表和局部数组访问。

### 4.4 MIR O1 管线—过程间 (Phase 3)

| # | Pass | 说明 | 受益类 |
|---|------|------|--------|
| P1 | IPConstantProp | 跨函数常量传播 | crypto(_or→0), fft, h-4 |
| P2 | **SCCP** | ⭐ 稀疏条件常量传播（含分支推导） | crc, crypto, fft, h-1, h-4, conv2d |
| P3 | FuncInlineDeep | 深度内联 ≤200 条 | conv2d, 03_sort, crypto, fft |
| P4 | GlobalOpt | const全局内联为立即数 | 01_mm(N=1024), conv2d, fft |

### 4.5 MIR O1 管线—标量优化 (Phase 4)

| # | Pass | 说明 | 受益类 |
|---|------|------|--------|
| S1 | SimplifyCFG | 空块合并，不可达消除 | 全 |
| S2 | LoopSimplify | preheader+latch+exit | 全含循环 |
| S3 | LoopRotate | while→do-while | 01_mm,conv2d,h-10,matmul |
| S4 | **IndVarSimplify** | ⭐ 归纳变量简化 | 01_mm,03_sort,conv2d,h-10 |
| S5 | **LoopStrengthReduce** | ⭐ A[i*N+j]→指针增量 | 01_mm,03_sort,conv2d,h-5,h-8,h-10,matmul,sl |
| S6 | **LICM** | 循环不变量外提 | 01_mm,conv2d,crypto,h-4,h-10 |
| S7 | CorrelatedValueProp | 条件分支推导 | conv2d,h-5 |
| S8 | **InstCombine** | 指令合并(madd/csel/tbz) | 03_sort,crypto,h-10,fft,matmul |
| S9 | **DivRemExpand** | ⭐⭐ 除模→magic multiply | 03_sort,h-4,h-9,matmul,fft |
| S10 | LoopIdiom | memset 识别 | 01_mm,many_mat_cal |

### 4.6 MIR O1 管线—语义深度优化 (Phase 5)

| # | Pass | 说明 | 受益类 |
|---|------|------|--------|
| D1 | **TailCallElim** | ⭐ 尾递归→迭代 | h-1 |
| D2 | **BitwiseIdiomRecog** | ⭐⭐ 循环位运算→and/xor/orr | crc, huffman |
| D3 | **RotateIdiomRecog** | ⭐ 循环移位→ror/lsl | crypto, crc, huffman |
| D4 | RecursivePeel | 递归部分求值 | fft, 03_sort |
| D5 | FunctionSpecialize | 常量参数版本化 | fft |

### 4.7 MIR O1 管线—Poly/向量化/并行 (Phase 6)

| # | Pass | 说明 | 受益类 |
|---|------|------|--------|
| V1 | **SimpleTilePass** | ⭐ 规则匹配三重仿射循环→tile(32×32)+point | 01_mm,matmul,conv2d,h-10,many_mat_cal |
| V2 | LoopFusion | 相邻同行列循环 | many_mat_cal |
| V3 | **LoopVectorize** | ⭐⭐ NEON SIMD(4×i32/float) | 01_mm,h-10,matmul,opt_scheduling |
| V4 | SLPVectorize | 基本块向量化 | 01_mm,03_sort |
| V5 | **ParallelForPass** | ⭐ 无依赖外层→ParallelFor→2线程(cpu2+3) | 01_mm,conv2d,matmul,many_mat_cal,opt_scheduling,huffman |
| V6 | LoopUnroll | 4-8×展开(配合SIMD) | 01_mm,conv2d,h-10,matmul,sl |

### 4.8 后端 (Phase 7)

| # | Pass | 说明 |
|---|------|------|
| B1 | **InstructionSelection** | ⭐ MIR→LIR 模式匹配，含 MADD/MSUB/MVN/CBZ 融合表 |
| B2 | LegalizeDAG | 分解不支持操作 |
| B3 | GlobalMerge | 锚点合并(.LANCHOR0) |
| B4 | RegisterAllocation | 线性扫描(x0-x28,s0-s31,v0-v31) |
| B5 | PrologueEpilogue | AAPCS64 栈帧 16B对齐 |
| B6 | **PeepholeOptimizer** | ⭐ A53 规则表(cmp#0→cbz,mul+add→madd,ldr×2→ldp,mov r,r) |
| B7 | AssemblyEmitter | ARM .s 文本 |

---

## 5. 分析基础设施

| 分析 | 依赖方 |
|------|--------|
| DominatorTree | Mem2Reg, GVN, SimplifyCFG |
| LoopInfo | S2-S6, S10, V1-V3, V5-V6, D4 |
| ScalarEvolution | IndVarSimplify, LoopIdiom, LoopStrengthReduce |
| DependenceAnalysis | LoopVectorize, ParallelForPass, SimpleTilePass |
| AliasAnalysis (激进版) | GVN, LICM, LoopVectorize |
| CallGraph | P1-P4 (IPO), D4-D5 |
| LiveIntervals | RegisterAllocation |
| A53Subtarget | V1(tile=32), V6(unroll=4), B6(peephole), V3(vector width=4), V5(workers=2) |

**AliasAnalysis 激进策略（SysY 专属）**：
- 任何两个不同的全局数组永不在同一地址
- 局部 alloca 与全局数组永不 alias
- 数组参数之间假设不重叠（保守假设）

---

## 6. 指令选择融合表（ISel 核心）

| MIR 模式 | ARM 指令 | 用途 |
|----------|----------|------|
| `add (mul a,b), c` | `MADDWrrrr Rd,Rn,Rm,Ra` | 乘加 |
| `sub c, (mul a,b)` | `MSUBWrrrr Rd,Rn,Rm,Ra` | 乘减 |
| `sub -1, x` | `MVN Rd, Rn` | 按位取反 |
| `add x, (shl y, K)` | `ADDWrsi` | 移位加 |
| `sub 0, x` | `NEG Rd, Rn` | 取负 |
| `icmp == 0 + cond_br` | `CBZ` | 零测试分支 |
| `icmp != 0 + cond_br` | `CBNZ` | 非零分支 |
| `and #1 + icmp` | `TBNZ/TBZ` | 位测试 |
| `fadd (fmul a,b), c` | `FMADDSrrrr` | 浮点乘加 |
| 连续 ldr [x],#4 ×2 | `LDP` | 双字加载 |
| 连续 str ×2 | `STP` | 双字存储 |
| `(ashr n,4) + (and n,15)` | `ASR+AND` 融合 | 除模 16 |

---

## 7. Peephole 规则表（LIR 层）

| 输入 | 输出 | 规则 |
|------|------|------|
| `mov w0, w0` | — | 删除冗余移动 |
| `add r, x, #0` | `mov r, x` | 加零→移动 |
| `cmp w, #0; b.eq L` | `cbz w, L` | 合并比较+分支 |
| `cmp w, #0; b.ne L` | `cbnz w, L` | 合并比较+分支 |
| `mul t, a, b; add r, t, c` | `madd r, a, b, c` | 乘加融合 |
| `sdiv q, a, b; msub r, q, b, a` | — | 取模展开(保持原样) |
| `ldr [x], #4; ldr [x+4], #4` | `ldp` | 合并连续加载 |
| `stp x29,x30,[sp,-N]!` 后紧跟 `mov x29,sp` | — | 保持(标准序言) |
| `add sp,sp,#N; ldp x29,x30,[sp]` | `ldp x29,x30,[sp],#N` | 合并栈回收 |

---

## 8. A53 Cortex-A53 子目标参数

```cpp
struct A53Subtarget {
    unsigned l1dCacheSize  = 32 * 1024;   // L1D: 32KB, 4-way
    unsigned l1iCacheSize  = 32 * 1024;   // L1I: 32KB, 2-way
    unsigned l2CacheSize   = 1024 * 1024; // L2: 1MB shared
    unsigned cacheLineSize = 64;
    bool     hasNEON       = true;        // 128-bit SIMD
    bool     hasFP32       = true;
    bool     hasFP64       = true;        // VFP, not NEON for f64
    unsigned vectorWidthI32 = 4;          // NEON: 4×i32
    unsigned vectorWidthF32 = 4;          // NEON: 4×f32
    unsigned numIsolatedCores = 2;        // isolcpus=2,3 → cpu2+cpu3
    unsigned firstIsoCPU  = 2;
    unsigned secondIsoCPU = 3;
    unsigned tileSize     = 32;           // 3×32×32×4 = 12KB < 32KB L1D
    unsigned unrollFactor = 4;            // match SIMD width
};
```

**对 Pass 的影响**：
- `SimpleTilePass`: tile=32（3 个 32×32 块 = 12KB < 32KB L1D）
- `LoopUnroll`: max factor=4（保护 32KB L1I）
- `ParallelForPass`: workers=2, 绑定 CPU 2/3
- `LoopVectorize`: vector width=4 (128-bit NEON)
- `PeepholeOptimizer`: A53 专有调度偏好（ldr 提前，避免 load-use stall）

---

## 9. 关键 Pass 详解

### 9.1 Mem2Reg

**算法**：插入 Phi + 重命名
1. 收集所有 alloca 指令
2. 筛选可提升的 alloca（无取地址，仅 load/store 使用）
3. 在支配边界插入 Phi 节点
4. DFS 遍历支配树，重命名变量（rename stack）

### 9.2 LoopStrengthReduce

**目标**：`A[i*N+j]` 的乘法→加法

**算法**：
```
// 输入: i 从 0 到 M, j 从 0 到 N
// offset = i*N*4 + j*4
// 
// 变换后:
// ptr_base = &A[0][0]
// for i: ptr_row = ptr_base; ptr_base += N*4
//   for j: *ptr_row = ...; ptr_row += 4
//
// 关键: 识别 GEP 中的 AddRec SCEV
```

### 9.3 SimpleTilePass

**目标**：仅对三重仿射循环做分块。

**匹配条件**：
1. 三个嵌套 affine.for (i,j,k)，trip count 可分析
2. 最内层为纯计算（madd + load + store）
3. 无跨迭代内存依赖（DependenceAnalysis 确认）

**变换**：
```
// 输入: for i for j for k: C[i][j] += A[i][k] * B[k][j]
// 输出:
// for ic=0..N step 32:
//   for jc=0..N step 32:
//     for kc=0..N step 32:
//       for i=ic..min(ic+32,N):
//         for j=jc..min(jc+32,N):
//           for k=kc..min(kc+32,N):
//             C[i][j] += A[i][k] * B[k][j]
```

### 9.4 ParallelForPass

**条件**：DependenceAnalysis 确认 parallel loop 无跨迭代依赖。

**生成**：
```asm
// 生成的 ARM 汇编调用内嵌并行运行时:
// sy_parallel_for(min, max, body_fn, ctx);
// body_fn 是循环体的独立副本
// 内嵌代码使用 pthread + CPU affinity (cpu2+cpu3)
// 仅 2 线程，通过环境变量 SY_DISABLE_PARALLEL=1 可关闭
```

### 9.5 BitwiseIdiomRecog

**模式**：
```
// 输入模式:
while (len--) { bit_a=a%2; bit_b=b%2; a/=2; b/=2;
  if (bit_a==1 && bit_b==1) result += power; power*=2; }
// 
// 识别条件: trip-count=32, 逐位提取+power累加
// 替换: result = a & b
```

### 9.6 DivRemExpand

**算法**：查预计算的 MagicDivTable
```cpp
struct MagicEntry { uint32_t magic; unsigned shift; bool add; };
// s32_div_by_C: n * magic >> (32+shift) + (n<0 && add ? 1 : 0)
// s32_rem_by_C: n - (n/magic*C)
```

### 9.7 SCCP

**格值**：⊥(未知) → c(常量) → ⊤(超定义)
**特殊处理**：
- `cond_br C, T, F`：若 C 是常量 true，标记 T executable，F unreachable
- 不可达块中的指令不执行（不标记为 overdefined）
- 除零的 sdiv 不折叠

---

## 10. 20 类到 Pass 的映射矩阵

```
类\Pass           m2r indv lsr licm inst drem lidm tile lvec par bitw tail SCCP peel
01_mm             ●●● ●●● ●●● ●●  ●●●  -    ●●● ●●●  ●●● ●●  -    -    -    -
03_sort           ●●● ●●  ●●  ●●  ●●●  ●●● -    -    ●   -    -    -    -    ●
conv2d            ●●● ●●● ●●● ●●● ●●   ●●● -    ●●   -    ●●   -    -    ●    -
crc               ●●● -    -   -   ●●   ●   -    -    -    -    ●●●  -    ●    -
crypto            ●●  ●    -   ●   ●●●  -    -    -    -    -    -    -    ●    -
fft               ●●● ●    -   ●●  ●●   ●●● -    -    -    -    -    -    ●    ●●●
h-1               ●●  ●    -   -   ●●   ●   -    -    -    -    -    ●●●  ●    -
h-10              ●●● ●●● ●●● ●●● ●●   -    -    ●    ●●●  -    -    -    -    -
h-4               ●●  -    -   ●●  ●●●  ●●● -    -    -    -    -    -    ●    -
h-5               ●●● ●●● ●●  ●●  ●●   -    -    -    ●    -    -    -    -    -
h-8               ●●● ●●  ●   ●●  ●    ●   -    -    -    -    -    -    -    -
h-9               ●●  ●●  -   ●   ●●   ●●● -    -    -    -    -    -    -    -
huffman           ●●  -    -   -   ●●   -    -    -    -    ●    ●●●  -    -    -
knapsack          ●●  ●    -   -   ●    -    -    -    -    -    -    -    -    -
many_mat_cal      ●●● ●●  ●●  ●●  ●●   -    ●●● ●    -    ●●   -    -    -    -
matmul            ●●● ●●● ●●● ●●  ●●   ●   ●●● ●●●  ●●●  ●●   -    -    -    -
opt_scheduling    ●●  -    -   -   ●    -    -    -    ●    ●    -    -    -    -
shuffle           ●●  -    -   -   ●    -    -    -    -    -    -    -    -    -
sl                ●●  ●●  ●●  ●●  -    -    -    -    -    -    -    -    -    -
transpose         ●●  ●    -   -   ●    -    -    -    -    -    -    -    -    -
```

---

## 11. 输出汇编规范

生成的 `.s` 文件：

```asm
    .arch armv8-a
    .section .rodata
.LC0: .string "format"      # putf 格式串
    .text
    .global main
    .global getint, putint, putch, putfloat, getfloat  # 外部
    .global getarray, getfarray, putarray, putfarray, putf
    .global starttime, stoptime
    .bss
    .global A
A:  .zero 4194304           # 全局数组
```

| 规范 | 要求 |
|------|------|
| 调用约定 | AAPCS64: x0-x7, v0-v7, 返回 w0/x0 |
| 栈对齐 | 16 字节 |
| callee-saved | x19-x28, d8-d15（仅保存实际使用的） |
| main 返回 | `mov w0, #0; ret` |
| 浮点立即数 | `fmov s0, #1.0` |
| LDP/STP | 连续帧保存用 |

---

## 12. 项目结构

```
compiler/
├── CMakeLists.txt
├── src/
│   ├── main.cpp
│   ├── frontend/     (lexer, parser, ast, sema, symbol_table, const_eval, array_init)
│   ├── hir/          (hir_value, hir_builder, const_fold, dead_code, func_inline)
│   ├── mir/          (mir_value, dom_tree, loop_info, scev, dep_analysis,
│   │                  alias_analysis, call_graph, pass_mgr)
│   ├── passes/
│   │   ├── hir_to_mir.cpp, mem2reg.cpp, gvn.cpp, simplify_cfg.cpp
│   │   ├── loop_simplify.cpp, loop_rotate.cpp, indvar_simplify.cpp
│   │   ├── loop_strength_reduce.cpp, licm.cpp, sccp.cpp
│   │   ├── inst_combine.cpp, divrem_expand.cpp, loop_idiom.cpp
│   │   ├── tail_call_elim.cpp, bitwise_idiom.cpp, rotate_idiom.cpp
│   │   ├── recursive_peel.cpp, func_specialize.cpp
│   │   ├── simple_tile.cpp, loop_fusion.cpp, loop_vectorize.cpp
│   │   ├── slp_vectorize.cpp, parallel_for.cpp, loop_unroll.cpp
│   │   └── func_inline.cpp
│   ├── lir/           (arm_instr, isel, legalize, global_merge, reg_alloc,
│   │                   pro_epi, peephole, asm_emitter)
│   └── support/       (magic_div_table, a53_subtarget, errors)
```

**Pass 总数**：F0-F6(7) + H1-H4(4) + L1-L4(4) + P1-P4(4) + S1-S10(10) + D1-D5(5) + V1-V6(6) + B1-B7(7) = **47 个变换单元**

---

## 13. 增量开发路线

```
Phase A (基本正确性):
  F0-F6, H1-H4, L1-L4, B1-B7
  目标: 功能测试 AC

Phase B (标量 -O1):
  P1-P4, S1-S10
  目标: 性能测试通过，接近 gcc -O1

Phase C (语义优化):
  D1-D5
  目标: crc→bitwise idiom, h-1→tail call

Phase D (向量化+并行+分块):
  V1-V6
  目标: NEON SIMD, tile, parallel

Phase E (调优):
  pass 顺序、阈值、展开系数微调
  目标: 最终排名
```

## 14. 基准证据链

当前项目已经建立一套与 Phase G 对齐的性能证据链，目标不是只看单次运行，而是稳定回答“我们的优化离现代编译器 `-O2/-O3` 还有多远”。

### 14.1 基准脚本

- `compiler/tests/bench_cases.py`
  - 支持 `ours / o2 / o3`
  - 支持 `--repeat 5`
  - 支持 `--baseline-dir` 读取缓存 O2/O3 基准
  - 支持 `--emit-asm-artifacts`
  - 支持把结果写入固定输出目录

### 14.2 完整基准刷新命令

完整基准刷新用于重新校准 `O2/O3` 五次均值，不应该在每次开发后重复执行。

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/bench_cases.py \
  --repeat 5 \
  --modes ours o2 o3 \
  --compiler-arg -O1 \
  --emit-asm-artifacts \
  --output-dir ../benchmarks/latest \
  ../测试样例/performance/conv2d-1.sy \
  ../测试样例/performance/fft0.sy \
  ../测试样例/performance/crypto-1.sy \
  ../测试样例/performance/crc1.sy'
```

### 14.3 快速迭代命令

日常优化只快速跑我们的编译器，然后从 `benchmarks/latest` 合并固定的 `O2/O3` 基准值。

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/bench_cases.py \
  --repeat 1 \
  --modes ours \
  --compiler-arg -O1 \
  --baseline-dir ../benchmarks/latest \
  --output-dir ../benchmarks/quick \
  ../测试样例/performance/conv2d-1.sy \
  ../测试样例/performance/fft0.sy \
  ../测试样例/performance/crypto-1.sy \
  ../测试样例/performance/crc1.sy'
```

### 14.4 产物位置

- `benchmarks/latest/raw_runs.csv`
- `benchmarks/latest/case_summary.csv`
- `benchmarks/latest/scoreboard.csv`
- `benchmarks/latest/scoreboard.md`
- `benchmarks/latest/summary.json`
- `benchmarks/latest/asm/ours/*.s`
- `benchmarks/latest/asm/o2/*.s`
- `benchmarks/latest/asm/o3/*.s`
- `benchmarks/quick/*` 用于日常快速迭代结果，不替代固定基准

### 14.5 评分规则

- `score_vs_o2 = 100 * o2_mean_ms / ours_mean_ms`
- `score_vs_o3 = 100 * o3_mean_ms / ours_mean_ms`
- 分数允许超过 `100`
- 同时保留绝对 gap（毫秒）与热点排序，避免只看相对分数

### 14.6 使用方式

- 每完成一个较大的优化子阶段，优先用 `benchmarks/quick` 快速比较当前 `ours` 与固定基准
- 只有需要重新校准时才 fresh 刷新 `benchmarks/latest`
- `Phase` 文档记录时同时写：
  - quick 命令或 refresh 命令
  - 关键均值
  - 分数变化
  - 最新热点排序
- 如果要分析“我们缺了哪些优化”，直接对照：
  - `benchmarks/latest/asm/ours/*.s`
  - `benchmarks/latest/asm/o2/*.s`
  - `benchmarks/latest/asm/o3/*.s`
