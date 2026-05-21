# SysY ARM 编译器项目通用指导书

本文件是给 AI 编程助手使用的长期项目指导书。它描述项目是什么、目录如何理解、应该怎样找信息、怎样开发、怎样验证、怎样记录文档。它不记录当前做到哪个阶段；任何具体进度都必须由 AI 自己阅读阶段文档和工作区状态后确认。

---

## 1. 项目定位

这是一个 SysY2022 到 ARMv8-A 64 位汇编的编译器项目，目标用于编译系统实现赛 ARM 赛道。编译器需要支持如下命令形态：

```bash
compiler -S -o testcase.s testcase.sy [-O1]
```

默认编译路径要保证功能正确，`-O1` 路径用于性能优化。输出汇编必须能被 ARM 交叉工具链汇编、链接运行时库并得到正确结果。

AI 的主要职责：

- 维护和改进编译器功能正确性。
- 持续推进 `-O1` 优化质量。
- 保证所有优化符合题目规则和 SysY 语义。
- 用测试、性能数据和文档证据闭环每次修改。
- 按项目既有阶段制推进，而不是零散改代码。

---

## 2. 根目录地图

根目录下的主要文件和目录含义如下。

| 路径 | 用途 |
| --- | --- |
| `compiler/` | 当前编译器主工程，包含源码、CMake 构建、测试脚本，是主要开发位置。 |
| `compiler/src/` | 编译器源码，按前端、IR、优化、后端等模块组织。 |
| `compiler/tests/` | 测试与基准脚本，包括单元测试、功能测试运行器、性能测试运行器。 |
| `reference/` | 项目文档中心，包含架构、阶段进度、样例分析、测试资料。 |
| `reference/PHASE_*.md` | 阶段计划和阶段总结；AI 必须从这里确认当前真实进度。 |
| `reference/architecture/` | 总体架构、题目要求映射、语义边界、管线设计。 |
| `reference/analysis/` | 性能样例分析和优化机会分析，用来提炼通用优化方向。 |
| `reference/functional/` | 功能测试相关参考资料。 |
| `reference/h_functional/` | 隐藏/增强功能测试相关参考资料。 |
| `reference/performance/` | 性能样例相关参考资料。 |
| `benchmarks/` | 性能测试结果、固定基准、quick 结果、scoreboard 和汇编产物。 |
| `benchmarks/latest/` | 固定基准目录，通常保存 O2/O3 五次均值，日常开发不要随意刷新。 |
| `docs/superpowers/plans/` | 小阶段实施计划与执行记录，用于记录计划、验证、结论和风险。 |
| `agent/` | 项目级 AI 指导书目录，存放长期稳定的协作规则。 |
| `.agents/`、`.codex/` | 工具或代理配置目录，除非任务明确要求，一般不需要改。 |
| `SysY2022语言定义.txt` | SysY 语言规范，遇到语义争议时必须参考。 |
| `SysY2022运行时库.txt` | SysY 运行时库说明，涉及运行时函数时必须参考。 |
| `题目.txt` | 比赛题目约束，涉及合规性和提交要求时必须参考。 |
| `测试硬件信息.txt` | 测试硬件环境说明，分析性能数据时可参考。 |
| `测试样例/` | 功能和性能样例输入。 |
| `arm_136/` | 用户旧 ARM 项目，只能作为只读参考，禁止修改。 |

---

## 3. 编译器源码结构

`compiler/src/` 是核心源码目录，常见模块含义如下。

| 路径 | 用途 |
| --- | --- |
| `compiler/src/main.cpp` | 编译器命令行入口，解析 `-S`、`-o`、`-O1` 等参数并启动管线。 |
| `compiler/src/frontend/` | 词法、语法、语义相关实现，负责把 SysY 源码转成 AST/HIR 输入。 |
| `compiler/src/hir/` | 高层 IR 定义与构建，保留更多 SysY 语义，是当前很多优化的主要载体。 |
| `compiler/src/mir/` | 中层 IR 相关结构，偏 SSA/CFG 形态。 |
| `compiler/src/opt/` | 优化 pass 和 pass manager，很多 `-O1` 优化集中在这里。 |
| `compiler/src/passes/` | 独立 pass 或历史 pass 组织位置，改动前先确认调用关系。 |
| `compiler/src/lir/` | 低层 IR、AArch64 指令选择、寄存器分配、汇编输出相关实现。 |
| `compiler/src/support/` | 工具函数、公共支持代码。 |

开发时不要假设某个目录名等于全部事实。先用 `rg` 搜调用点、类型定义和测试，再做判断。

---

## 4. 测试与基准脚本

`compiler/tests/` 中常用文件：

