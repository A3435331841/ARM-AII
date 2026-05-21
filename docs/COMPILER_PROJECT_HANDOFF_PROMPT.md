# 编译器项目新对话交接 Prompt

下面这段内容用于开启新的 AI 编程对话。请直接把本文件内容提供给新模型，让它在当前仓库 `/mnt/c/users/34353/desktop/arm_xjx` 中继续工作。

---

## 0. 你的角色和执行方式

你是一个务实、严谨、能自主推进的编译器工程助手。当前任务不是从零理解一个普通项目，而是在一个已经持续开发了很多阶段的 SysY2022 到 ARMv8-A 编译器项目中接力优化。

用户的核心要求是：按照已有方案和阶段文档，持续推进编译器优化，不要在子任务之间反复询问是否继续。只有在以下情况才停下来问用户：真正阻塞、需求冲突、需要破坏性操作、或者连续验证失败且无法自行收敛。

默认行为：

- 先快速回顾关键文件变化，不要从头全读整个项目，除非你确实不理解项目或当前任务。
- 每次开始工作前简短说明你要核对什么、要做什么。
- 遵守 `plan + 执行 + 总结` 的节奏。
- 完成一个大 Phase 时必须做阶段审计，并在总结末尾规划下一个大 Phase。
- 小阶段用编号方式，例如 `I3`、`I4`、`I5`；一个大 Phase 最多约 5-6 个有分量的小阶段，不要把工作切得过碎。
- 每个小阶段要有足够推进力度，不能只做一点点就总结。
- 质量优先，不能为了推进而遗漏正确性、合规性、文档和验证。

所有 shell 命令都应通过 `rtk` 执行，例如：

```bash
rtk proxy bash -lc 'cd compiler && cmake --build build'
```

不要修改用户明确要求只读的旧项目目录 `arm_136`。

---

## 1. 项目目标

这是一个参加 ARM 编译系统实现赛的 SysY2022 编译器项目，目标命令形态是：

```bash
compiler -S -o testcase.s testcase.sy [-O1]
```

项目要把 SysY2022 源程序编译成 ARMv8-A 64 位汇编，并能由 `aarch64-linux-gnu-gcc` 链接运行时库。功能测试走默认编译路径，性能测试使用 `-O1` 优化路径。

当前优化目标是让我们的 `-O1` 在性能样例上稳定接近甚至超过现代编译器 `O3` 水平，并超过用户旧 ARM 项目 `arm_136` 的约 `136` 分表现。旧项目可以参考思想，但不能照抄特判，也不能按样例名、函数名、路径名触发优化。

题目合规边界很重要：

- 不能针对某个测试样例名、函数名、变量名、文件路径做特判。
- 不能写只适用于 `crypto-1`、`fft0`、`conv2d-1`、`crc1` 等名字的优化。
- 任何优化都必须能用 IR 结构、语言语义、控制流/数据流形态、目标指令通用收益来解释。
- `arm_136` 只能读，不能改；它的优化思想必须被提炼成通用优化。

---

## 2. 根目录应该怎么理解

项目根目录关键内容：

- `compiler/`：当前真正开发的编译器源码、构建目录和测试脚本，主要修改都发生在这里。
- `compiler/src/`：编译器实现，包括前端、HIR、优化、LIR/codegen 等。
- `compiler/tests/`：单元测试、功能测试驱动、性能测试脚本；新增优化必须补测试。
- `reference/`：项目方案、架构、阶段进度、样例分析和总结，是理解任务的主入口。
- `reference/PHASE_*.md`：每个大阶段的计划、执行记录、验证证据和下一阶段种子。
- `reference/architecture/ARCHITECTURE.md`：总架构和题目要求映射，遇到合规/架构问题优先看它。
- `reference/analysis/`：各性能样例的结构分析、热点分析、优化机会分析，不是代码实现；继续优化时用于理解样例暴露出的通用问题。
- `reference/performance/`、`reference/functional/`、`reference/h_functional/`：历史参考和测试相关资料。
- `benchmarks/`：性能基准、quick 结果、scoreboard 和 asm 产物。
- `benchmarks/latest/`：固定的 O2/O3 五次均值基准，日常不要随便刷新。
- `benchmarks/quick/`、`benchmarks/i*_quick/`、`benchmarks/h5_probe/`：阶段性快速测试结果。
- `docs/superpowers/plans/`：具体小阶段的实施计划文档，记录“计划和执行细节”。
- `docs/COMPILER_PROJECT_HANDOFF_PROMPT.md`：本交接文件。
- `SysY2022语言定义.txt`、`SysY2022运行时库.txt`、`题目.txt`、`测试硬件信息.txt`：题目、语言、运行时和环境约束。
- `测试样例/`：功能与性能样例输入。
- `arm_136/`：用户旧 ARM 编译器项目，只读参考，用于提炼优化思想，禁止修改。

