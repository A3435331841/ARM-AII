# 修订后的详细开发路线

这份路线不是“把 72 个 pass 顺次写出来”，而是把当前 `compiler2026-arm` 真正应该走的路收敛成可执行阶段。

目标只有两个：

1. 让当前架构从“文档理想态”收敛到“代码可维护态”
2. 让性能优化优先打在 A53 真正敏感的地方

## 1. 修订后的目标架构

建议当前阶段先采用：

```text
SysY Source
-> Lexer / Parser / Sema
-> Structured HIR
-> CF-SSA IR
-> Machine IR
-> AArch64 Assembly
```

### 为什么暂不强推 6 层 Dialect

因为当前仓库还没有：

- 稳定 loop canonicalization
- 可用 lowering 框架
- 可验证的 analysis invalidation

在这种情况下，继续拆 `Loop / Affine / SCF` 只会先制造目录和文档，不会先制造收益。

### 这不等于放弃结构化信息

可以保留：

- `LoopDescriptor`
- affine-like access analysis
- loop guard normalization
- canonical trip-count detection

先作为 analysis / metadata / rewrite 层能力存在。

## 2. 阶段总览

| 阶段 | 目标 | 结果 |
|---|---|---|
| Phase 0 | 把“现状”校准清楚 | 文档和代码不再互相撒谎 |
| Phase 1 | 做实 pass/analysis 基础设施 | 后续优化有稳定承载层 |
| Phase 2 | 做稳 CF-SSA 主线 | 标量与 CFG 问题不再反复返工 |
| Phase 3 | 建立 loop canonical 入口 | 后续 loop 优化不再靠样例缝补 |
| Phase 4 | 闭合高收益 loop/memory 优化链 | 打矩阵、zero-fill、地址递推主战场 |
| Phase 5 | 闭合 A53 machine/backend 主线 | 把收益从“IR 看起来更好”变成“汇编真的更快” |
| Phase 6 | 引入受控高级能力 | 向量化、bit/rotate、magic divrem 等作为增强项 |
| Phase 7 | 建立长期验证制度 | 每次推进都有证据，不靠印象 |

## 3. Phase 0：现状校准

### 3.1 目标

让当前仓库的文档、目录和代码真实一致。

### 3.2 必做事项

1. 修正 `README.md`
   - 移除不存在的 lowering/scf/affine 文件声明
   - 明确当前真实支持的 pass
2. 修正 `DEVELOPMENT_PLAN.md`
   - 把“北极星计划”和“当前已实现清单”拆开
3. 建立当前 pass inventory
   - 以真实源码为准，不以愿景为准
4. 加最小 `IRVerifier`
   - 基本块终结指令
   - phi 基本合法性
   - use-def 基本合法性

### 3.3 完成标准

- 新人只看 `README + DEVELOPMENT_PLAN + workspace_atlas`，就不会误判当前状态

## 4. Phase 1：做实基础设施

### 4.1 目标

让 pass 架构从“形式现代”变成“真实可用”。

### 4.2 必做模块

#### `src/analysis/analysis_manager.*`

要做到：

- 真的缓存分析结果
- 真的按 key 失效
- 支持 function-scope 生命周期

#### `src/opt/pipeline.cpp`

要做到：

- 不再每个 pass 新建 `AnalysisManager`
- 同一个 function pipeline 共用分析上下文

#### `src/analysis/`

第一批只做稳：

- `CFG`
- `DominatorTree`
- `LoopInfo`
- `UseCount`
- `Alias`（SysY 特化的轻量 no-alias 规则）

### 4.3 暂不做

- `MemorySSA`
- 重量级 `DependenceAnalysis`
- `BlockFrequency`
- `CostModel`

这些不是没价值，而是要等基本层稳了再上。

### 4.4 验证门槛

- `cmake --build build`
- 基础 O0/O1 功能测试全过
- 新增针对 analysis invalidation 的单测

## 5. Phase 2：做稳 CF-SSA 主线

### 5.1 目标

把“当前很多局部修补式优化”收敛到稳定 SSA/CFG 主线。

### 5.2 必做 pass 优先级

1. `Mem2Reg`
2. `Phi simplification`
3. `Dead phi elim`
4. `Copy propagation`
5. `Constant fold`
6. `Reassociate`
7. `GVN`
8. `DCE / ADCE`
9. `SimplifyCFG`

### 5.3 对当前实现的要求

- `Mem2Reg` 必须不再依赖过窄的 loop/header 形状假设
- `SimplifyCFG` 不能再是占位
- `GVN` 不能仅靠过于脆弱的块序/哈希近似
- 所有这些 pass 都要在 verifier 下闭环

### 5.4 受益样例

- `03_sort`
- `shuffle`
- `knapsack_naive`
- 以及所有会因 SSA/CFG 收敛让后续 loop pass 更容易工作的样例

## 6. Phase 3：建立 loop canonical 入口

### 6.1 目标

后续 loop 优化不再直接写在“原始 HIR 块序假设”上，而是建立一套稳定 loop 入口。

### 6.2 关键能力

1. `RaiseToFor` 或等价 loop canonical descriptor
2. preheader 识别/构造
3. 单 latch / 单 exit / exact-trip / forward-guard 规范化
4. loop-local effect summary

