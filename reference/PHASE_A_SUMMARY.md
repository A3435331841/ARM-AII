# Phase A 阶段总结

**更新时间**: 2026-05-13  
**阶段目标**: 建立可参加功能测试的 SysY2022 → ARMv8-A 64 位汇编编译器，保证公开 functional 与 h_functional 用例正确。
**阶段状态**: 已完成，进入 Phase B 前的功能门槛已验证。

---

## 1. 编译流水线

```
SysY源文件 → Lexer → Parser → Semantic → HIR Builder → CodeGen → ARMv8-A .s
```

当前实现仍是 Phase A 的直接 HIR→ARM 文本生成路线；`-O1` 参数已解析，但在本阶段不改变生成结果。

| 阶段 | 文件 | 行数 | 功能 |
|------|------|------|------|
| Lexer | `src/frontend/lexer.h/.cpp` | ~190 | Token化, 识别hex-float, 注释, 字符串 |
| Parser | `src/frontend/parser.h/.cpp` | ~380 | 递归下降, 优先级攀爬, 多变量声明 |
| AST | `src/frontend/ast.h` | ~120 | 表达式/语句/声明节点定义 |
| Semantic | `src/frontend/sema.h/.cpp` | ~390 | 作用域、类型检查、声明/赋值/return/调用隐式转换、13运行时函数注入 |
| HIR IR | `src/hir/hir.h` | ~65 | 虚拟寄存器指令集定义 |
| HIR Builder | `src/hir/hir_builder.h/.cpp` | ~420 | AST→HIR、短路求值、声明初始化、数组展平、全局初始化、常量求值 |
| CodeGen | `src/lir/codegen.h/.cpp` | ~340 | HIR→ARMv8-A文本直出，AAPCS64 标量/浮点/栈参数处理 |
| Entry | `src/main.cpp` | ~55 | 命令行解析 `-S -o -O1` |
| Common | `src/common.h` | ~100 | 类型系统, Token定义, 运行时函数ID |
| Tests | `tests/run_cases.py` | ~100 | 交叉编译、qemu-aarch64 运行、stdout+返回值对比 |

**总计**: 约 1700 行 C++17 + Python 测试脚本。

---

## 2. 已实现的 SysY2022 语义

- `int` 与 `float` 均为 32 位，表达式、赋值、声明初始化、函数调用、return 会插入必要的隐式转换。
- 多维数组按行优先展开，数组形参传递起始地址，形参第一维可省略。
- 块作用域按源码顺序生效，局部声明会遮蔽外层同名符号。
- 全局变量和全局数组支持常量表达式初始化；未显式初始化的全局对象由 `.comm` 零初始化。
- 局部数组初始化支持嵌套花括号、隐式零填充和表达式元素。
- `break`、`continue`、短路 `&&` / `||`、函数递归、超过 8 个参数的栈传参均已覆盖。
- 运行时库函数不需要用户声明，语义分析阶段注入 `getint/getfloat/getarray/getfarray/put* /starttime/stoptime`。

---

## 3. 代码生成策略 (O0)

- 每个 HIR 虚拟寄存器映射到一个 8 字节栈槽，所有中间值经栈落地。
- `Alloca` 对象位于当前函数栈帧内，局部大数组使用 `x29 - offset` 形式寻址。
- 标量运算采用 `w8/w9`，浮点运算采用 `s8/s9`，结果写回虚拟寄存器栈槽。
- AAPCS64 调用约定按参数类别分别计数：整数/指针使用 `x0-x7/w0-w7`，浮点使用 `s0-s7`，溢出参数写入调用者栈区。
- 本地数组隐式零填充使用 `memset` 批量清零，再对显式初始化元素逐个 store，避免极大数组初始化生成爆炸汇编。
- 汇编目标为 ARMv8-A AArch64，可由 `aarch64-linux-gnu-gcc -static` 链接，并通过 `qemu-aarch64` 运行。

---

## 4. 已验证通过的测试

| 类别 | 数量 | 状态 |
|------|------|------|
| functional/ | 100 | 全部通过 |
| h_functional/ | 40 | 全部通过 |
| 关键浮点回归 | 95_float, 35_math, 37_dct, 39_fp_params | 已通过 |
| 大数组回归 | 30_many_dimensions | 已通过，汇编规模从约 295M 降到约 184K |
| performance/ | 60 | 尚未建立稳定 `-O1` 基线，Phase B 处理 |

最近一次门槛命令:

```bash
rtk cmake --build build
rtk python3 tests/run_cases.py ../测试样例/functional/functional/*.sy --max-failures 25
rtk python3 tests/run_cases.py ../测试样例/functional/h_functional/*.sy --max-failures 25
```

---

## 5. 已知局限 (Phase B需解决)

| 问题 | 影响 |
|------|------|
| 全栈变量, 无寄存器分配 | 性能远差于gcc -O1 |
| 无Mem2Reg/SSA构建 | 后续优化pass无法工作 |
| 无数值除模magic multiply | sdiv性能差 |
| 无循环优化 | 循环内重复计算 |
| 无函数内联 | call开销 |
| `-O1` 无独立管线 | 无法区分功能路径和性能路径 |
| 无性能基线脚本 | 无法量化每个优化 pass 的收益或回归 |
| 无NEON向量化 | 标量浮点 |
| 无尾递归消除 | 递归开销 |

## 6. Phase B 入口策略

Phase B 不直接一次性实现 P1-P4 与 S1-S10。第一步是 Phase B-0:

1. 建立 `-O1` 独立入口，默认路径继续保持 Phase A O0 行为。
2. 建立能传递 `-O1` 的回归测试脚本，保证优化路径不破坏功能正确性。
3. 建立性能样例基线脚本，先记录当前 O0/O1 空管线的编译、链接、运行状态。
4. 在此基础上逐步实现 Phase B 标量优化，优先级为：减少全栈读写、常量折叠/代数化简、常量除模展开、基础块内 peephole、再推进 SSA/Mem2Reg 与循环优化。

Phase B 的具体执行计划见 `docs/superpowers/plans/2026-05-13-phase-b0-o1-infrastructure.md`。