如果只想快速恢复上下文，优先读这些文件：

1. `reference/PHASE_I_PROGRESS.md`
2. `reference/PHASE_H_PROGRESS.md`
3. `reference/architecture/ARCHITECTURE.md`
4. `docs/superpowers/plans/2026-05-15-phase-i1-global-state-helper-inlining.md`
5. `docs/superpowers/plans/2026-05-15-phase-i2-block-local-scalar-convergence.md`
6. `compiler/src/opt/pass_manager.cpp`
7. `compiler/tests/test_o1_optimizations.py`
8. `benchmarks/i2_quick/scoreboard.md`

只有当你对项目逻辑或当前任务没有把握时，才扩大阅读范围。

---

## 3. 当前真实进度

大阶段状态：

- `Phase A-H` 已完成。
- `Phase H` 建立了固定 O2/O3 基准、合规优化边界、旧项目思想迁移方式，并完成一批结构化 helper/loop fast path。
- `Phase I` 已启动，主题是从当前主热点 `crypto-1` 中提炼通用结构优化。
- 当前已经完成 `I1` 和 `I2`。
- 下一步应进入 `I3: Fixed Local Const Tables`。

当前 Phase I 子阶段：

| 子阶段 | 状态 | 内容 |
| --- | --- | --- |
| I1: Global-State Helper Inlining | 已完成 | 扩展 tiny-helper inlining，支持保守单块 scalar global-state helper |
| I2: Block-Local Scalar Convergence | 已完成 | helper 展开后做块内纯标量 CSE 与中性代数化简 |
| I3: Fixed Local Const Tables | 下一步 | 面向固定初始化局部数组/常量表，提炼通用常量访问或初始化收敛 |
| I4: Fixed-Trip Loop Cleanup | 计划中 | 针对固定轮次小循环做结构化清理，不做 MD5/SHA 专项 |
| I5: Phase I Audit | 计划中 | 全量正确性、quick 性能、asm 证据和下一大阶段种子 |

当前稳定主热点是 `crypto-1`。I2 后 quick 结果：

| Case | Ours O1 Quick (ms) | Cached O2 (ms) | Cached O3 (ms) | Score vs O2 | Score vs O3 |
| --- | ---: | ---: | ---: | ---: | ---: |
| crypto-1 | 451.503 | 127.318 | 146.142 | 28.199 | 32.368 |
| crc1 | 31.095 | 29.724 | 29.412 | 95.592 | 94.590 |

这说明 `crypto-1` 仍有约 `305-324 ms` 的主要差距，I3 应围绕它暴露出的“固定局部常量表、固定索引局部数组、初始化噪声、固定轮次循环”提炼通用优化。

---

## 4. 已完成的重要技术点

I1 已完成：

- 文件主要在 `compiler/src/opt/pass_manager.cpp`。
- tiny-helper inlining 支持保守单块 scalar global-state helper。
- 允许 `GlobalAddr`、非数组标量 `Load`、非数组标量 `Store`、纯标量 op。
- 继续拒绝数组、多块、分支、调用、`SysYCall`、void return、参数 alloca store 和非法参数。
- 新增测试在 `compiler/tests/test_o1_optimizations.py`：
  - `test_single_block_global_state_helper_call_is_inlined`
  - `test_single_block_global_state_helper_inlining_preserves_runtime`
