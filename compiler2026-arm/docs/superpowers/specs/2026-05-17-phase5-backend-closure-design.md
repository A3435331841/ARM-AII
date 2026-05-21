# Phase 5 Backend Closure Design

**Date:** 2026-05-17
**Topic:** `compiler2026-arm` 修订路线 Phase 5 最小闭环

## Goal

在不重写 backend 架构的前提下，把 `Phase 5` 收敛成三个当前仓库最能承接、并且最容易留下可验证 asm 证据的后端能力：

1. integer `madd/msub` fusion
2. pair `ldp/stp` / load-store combining
3. narrow if-conversion（`csel/cset/tbz/tbnz` family）

## Why This Slice

当前 `compiler2026-arm` 还没有真正的 machine IR / post-RA scheduler / modern RA 框架，因此不应该把 Phase 5 扩成完整 backend 工程重建。

但现有 backend 已经具备：

- HIR 到 AArch64 文本生成
- peephole pass
- 一部分 integer compare / branch lowering
- 明确的旧仓库对照测试

因此最合理的最小闭环，是把“能直接在现有 codegen/peephole 中落成并被 asm 测试验证”的三条能力先做实。

## Approaches Considered

### Approach A: 先做完整 machine regalloc / scheduler

优点：

- 理论收益高

缺点：

- 当前 backend 结构承接不了
- 风险和工程量都远超本轮目标

结论：不选。

### Approach B: 先做 codegen-level `madd/msub` + `ldp/stp` + narrow if-conversion

优点：

- 直接复用现有 `isel.cpp` / `peephole.cpp`
- 有旧测试模板可直接迁移
- 最容易形成 “功能 + asm 证据 + 回归测试” 闭环

结论：**本轮采用。**

### Approach C: 先做 prefetch / alignment / block layout

优点：

- 符合 Phase 5 路线图

缺点：

- 当前验证成本高
- 没有前两类那样清晰的结构性测试入口

结论：延后。

## Scope

本轮只承诺：

- integer `Mul -> Add/Sub` 邻接链的 `madd/msub`
- `str/str` / `ldr/ldr` 相邻栈访问的 `stp/ldp`
- `%2` / compare-to-zero 这类已存在基础上的 `tbz/tbnz`
- 最窄 compare lowering 的 `cset/csel`

本轮不承诺：

- 真正 machine IR
- 真正 post-RA schedule
- 图着色 RA
- prefetch / block layout / alignment

## Success Criteria

以下同时成立，才算本轮 Phase 5 收口：

1. 有专门 Phase 5 测试覆盖 `madd/msub`
2. 有专门 Phase 5 测试覆盖 `ldp/stp`
3. 有专门 Phase 5 测试覆盖 narrow if-conversion / branch reduction
4. 这些测试通过
5. 既有 Phase 0-4 测试不回归
