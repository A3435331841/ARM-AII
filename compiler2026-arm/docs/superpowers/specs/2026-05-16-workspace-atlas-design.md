# Workspace Atlas Design

**Date:** 2026-05-16
**Topic:** 在 `compiler2026-arm/` 内建立一套可替代旧目录往返查找的知识中枢

## Goal

把用户明确指定的核心文档、旧方案、参考工程、测试证据和当前设计评审，整理为一个新的、可直接阅读和后续维护的资料库目录；以后查约束、看旧方案价值、评估当前路线，都优先进入这个目录，而不是再回到 `arm/`、`arm_136/`、`资料/`、`T202500000205464-2455/` 等历史位置逐一搜索。

## Authoritative Inputs

本次资料库只以以下信息为权威输入：

1. 上级目录 6 份基础文档：
   - `../题目.txt`
   - `../SysY2022语言定义.txt`
   - `../SysY2022运行时库.txt`
   - `../测试硬件信息.txt`
   - `../完整编译器设计方案.md`
   - `../完整编译器设计方案.html`
2. 用户明确点名的目录：
   - `../compiler`
   - `../docs`
   - `../reference`
   - `../benchmarks`
   - `../arm_136`
   - `../arm`
   - `../资料`
   - `../T202500000205464-2455`
   - `../其他放弃的方案`
3. 当前工程：
   - `./README.md`
   - `./DEVELOPMENT_PLAN.md`
   - `./src/`

## Exclusions

- 不读取 `.agents/`、`.codex/`、`.vscode/`
- 不把构建产物、缓存目录、历史 build 目录当作主事实来源
- 不把旧文档中的“计划态”自动视为“已实现态”

## Output Structure

新目录放在当前工程根目录：`workspace_atlas/`

```text
workspace_atlas/
├── README.md
├── 00_guide/
│   ├── authoritative_workspace_map.md
│   ├── authoritative_workspace_map.html
│   └── core_constraints.md
├── 10_legacy_projects/
│   ├── legacy_project_catalog.md
│   ├── frameworks_and_passes.md
│   └── salvaged_knowledge.md
└── 20_current_project/
    ├── current_design_review.md
    └── detailed_development_plan.md
```

## Design Decisions

### 1. 先建“指导文件”，再建细分分析

用户要求先有一份 html 和 markdown 版的“精确版本指导文件”。因此 `00_guide/authoritative_workspace_map.*` 作为入口，首先把：

- 哪些文档是硬约束
- 哪些目录已经放弃
- 哪些目录只保留参考价值
- 哪个目录是当前主线

明确写清楚。

### 2. 旧方案按“工程”而不是按“文件”拆

用户需要的是“哪些被放弃方案还有用”，不是一个散乱文件清单。因此 `10_legacy_projects/` 以工程维度梳理：

- 架构
- pipeline
- pass 家族
- 优点
- 缺点
- 还能迁移什么
- 明确不能迁移什么

### 3. 当前方案评审必须基于“设计文档 + 当前仓库真实代码”双重对照

只读 `完整编译器设计方案` 会高估当前状态；只读 `src/` 又会丢掉未来路线。因此 `20_current_project/` 分两块：

- `current_design_review.md`: 评估设计是否完整、优雅、与硬件目标是否匹配
- `detailed_development_plan.md`: 给出修订后的可执行路线

### 4. 新资料库应显式区分三类信息

1. 不可违背的约束
2. 可复用的旧经验
3. 仍需重新实现的当前缺口

否则后续仍会重新陷入“把旧实验、旧幻想架构、旧违规技巧混成一锅”的问题。

## Success Criteria

完成后应满足：

1. 用户可只进入 `workspace_atlas/` 获得核心背景，不必先跳回旧目录
2. 每个旧方案都能回答：
   - 它是什么
   - 它做过什么
   - 它为什么被放弃
   - 还能留下什么
3. 能清楚地区分当前 `compiler2026-arm` 的：
   - 已实现部分
   - 文档宣称但未实现部分
   - 该优先做的部分
4. 输出适合作为后续 AI 或人工接力的长期入口
