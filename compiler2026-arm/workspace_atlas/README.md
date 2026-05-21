# Workspace Atlas

这个目录是为当前 `compiler2026-arm` 主线建立的“知识中枢”。

目标只有一个：以后查比赛约束、旧方案价值、当前方案缺口和后续开发路线，优先看这里，不必再到 `arm/`、`arm_136/`、`资料/`、`T202500000205464-2455/` 等旧目录来回翻找。

## 目录结构

```text
workspace_atlas/
├── 00_guide/
├── 10_legacy_projects/
└── 20_current_project/
```

## 阅读顺序

1. `00_guide/authoritative_workspace_map.md`
   - 先看这份。它把你口头说明的全部信息，和工作区里的真实目录名、真实职责，做了精确对齐。
2. `00_guide/core_constraints.md`
   - 这里收拢题目、SysY 语义、运行时库、硬件和总设计方案的硬约束。
3. `10_legacy_projects/legacy_project_catalog.md`
   - 用来判断哪些旧目录还能提供价值，哪些只适合作历史参考。
4. `10_legacy_projects/frameworks_and_passes.md`
   - 这里详细拆每个旧方案的项目框架、pipeline、pass 和优劣。
5. `10_legacy_projects/salvaged_knowledge.md`
   - 这是“旧方案可复用信息合集”。
6. `20_current_project/current_design_review.md`
   - 这里评价 `完整编译器设计方案` 和当前 `compiler2026-arm` 的关系。
7. `20_current_project/detailed_development_plan.md`
   - 这是修订后的详细开发路线。
8. `20_current_project/pass_inventory.md`
   - 这是当前真实 pass 清单，判断“现在做到哪”优先看它。
9. `20_current_project/six_layer_thin_skeleton_strategy.md`
   - 这是“六层薄骨架 + 14 个稳定 pass 迁移”的直接执行口径。

## 设计原则

- 不把旧文档中的“规划态”误当成“实现态”
- 不把违规思路混入当前主线
- 不按 benchmark 名、函数名、路径名做优化结论
- 只保留后续真正能复用、能维护、能验证的知识