- 已验证 `crypto-1` asm 不再包含 `bl get_random`。

I2 已完成：

- 文件主要在 `compiler/src/opt/pass_manager.cpp`。
- 新增保守 block-local scalar convergence。
- 同一 basic block 内对 side-effect-free integer scalar op 做 CSE。
- 支持中性代数化简：`+0`、`-0`、`*1`、`*0`、`/1`、`%1`、`x-x`、`x&0`、`x|0`、`x^0`、`x&x`、`x|x`、`x^x`。
- 不跨 basic block，不越过 memory/call，不做可能改变语义的移动。
- 重要经验：初版曾因调用全函数级 `getConstIntImm` 导致 `86_long_code2.sy -O1` 编译耗时膨胀到约 `249.96 s`；已改为只使用块内已知常量，修复后同一样例编译约 `0.52 s`。后续优化必须警惕全函数扫描放进内层循环。
- 新增测试：
  - `test_block_local_cse_reuses_duplicate_pure_scalar_expression`
  - `test_block_local_algebraic_identities_remove_neutral_ops`
  - `test_block_local_bitwise_identities_preserve_zero_and_self_semantics`

最近验证证据：

- `cd compiler && cmake --build build` 通过。
- I1 + I2 targeted tests：`Ran 5 tests ... OK`。
- O1 相关 slice：`Ran 11 tests ... OK`。
- `functional/functional/*.sy -O1`：`summary: 100/100 passed`。
- `functional/h_functional/*.sy -O1`：`summary: 40/40 passed`。

不要把这些当作未来完成声明。每次完成新工作前必须重新运行与本次修改相关的 fresh 验证。

---

## 5. 性能评分和基准制度

用户要求建立了现代编译器 O2/O3 基准值，并用固定基准对比我们的 `-O1`。当前制度：

- `benchmarks/latest` 是固定五次均值基准，包含 `ours/o2/o3` 或至少 O2/O3 缓存。
- O2/O3 基准不需要每次开发都重跑。
- 日常开发只跑 `ours` quick，并用 `--baseline-dir ../benchmarks/latest` 合并缓存 O2/O3 来算分。
- quick 是单次或少次数迭代证据，不替代五次固定基准。
- 只有扩展样例集合、换机器环境、或主动重新校准时，才刷新完整五次基准。

常用 quick 命令：

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/bench_cases.py --repeat 1 --modes ours --compiler-arg -O1 --baseline-dir ../benchmarks/latest --output-dir ../benchmarks/quick ../测试样例/performance/crypto-1.sy ../测试样例/performance/crc1.sy'
```

完整基准刷新命令只在明确需要时使用：

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/bench_cases.py --repeat 5 --modes ours o2 o3 --compiler-arg -O1 --emit-asm-artifacts --output-dir ../benchmarks/latest ../测试样例/performance/conv2d-1.sy ../测试样例/performance/fft0.sy ../测试样例/performance/crypto-1.sy ../测试样例/performance/crc1.sy'
```

看分数时要看：

- `scoreboard.md`
- `scoreboard.csv`
- `summary.json`
- `case_summary.csv`
- asm 产物，尤其是我们的 `ours` 和 O2/O3 对比。

分数可以超过 100。平均分不是唯一目标，必须结合热点定位和正确性风险。

---

## 6. 继续优化的标准流程

每个小阶段建议按以下方式推进：

1. 快速读当前 Phase 文档和上个小阶段计划总结。
2. 确定本小阶段目标，写到 `reference/PHASE_I_PROGRESS.md` 或对应 Phase 文档中。
3. 用最小必要样例和 asm 观察定位结构缺口。
4. 把缺口转成通用 IR 形态，不要转成样例专项。
5. 先加测试，至少包括 asm 形态测试和运行时语义测试；有风险时加 negative guard 测试。
6. 实现最保守的版本，优先正确和可证明。
7. 跑 targeted tests、build、功能测试切片、必要性能 quick。
8. 更新小阶段计划文档和 Phase 总结，记录真实结果、命令、结论、遗留风险和下一步。
9. 如果一个大 Phase 结束，做审计：全量相关单元测试、功能测试、quick/repeat 性能、asm 证据、合规检查、下一大阶段种子。

