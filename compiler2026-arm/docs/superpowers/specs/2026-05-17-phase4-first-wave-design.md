# Phase 4 First-Wave Design

**Date:** 2026-05-17
**Topic:** `compiler2026-arm` 修订路线 Phase 4 第一批高收益 loop/memory 优化链

## Goal

在当前 `Phase 0-3` 已完成的基础上，把 `Phase 4` 收敛成一组当前代码结构能稳定承接、并且能用现有测试体系证明收益的第一批优化：

1. fixed-trip zero/fill idiom
2. loop-local RMW accumulator promotion
3. local const table staticization

不追求一次性把修订路线里所有 Phase 4 主题全部写完。

## Why This Slice

当前仓库已经有：

- function-scope analysis cache
- verifier
- loop canonical descriptor（含 `trip-count` 与 effect summary）
- six-layer loop/affine/scf regression

因此最合理的 Phase 4 第一刀，不是去补更重的 polyhedral/LICM/LSR，而是沿 loop descriptor 做三类结构优化：

- 能通过 counted loop / side-effect summary 精确限制适用范围
- 不需要先引入更重分析
- 能直接改善矩阵/填充/RMW 这类主战场代码形状

## Approaches Considered

### Approach A: 先做 read-only array param base promotion + helper inline

优点：

- 与旧项目模板一致
- 某些 benchmark 确实有收益

缺点：

- 需要更明确的函数属性和调用图边界
- 当前代码里缺少稳定的 helper-inline 约束体系

结论：本轮不优先。

### Approach B: 先做 fixed-trip fill / RMW / const table 这类 loop-structured transform

优点：

- 直接复用刚建立的 loop descriptor
- 适配范围可窄、可证明
- 容易通过现有 Python 测试和内部验证闭环

缺点：

- 第一版收益面不会覆盖所有热点

结论：**本轮采用。**

### Approach C: 先做 narrow LICM / LSR

优点：

- 理论收益高

缺点：

- 对当前 loop canonical 和 address expression 规范化要求更高
- 容易把 Phase 4 第一轮扩成一轮较重的编译器重构

结论：留到下一轮。

## Core Design

### 1. Fixed-Trip Fill Idiom

目标模式：

- counted loop
- loop body 只有对同一地址族的 `store`
- store value 是常量 `0` 或 loop-invariant 常量
- loop body 无 call / sysycall

第一版不直接生成 `memset` / 运行时调用，而是：

- 在 loop descriptor 基础上识别
- 将匹配结果记录为后续优化可见的结构性变换
- 在可安全时压缩重复 store 形状，减少冗余地址/值计算

### 2. Loop-Local RMW Accumulator Promotion

目标模式：

- loop 内出现 `acc = acc + expr` 或等价 load/add/store
- `acc` 的地址 loop-local、无别名写入
- loop 内无 call / sysycall / memzero / memset 干扰

第一版做法：

- 识别 loop-carried accumulator
- 将同一迭代中的反复 `load/store` 压缩为寄存器暂存 + 单次回写
- 只覆盖最窄的 `load acc; add; store acc` 形状

### 3. Local Const Table Staticization

目标模式：

- 在函数内通过 counted loop 或 straight-line 构造固定常量表
- 表元素值全为 compile-time constant
- 构造后仅只读访问

第一版做法：

- 识别最窄的 local array init family
- 把该模式重写为 module-level `globalInits`
- 减少运行时初始化 loop

## File Plan

- Modify: `src/opt/pipeline.cpp`
  - 把第一批 Phase 4 pass 接到默认 `-O1`
- Modify: `src/opt/pipeline_groups.cpp`
  - 把相关 pass 接到 six-layer CF/Loop 组
- Modify: `src/rewrite/const_table.cpp`
  - 从“changed=true 占位”改成真实 narrow staticization
- Modify: `src/opt/passes/loop/scalar.cpp`
  - 加入 loop-local RMW promotion / fixed-trip fill 的窄实现
- Modify: `src/ir/loop_ir.h`
  - 若需要，补充最小 summary 字段；优先复用现有字段
- Modify: `src/lowering/lower_hir_to_loop.cpp`
  - 若需要，补更多 descriptor metadata，但避免重写结构
- Modify: `tests/`
  - 增加 fixed-trip fill / RMW / const-table 的 six-layer 与默认路径回归

## Testing

第一批验证只要求以下证据：

1. 构建通过
2. `compiler_internal_tests` 通过
3. six-layer 回归通过
4. 新增 Phase 4 定向测试通过

不在本轮强求完整 benchmark 分数账本。

## Non-Goals

- 不做完整 LICM / LSR
- 不做 helper inline
- 不做 read-only array param base promotion
- 不做完整 memset lowering/runtime call 生成
- 不做复杂别名分析

## Success Criteria

以下条件同时成立，才算本轮 Phase 4 第一批完成：

1. 默认 `-O1` 新接入的 Phase 4 pass 不是空壳
2. 至少覆盖一个 fixed-trip fill 形状
3. 至少覆盖一个 loop-local RMW 形状
4. `const_table` 不再只是“看到 global store 就 changed=true”的占位逻辑
5. 新增测试能证明这些变换真实生效