| 路径 | 用途 |
| --- | --- |
| `compiler/tests/test_o1_optimizations.py` | `-O1` 优化的主要单元/汇编/运行时回归测试。新增优化通常要改这里。 |
| `compiler/tests/test_o1_harness.py` | O1 测试辅助工具，封装编译、汇编、运行等流程。 |
| `compiler/tests/run_cases.py` | 批量运行功能样例。 |
| `compiler/tests/bench_cases.py` | 性能样例计时、基准合并、scoreboard 生成。 |
| `compiler/tests/sysy_runtime_stub.c` | 测试用运行时 stub。 |

常用验证命令：

```bash
rtk proxy bash -lc 'cd compiler && cmake --build build'
```

```bash
rtk proxy bash -lc 'cd compiler && python3 -m unittest tests.test_o1_optimizations.O1OptimizationAsmTest'
```

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/functional/*.sy --compiler-arg -O1'
```

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/h_functional/*.sy --compiler-arg -O1'
```

性能 quick 示例：

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/bench_cases.py --repeat 1 --modes ours --compiler-arg -O1 --baseline-dir ../benchmarks/latest --output-dir ../benchmarks/quick ../测试样例/performance/crypto-1.sy ../测试样例/performance/crc1.sy'
```

完整基准刷新不要随意执行。只有在用户要求、机器环境变化、样例集合变化或明确需要重新校准时，才考虑刷新 `benchmarks/latest`。

---

## 5. 文档体系

项目依赖文档管理长期进度。AI 必须把文档当作工程状态的一部分，而不是可选附属品。

主要文档类型：

- `reference/architecture/ARCHITECTURE.md`：项目总架构、题目约束、管线设计、IR 层次和语义边界。
- `reference/PHASE_*.md`：阶段文档，记录大阶段目标、子阶段、真实进度、验证证据、性能结果、下一步计划。
- `docs/superpowers/plans/*.md`：小阶段计划和执行记录，记录具体要做什么、做了什么、怎么验证、结果如何。
- `reference/analysis/*/analysis.md`：样例分析，帮助把样例热点转化成通用优化。
- `benchmarks/*/scoreboard.md`：性能分数与对比结果。

AI 接手任务时必须先确认：

- 最新阶段文档是哪一个。
- 阶段文档中的“当前真实进度”是什么。
- 最近一个小阶段计划文档写了什么。
- 工作区是否已有未提交或未说明的改动。
- 基准目录和 quick 目录分别代表什么。

不要凭对话记忆或文件名猜进度。

---

## 6. 阶段推进规则

用户偏好的推进方式是阶段制：

- 一个大 Phase 包含若干编号小阶段。
- 小阶段编号类似 `A1`、`B3`、`I4`。
- 一个大 Phase 最多约 5-6 个小阶段。
- 小阶段不要切得太碎，每个小阶段都应该有明确质量和推进力度。
- 每个大 Phase 结束时要做审计，并写出下一大 Phase 的种子计划。

每个小阶段建议结构：

1. 读阶段文档和上一个计划文档，确认真实起点。
2. 写清楚本阶段目标、边界和验证方式。
3. 从样例或 IR 中定位通用问题。
4. 设计保守可证明的优化。
5. 添加 targeted 测试。
6. 实现最小必要改动。
7. 跑构建、测试和必要性能 quick。
8. 更新阶段文档和计划文档。
9. 如果阶段结束，做审计并写下一阶段计划。

阶段总结不能变成“是否继续”的停顿。用户要求自动推进；只要没有真实阻塞，就继续下一个合理任务。

---

## 7. 性能优化原则

本项目优化目标是让 `-O1` 在性能样例上接近或超过现代编译器 `O2/O3` 表现，但必须遵守通用性和语义正确性。

允许的优化入口：

- IR 结构模式。
- 控制流和数据流事实。
- SysY 语言语义。
- 常量、别名、支配关系、循环结构等可证明条件。
- AArch64 通用指令选择和 peephole 机会。

禁止的优化入口：

- 样例名。
- 函数名。
- 变量名。
- 文件路径。
- 特定输入数据。
- 旧项目目录名。
- 任何只为某个测试点硬编码的逻辑。

从性能样例提炼优化时，应按这个顺序思考：

1. 这个样例为什么慢。
2. 慢点在 IR 或汇编中表现为什么结构。
3. 这个结构是否会在其他程序中自然出现。
4. 哪些条件能证明替换前后语义一致。
5. 需要哪些 guard 或 fallback。
6. 哪些测试能证明正例、反例和边界情况。
7. 性能收益是否能从 quick benchmark 和 asm 差异中看到。

---

## 8. 正确性底线

功能正确性优先于性能分数。任何优化如果不能证明语义正确，就不要进入实现。

尤其注意：

- SysY/C 风格整数除法和取余对负数有语义要求。
- signed/unsigned、溢出、右移、比较、取模、短路求值都不能凭直觉改。
- 函数调用、数组作为参数传递、全局变量、未知 store 都可能破坏优化前提。
- 循环优化必须明确 trip count、退出条件、side effect 和 memory alias。
- 新 IR op 必须贯通定义、打印/调试、优化、codegen 和测试。
- 不能因为性能样例当前输入满足某条件，就假设所有输入满足。

如果优化只在部分输入域成立，必须加 guard 或保留 fallback。

---

## 9. 调试流程

遇到失败时不要直接猜修。按下面顺序做：

1. 记录失败命令、样例、输出和错误类型。
2. 判断失败是编译器崩溃、汇编失败、运行错误、测试断言失败、性能回退还是编译耗时异常。
3. 最小化复现，优先写成 `test_o1_optimizations.py` 中的回归测试。
4. 用 `rg` 找相关 pass、IR op、codegen lowering 和旧测试。
5. 找到第一个引入错误的变换点。
6. 修复时收紧匹配条件或添加 guard，不要扩大优化范围。
7. 跑失败测试、相关回归、构建、必要功能测试。
8. 在文档中记录问题原因、修复方式和验证命令。

如果性能异常变慢：

- 检查是否把全函数扫描放进循环内部。
- 检查是否出现 O(n^2) 或更差的数据流遍历。
- 检查是否生成了更多调用、更多栈访问、更多分支。
- 对比 ours 与 O2/O3 汇编产物。
- 看 `benchmarks/*/case_summary.csv` 区分编译失败、运行失败和计时波动。

---

## 10. 旧项目参考规则

`arm_136/` 是用户旧 ARM 项目，只能作为只读参考。它的价值是提供优化思路，不是提供可以直接迁移的硬编码规则。

参考旧项目时要做到：

- 只读不改。
- 先定位旧项目为什么快。
- 抽象成通用优化策略。
- 用当前项目 IR 和架构重新设计实现。
- 写当前项目自己的测试。
- 证明不依赖样例名、函数名、变量名、路径名或输入特征。

如果旧项目里存在不通用或疑似违规做法，不能迁移原做法，只能迁移其中符合题目要求的普适思想。

---

## 11. 工作区和命令规范

命令规范：

- 所有 shell 命令使用 `rtk`。
- 搜索文件用 `rg` 或 `rg --files`。
- 不要用破坏性 git 命令。
- 不要回滚用户改动。
- 不要修改任务无关文件。
- 手工编辑文件使用补丁方式，保持改动可审查。

工作前先看：

```bash
rtk proxy bash -lc 'git status --short'
```

如果看到大量工作区外层目录变动，不要盲目处理。只关注当前项目路径内与任务相关的文件。

推荐读取方式：

```bash
rtk proxy bash -lc 'rg -n "keyword" compiler/src compiler/tests reference'
```

```bash
rtk proxy bash -lc 'sed -n "1,220p" reference/architecture/ARCHITECTURE.md'
```

```bash
rtk proxy bash -lc 'sed -n "1,260p" reference/PHASE_X_PROGRESS.md'
```

---

## 12. AI 接手时的标准动作

每次新 AI 接手时，不要从头读完整项目。先按以下顺序建立上下文：

1. 读本文件，理解长期规则。
2. 看 `git status --short`，识别当前工作区状态。
3. 找最新的 `reference/PHASE_*.md`，确认真实进度。
4. 读最近的小阶段计划文档。
5. 读 `reference/architecture/ARCHITECTURE.md` 中与当前任务相关的部分。
6. 用 `rg` 定位当前任务涉及的源码和测试。
7. 如果是性能优化，查看对应 `reference/analysis/*/analysis.md` 和最新 `benchmarks/*/scoreboard.md`。
8. 写或更新小阶段计划。
9. 开始测试驱动或验证驱动的实现。
10. 完成后更新文档并跑 fresh 验证。

如果上下文不足，可以扩大阅读范围；但不要把“重新全读项目”当作默认动作。

---

## 13. 文档更新要求

任何非平凡开发都需要同步文档。

必须更新的内容：

- 当前阶段文档中的真实进度。
- 当前小阶段计划文档中的执行记录。
- 验证命令和结果。
- 性能 quick 或 benchmark 结果。
- 已知风险和下一步。

文档要写事实，不写愿望。不要把计划写成完成，不要把旧验证当成新验证。

完成大 Phase 时必须检查：

- 子阶段计划是否都对应了执行总结。
- 所有 claims 是否有验证证据。
- 性能分数是否来自正确基准。
- 合规边界是否仍成立。
- 下一大 Phase 的目标是否清楚。

---

## 14. 完成标准

一次开发任务的完成标准通常包括：

- 代码实现完成且范围克制。
- 新增或更新 targeted 测试。
- 构建通过。
- 相关单元测试通过。
- 必要功能测试通过。
- 必要性能 quick 已运行并记录。
- 文档已更新。
- 遗留风险已写清楚。

不要在没有 fresh 验证的情况下声称完成或通过。