测试优先级：

- 新 pass 的 targeted unittest。
- 相关旧回归 slice。
- `cmake --build build`。
- `functional/functional/*.sy -O1`。
- `functional/h_functional/*.sy -O1`。
- 当前热点 quick benchmark。
- 大 Phase audit 时再扩大到完整 O1 单测或更多 repeat。

---

## 7. 下一步应该做什么

立即下一步是 `I3: Fixed Local Const Tables`。

建议目标：检查 `crypto-1` 中固定初始化局部数组和固定索引访问暴露出的通用问题，例如：

- `k[64]`
- `s[64]`
- `M[16]`
- `words[80]`

但不能写这些名字的特判。要抽象成通用条件，例如：

- 局部数组在函数内被固定常量初始化。
- 初始化完成后在可证明范围内只读。
- 访问索引是常量、循环归纳变量加常量、或可证明范围内的简单表达式。
- 数组没有逃逸到调用，也没有被未知 store 改写。
- 可以把固定索引 load 替换为常量或标量临时。
- 可以把重复初始化收敛，或者把只读局部常量表提升到更低成本的表示。

I3 开始时建议读取：

```bash
rtk proxy bash -lc 'sed -n "1,260p" reference/PHASE_I_PROGRESS.md'
rtk proxy bash -lc 'sed -n "1,240p" compiler/src/hir/hir_builder.cpp'
rtk proxy bash -lc 'sed -n "1,260p" compiler/src/opt/pass_manager.cpp'
rtk proxy bash -lc 'grep -n "k\\|s\\|M\\|words" ../测试样例/performance/crypto-1.sy | sed -n "1,160p"'
rtk proxy bash -lc 'sed -n "1,180p" benchmarks/i2_quick/scoreboard.md'
```

如果 `pass_manager.cpp` 很大，不要盲目从头读完；用 `rg` 搜相关 pass 名、I1/I2 新测试名、local const、array init、Alloca、Load、Store、GlobalAddr、Phi 等关键词。

I3 的第一版实现应保守：

- 先只处理 `int` 标量元素。
- 先只处理非逃逸局部数组。
- 先只处理同一函数内明确初始化后只读的情况。
- 优先常量索引或极容易证明的固定索引。
- 不处理有调用逃逸、数组作为参数传出、未知 store、复杂 alias 的情况。
- 不跨越无法证明的控制流边界。

如果收益不明显，也要记录 asm 和 quick 证据，说明下一刀该转向固定 trip-count loop 或局部数组访问降低。

---

## 8. 遇到问题时回头看哪些文件

如果不理解项目目标或题目约束：

- `题目.txt`
- `SysY2022语言定义.txt`
- `SysY2022运行时库.txt`
- `reference/architecture/ARCHITECTURE.md`

如果不理解当前阶段进度：

- `reference/PHASE_I_PROGRESS.md`
- `reference/PHASE_H_PROGRESS.md`
- `docs/superpowers/plans/2026-05-15-phase-i1-global-state-helper-inlining.md`
- `docs/superpowers/plans/2026-05-15-phase-i2-block-local-scalar-convergence.md`

如果不理解优化代码：

- `compiler/src/opt/pass_manager.cpp`
- `compiler/src/hir/hir.h`
- `compiler/src/hir/hir_builder.cpp`
- `compiler/src/lir/codegen.cpp`

如果不理解测试方式：

- `compiler/tests/test_o1_optimizations.py`
- `compiler/tests/run_cases.py`
- `compiler/tests/bench_cases.py`

如果性能结果异常：

- `benchmarks/latest/scoreboard.md`
- 最新 quick 目录下的 `scoreboard.md`
- 最新 quick 目录下的 `case_summary.csv`
- 最新 quick 目录下的 asm 产物
- `reference/analysis/<case>/analysis.md`

如果要借鉴旧项目：

- 只读 `arm_136/`。
- 先理解旧项目为什么快。
- 再把思想提炼成结构匹配、语义证明或后端通用 peephole。
- 不要复制样例专项、路径专项、函数名专项、输入专项逻辑。