### 6.3 为什么这一步重要

旧方案已经证明：

- 没有规范化 loop 入口，后续每个优化都在重复识别同一种 guard / phi / latch 结构
- 有了稳定 loop 入口，地址递推、zero-fill、LICM、LSR、展开都会更可靠

### 6.4 暂不做

- 完整独立 `Affine` dialect
- 完整独立 `SCF` dialect

先把 loop canonical 入口做成 analysis + rewrite 能力即可。

## 7. Phase 4：闭合高收益 loop/memory 优化链

### 7.1 目标

集中解决当前最影响分数的矩阵、地址递推、填充、RMW、helper 表构建问题。

### 7.2 第一批必须优先做的 pass

1. read-only array param base promotion
2. linear GEP / layered address recurrence
3. zero-fill / fixed-trip fill / dynamic fill idiom
4. local const table staticization
5. helper inline（窄范围）
6. narrow LICM
7. narrow LSR
8. same-bound simple loop fusion
9. loop-local RMW accumulator promotion

### 7.3 这是当前真正的主战场

重点 benchmark 家族：

- `01_mm`
- `matmul`
- `transpose`
- `sl`
- `h-5`
- `many_mat_cal`

### 7.4 实施原则

- 每个优化先以**最窄、可证明、可回归**的版本进入
- 能用 loop descriptor 判断的，绝不按源码名字判断
- 每做完一刀，都要留 asm 证据和 quick score 证据

## 8. Phase 5：闭合 A53 machine/backend 主线

### 8.1 目标

把后端从“能出汇编”升级到“能持续做 A53 感知优化”。

### 8.2 推荐子阶段

#### 5A. 真正的 Machine IR 边界

- HIR/CF-SSA 与 machine 层职责分开
- backend 不再混用文本级与 pseudo-SSA 级逻辑

#### 5B. 指令选择与寻址模式

优先做：

- `madd/msub`
- `adrp + add` / 全局地址物化
- scaled / post-index / pre-index addressing
- pair `ldp/stp`

#### 5C. 寄存器分配

目标不是一下子做最复杂的图着色，而是：

- 先有真正 machine 层 live range
- 先做稳定线性扫描
- 再决定是否需要图着色 / split / spill heuristic 扩展

#### 5D. 分支与调度

优先做：

- machine if-conversion
- `csel / csinc / cset`
- `tbz / tbnz`
- post-RA schedule（A53 感知）
- block layout

### 8.3 为什么这一步不能再拖

旧证据已经反复说明：

- 只在 IR 层做优化，最终很容易卡在 A53 后端质量上
- `conv2d / fft / crc / crypto / h-1` 这类家族最终都要吃 backend 质量

## 9. Phase 6：受控高级能力

### 9.1 可以做的增强项

1. `bit idiom`
2. `rotate idiom`
3. `magic div/rem`
4. 窄范围 tail recursion elimination
5. 窄范围 NEON vectorization（`int32/float32`）

### 9.2 启用前提

- 默认 O1 路径已经稳定
- 相关 benchmark 有明确收益
- 不会破坏当前已经领先的家族

### 9.3 暂不建议投入的内容

- 全量 polyhedral
- 自动并行化
- 自制 SMT
- 复杂 prefetch 系统

## 10. Phase 7：长期验证制度

### 10.1 功能验证

每个阶段至少跑：

```bash
rtk cmake --build build
rtk python3 tests/run_cases.py ../测试样例/functional/functional/*.sy --compiler-arg -O0
rtk python3 tests/run_cases.py ../测试样例/functional/functional/*.sy --compiler-arg -O1
rtk python3 tests/run_cases.py ../测试样例/functional/h_functional/*.sy --compiler-arg -O1
```

### 10.2 性能验证

区分两类：

1. `quick`
   - 只跑当前热点家族
2. `latest baseline`
   - 固定 O2/O3 基准，不频繁重刷

### 10.3 证据形式

每轮保留：

- `scoreboard.md`
- `summary.json`
- `ours/o2/o3` 汇编快照
- 热点差距摘要

## 11. 当前就应该明确延期的内容

为了避免再次发散，以下内容建议现在就标成“延期主题”：

1. 完整 6 层 Dialect 全实现
2. 全量 `Affine` / `SCF` lowering 体系
3. 自动并行化主线
4. 复杂 PGO / instrumentation
5. 大而全的 machine pass 菜单

## 12. 当前最合理的执行顺序

如果现在继续开发，我建议的真实顺序是：

1. 修正文档与真实状态
2. 做实 analysis / pipeline / verifier
3. 收敛 SSA / CFG 主线
4. 建 loop canonical 入口
5. 主攻矩阵/地址递推/填充类热点
6. 闭合 A53 machine/backend
7. 最后再扩大到 bit/rotate/divrem/vector 的高级增强项

## 13. 最后结论

> 当前项目不缺“终极架构想法”，缺的是“把高价值优化按正确层次和顺序落成稳定主线”的执行规范。

这份路线的核心就是做三件事：

1. 把架构收窄到当前能真正维护的规模
2. 把优化优先级对齐到旧证据反复证明的热点
3. 把每一步都放进可验证、可回归、可接力的工程节奏里
