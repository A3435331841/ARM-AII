# 当前项目状态索引 - 2026-05-12

本文是根目录的当前入口。后续检查或优化优先从本文进入，不再从旧阶段性总结判断项目状态。

## 当前事实

- 功能测试当前最终口径：`140 / 140`，见 `session_summary_2026-05-12.md`。
- 公开编译入口：默认只构建并提交 `compiler`。
- 功能测试路径：`compiler -S -o testcase.s testcase.sy`，不传优化参数。
- 性能测试路径：`compiler -S -o testcase.s testcase.sy -O1`。
- 公开优化级别只有 `-O1`；`-O0/-O2/-O3` 不作为当前 CLI 参数使用。
- 性能优化只按通用 IR、循环、访存、后端模式推进，不能按样例名、路径、输入或固定答案特判。
- 性能 score 是参考指标，不再作为“必须大于 100 才能切换工作类”的硬性要求。

## 原始约束

这些文件是外部规范，保留在根目录，不合并、不改写：

| 文件 | 用途 |
|---|---|
| `题目.txt` | 比赛题面、提交形态、功能/性能评测命令依据 |
| `SysY2022语言定义.txt` | SysY2022 语言语义依据 |
| `SysY2022运行时库.txt` | 官方运行时接口依据 |
| `测试硬件信息.txt` | ARMv8-A、Cortex-A53、NEON、隔离核心等硬件信息 |

## 当前权威文档

| 文件 | 用途 |
|---|---|
| `plan.md` | 长期技术路线和目标架构，只作设计参考，不直接代表当前实现状态 |
| `session_summary_2026-05-12.md` | 当前功能回归、性能测试、稳定性修复的主总结 |
| `submission_compliance_fixes_2026-05-12.md` | 提交合规、唯一 `compiler` 入口、`-O1` 路线和运行时边界 |
| `optimization_effectiveness_audit_2026-05-12.md` | 哪些优化在默认比赛路径真正生效，哪些只是实验路径或占位 |
| `performance_optimization/plan.md` | 后续性能优化的分析、建档、复测流程 |
| `performance_optimization/summaries/by_class.md` | 后续优化阶段的当前工作类入口，当前主线是 `01_mm` |

## 已归档文档

旧阶段性总结已移到 `docs/archive/`，保留用于追溯，不再作为当前状态依据：

| 归档位置 | 内容 |
|---|---|
| `docs/archive/2026-05-11-implementation/` | 2026-05-11 的实现阶段总结、旧 gap 清单 |
| `docs/archive/2026-05-12-superseded/` | 已被 `140 / 140` 和当前 O1 口径覆盖的旧功能/性能报告 |

这些旧文档中的以下说法已过期：

- 功能结果 `137 / 140` 或 `136 / 140`。
- 默认构建多个可执行文件。
- `sycc-opt` / `sycc-translate` 是提交默认入口。
- `-O0/-O2/-O3` 是公开 CLI 参数。
- 默认启用私有并行运行时。
- `--stats` 未接入主入口。
- SysY 数组参数可假设 `restrict/noalias`。
- 全局变量可以做破坏静态存储期的局部化。

## 后续优化入口

后续进入优化阶段时，建议按以下顺序阅读：

1. `optimization_effectiveness_audit_2026-05-12.md`：确认默认 `-O1` 真正吃到的优化和实验路径边界。
2. `performance_optimization/summaries/by_class.md`：确认当前工作类和类级缺口。
3. `performance_optimization/summaries/pass_gap_matrix.md`：看 pass 侧缺口。
4. `performance_optimization/summaries/backend_gap_matrix.md`：看后端/默认汇编路径缺口。
5. `performance_optimization/records/01_mm1/analysis/case_report.md`：看 `01_mm` 主样例详细分析。

当前 `01_mm` 本轮低风险后端优化已完成，下一步可以切到下一个工作类：

- 默认 AArch64 `AsmPrinter` 已补：`madd`、`madd` load fold、常量 GEP immediate add、死结果跳过、`madd` 结果直存、CondBr trampoline 消除。
- `01_mm1/2/3 -O1` 当前均为：`lines=466`、`madd=1`、`mul=0`、`trampoline=0`。
- 本地 N=128 合成输入 5 次取最小值：新汇编相对旧记录约快 `27.24%`，参考 score 约 `53.85`，仍未达到 100。
- 剩余 `01_mm` backlog：Phi 边栈槽往返、寄存器驻留、跨层 LSR/地址递推。这些需要更大改动，先切下一类更符合当前推进策略。

## 文档维护规则

- 根目录只放当前入口、原始约束、长期计划和当前权威总结。
- 历史总结统一放入 `docs/archive/`。
- 性能样例分析统一放入 `performance_optimization/`。
- 新增结论必须说明依据脚本、样例或测试命令，避免再产生多个互相冲突的“最终总结”。
