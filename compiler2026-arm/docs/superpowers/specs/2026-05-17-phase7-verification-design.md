# Phase 7 Verification Design

**Date:** 2026-05-17
**Topic:** `compiler2026-arm` 长期验证制度最小闭环

## Goal

把 `Phase 7` 收敛成一套当前仓库立刻可用、能持续沉淀证据的验证链路：

1. quick benchmark bundle
2. `summary.json`
3. `scoreboard.csv`
4. asm snapshot 输出
5. 文本摘要 `scoreboard.md`

## Why This Slice

当前仓库已经有：

- `run_cases.py`
- `bench_cases.py`
- 稳定可运行的 `build/compiler`
- Phase 0-6 的专项测试

但还没有一条“运行一次就产出可归档证据”的标准验证链。

## Approaches Considered

### Approach A: 直接做完整 benchmark 平台 / 持久数据库

优点：

- 长期最强

缺点：

- 当前明显过重
- 与仓库现状不匹配

结论：不选。

### Approach B: 在现有 `bench_cases.py` 上补证据产物

优点：

- 最小改动
- 直接复用现有 benchmark 代码
- 最适合当前阶段

结论：**本轮采用。**

### Approach C: 只写 markdown 摘要

优点：

- 很快

缺点：

- 不可复用
- 不利于后续自动比较

结论：不选。

## Scope

本轮只承诺：

- quick case bundle 运行
- 自动产出 `summary.json`
- 自动产出 `scoreboard.csv`
- 自动保存 ours/o2/o3 asm snapshot
- 自动生成一份 `scoreboard.md`

本轮不承诺：

- 图形 dashboard
- 历史数据库
- 自动绘图
- CI 集成

## Success Criteria

以下同时成立，才算 `Phase 7` 完成：

1. 有专门 Phase 7 测试覆盖 `summary.json` / `scoreboard.csv`
2. benchmark 运行后能产出 asm snapshot
3. benchmark 运行后能产出 markdown 摘要
4. 现有功能/专项测试不回归
