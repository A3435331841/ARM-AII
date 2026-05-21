# Workspace Atlas And Design Review Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** 在 `compiler2026-arm/` 内产出一套新的知识库目录，覆盖核心约束、旧方案拆解、可复用知识、当前方案评审与详细开发路线。

**Architecture:** 先收集并固化权威事实，再按“旧方案盘点 / 当前方案评审”两条主线输出文档，最后用入口索引把它们组织成一个稳定资料库。文档必须区分“已实现态”和“计划态”，避免把历史愿景误写成当前事实。

**Tech Stack:** Markdown, HTML, shell verification, local repository analysis

---

### Task 1: 固化设计与输出目录

**Files:**
- Create: `docs/superpowers/specs/2026-05-16-workspace-atlas-design.md`
- Create: `docs/superpowers/plans/2026-05-16-workspace-atlas-and-design-review.md`
- Create: `workspace_atlas/README.md`

- [ ] **Step 1: 写入设计文档**

在 `docs/superpowers/specs/2026-05-16-workspace-atlas-design.md` 中明确：
- 输入来源
- 排除目录
- 目标目录结构
- 设计原则
- 验收标准

- [ ] **Step 2: 写入实施计划**

在 `docs/superpowers/plans/2026-05-16-workspace-atlas-and-design-review.md` 中记录当前计划，包括各文档职责与验证方式。

- [ ] **Step 3: 建立资料库入口**

在 `workspace_atlas/README.md` 中列出：
- `00_guide`
- `10_legacy_projects`
- `20_current_project`

并说明每个子目录解决什么问题。

### Task 2: 写核心指导文件

**Files:**
- Create: `workspace_atlas/00_guide/authoritative_workspace_map.md`
- Create: `workspace_atlas/00_guide/authoritative_workspace_map.html`
- Create: `workspace_atlas/00_guide/core_constraints.md`

- [ ] **Step 1: 生成 Markdown 指导文件**

内容必须覆盖：
- 6 份基础文档的权威地位
- 用户口头说明与真实目录名的精确映射
- 当前主线 / 放弃方案 / 参考目录 / 资料仓的分类
- 新资料库的使用方法

- [ ] **Step 2: 生成 HTML 指导文件**

HTML 内容与 Markdown 指导文件保持一致，但用更适合总览的表格和分区表达。

- [ ] **Step 3: 生成核心约束摘要**

在 `core_constraints.md` 中归纳：
- 题目提交契约
- SysY 语言语义重点
- 运行时库接口要求
- ARM Cortex-A53 硬件含义
- `完整编译器设计方案` 的方向性约束

### Task 3: 盘点旧方案与资料价值

**Files:**
- Create: `workspace_atlas/10_legacy_projects/legacy_project_catalog.md`
- Create: `workspace_atlas/10_legacy_projects/frameworks_and_passes.md`
- Create: `workspace_atlas/10_legacy_projects/salvaged_knowledge.md`

- [ ] **Step 1: 生成旧方案总表**

为以下对象分别记录定位、现状、价值和风险：
- `compiler + docs + reference + benchmarks`
- `arm_136/arm`
- `arm/compiler`
- `T202500000205464-2455`
- `资料`
- `其他放弃的方案`

- [ ] **Step 2: 写架构与 pass 文档**

针对每个旧方案写出：
- 编译层次
- 真实 pipeline
- 关键 pass 家族
- 优点
- 缺点
- 为什么被放弃或为什么只适合作参考

- [ ] **Step 3: 提炼可复用知识**

把旧方案里的有用部分按类别浓缩为：
- 可以直接借鉴的工程做法
- 需要重写后再借的优化思路
- 明确不能带入新主线的内容

### Task 4: 评审当前方案并制定路线

**Files:**
- Create: `workspace_atlas/20_current_project/current_design_review.md`
- Create: `workspace_atlas/20_current_project/detailed_development_plan.md`

- [ ] **Step 1: 评审当前方案**

对照 `完整编译器设计方案` 与 `compiler2026-arm/src`，回答：
- 设计是否完整
- 设计是否优美
- 当前代码与设计差距在哪里
- 哪些 pass 或分层是现在就该做的
- 哪些过早设计应当延期

- [ ] **Step 2: 写详细开发路线**

路线必须按阶段给出：
- 目标
- 重点模块
- 优先 pass
- 验证关卡
- 不该同时做的内容

- [ ] **Step 3: 让路线与硬件/样例证据对齐**

开发顺序必须解释为什么优先：
- 地址递推 / zero-fill / helper inlining / scalar SSA
- A53 后端 codegen / 调度 / 寄存器分配
- 延后大型 Affine / Polyhedral / 并行化系统

### Task 5: 验证资料库完整性

**Files:**
- Verify all files under `workspace_atlas/`

- [ ] **Step 1: 检查文件是否齐全**

Run: `find workspace_atlas -type f | sort`
Expected: 能看到 `README.md`、`00_guide`、`10_legacy_projects`、`20_current_project` 下全部目标文件

- [ ] **Step 2: 抽查指导文件与当前方案评审**

Run: `sed -n '1,200p' workspace_atlas/00_guide/authoritative_workspace_map.md`
Expected: 包含核心文档、目录分类和新资料库用途

Run: `sed -n '1,220p' workspace_atlas/20_current_project/current_design_review.md`
Expected: 包含“优点 / 缺口 / 建议修改”三类内容

- [ ] **Step 3: 抽查 HTML 文件**

Run: `sed -n '1,220p' workspace_atlas/00_guide/authoritative_workspace_map.html`
Expected: HTML 文档具备基础结构、标题、表格和主体内容