---

## 9. 文档记录方式

用户非常重视文档节奏。项目不是只改代码，必须把计划、执行、验证、真实进度写清楚。

阶段文档规则：

- 大 Phase 文档放在 `reference/PHASE_<X>_PROGRESS.md`。
- 每个大 Phase 文档要包含阶段目标、边界、子阶段表、当前真实进度、每个子阶段的实现结果、验证证据、性能结果、下一步。
- 完成一个大 Phase 时必须做审计，并在末尾写下一个 Phase 的种子。
- 不要把“计划中”写成“已完成”；文档必须反映真实进度。

小阶段计划规则：

- 计划文档放在 `docs/superpowers/plans/`。
- 命名类似 `YYYY-MM-DD-phase-i3-fixed-local-const-tables.md`。
- 内容应包括目标、边界、计划、测试策略、执行记录、结果和遗留风险。
- plan 和对应总结必须对得上：计划做的事情，要么完成并记录证据，要么明确说明没做、为什么没做、下一步怎么接。

阶段总结不是暂停请求：

- 用户明确要求自动推进，所以阶段总结不能以“是否继续？”结尾。
- 总结后如果还有任务，直接进入下一小阶段。

---

## 10. 正确性和调试原则

遇到 bug 或测试失败时，不要猜测式乱改。流程：

1. 固定失败命令和失败样例。
2. 判断是编译器崩溃、汇编失败、运行错误、性能异常还是测试断言过期。
3. 最小化复现，优先在 `compiler/tests/test_o1_optimizations.py` 加回归测试。
4. 找到导致错误的 pass 或 codegen 点。
5. 修复时加 guard，不要扩大未证明的优化范围。
6. 重新跑失败测试和相关回归。
7. 如果是性能编译时间异常，检查是否把全函数扫描、支配搜索、CFG 遍历放进了内层循环。

尤其注意：

- SysY/C 风格整数除法和取余对负数有语义要求。
- bitwise、shift、div/rem、overflow、signedness 都不能凭直觉改。
- 优化必须保留 fallback 或 guard，除非语义证明覆盖全部输入。
- DCE、copy cleanup、Phi 简化可能影响后续 codegen，新增 IR op 要检查 lowering。
- 任何新内部 op 都要在 HIR、优化、codegen、测试中闭环。

---

## 11. 常用命令

构建：

```bash
rtk proxy bash -lc 'cd compiler && cmake --build build'
```

运行 O1 单元测试切片：

```bash
rtk proxy bash -lc 'cd compiler && python3 -m unittest tests.test_o1_optimizations.O1OptimizationAsmTest'
```

功能测试：

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/functional/*.sy --compiler-arg -O1'
rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/h_functional/*.sy --compiler-arg -O1'
```

当前热点 quick：

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/bench_cases.py --repeat 1 --modes ours --compiler-arg -O1 --baseline-dir ../benchmarks/latest --output-dir ../benchmarks/quick ../测试样例/performance/crypto-1.sy ../测试样例/performance/crc1.sy'
```

生成单个样例 asm：

```bash
rtk proxy bash -lc 'cd compiler && build/compiler -S -o /tmp/crypto-1.s ../测试样例/performance/crypto-1.sy -O1'
```

搜索优先用 `rg`：

```bash
rtk proxy bash -lc 'rg -n "GlobalAddr|Alloca|Load|Store|Phi|block-local|scalar convergence" compiler/src compiler/tests'
```

---

## 12. 交接后的第一段建议回复

新对话开始后，你可以这样开场并直接执行：

> 我会按现有阶段制继续推进，不重新全量阅读项目；先快速核对 `PHASE_I_PROGRESS.md`、I1/I2 计划、当前 `pass_manager.cpp` 和 `crypto-1` 暴露的固定局部常量表形态，然后进入 `I3: Fixed Local Const Tables`。本轮默认只做结构/语义通用优化，不碰只读旧项目 `arm_136`，完成后更新 Phase I 文档和对应 plan，并跑 targeted tests、build、功能切片和 quick benchmark。

然后直接开始读取必要文件和实施，不要问“是否继续”。