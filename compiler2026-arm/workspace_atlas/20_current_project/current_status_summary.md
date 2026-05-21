# 当前状态总结

**日期：** 2026-05-18

## 总体结论

当前 `compiler2026-arm` 已完成修订路线里的 `Phase 0` 到 `Phase 7` 最小闭环，并已把 `Phase C / Phase D` 的**安全子集**重新接回默认 `-O1` 主线。

这意味着：

- 六层薄骨架已经跑通
- 默认 `-O1` 主线已经具备持续演进能力
- 后端最小闭环已经形成
- 长期验证制度已经形成
- 项目已经从“搭架构阶段”进入“热点性能攻坚阶段”

当前真正限制效果的，不再是基础设施缺失，而是：

- `runtime stride / row-base / address recurrence`
- `loop-local RMW`
- 更强的 backend addressing / register / scheduling 能力

## 修订路线完成情况

| 阶段 | 状态 | 说明 |
|---|---|---|
| Phase 0 | 已完成 | 文档、实现、目录口径已基本对齐 |
| Phase 1 | 已完成 | `AnalysisManager`、pipeline、基础 verifier 已落地 |
| Phase 2 | 已完成 | CF-SSA 主线稳定可跑 |
| Phase 3 | 已完成 | loop canonical descriptor 已建立 |
| Phase 4 | 已完成 | 第一批高收益 loop/memory 优化链已形成 |
| Phase 5 | 已完成 | backend 最小闭环已形成 |
| Phase 6 | 已完成 | 受控高级能力已有落地与专项测试 |
| Phase 7 | 已完成 | benchmark artifact / scoreboard / asm snapshot 产物链已建立 |

## 当前主线能力

### 默认 `-O1`

当前默认 `-O1` 主线已接入 34 个 pass。详见：

- `src/opt/pipeline.cpp`
- `workspace_atlas/20_current_project/pass_inventory.md`

### 已稳定落地的关键块

#### 结构与基础设施

- `AnalysisManager` function-scope cache + invalidate
- `IRVerifier`
- six-layer thin-skeleton
- `compiler_internal_tests`
- `compiler_additional_pass_tests`

#### Phase 4 主线能力

- `zero-fill -> MemZero`
- `strict adjacent same-bound loop fusion` 的 trace / 检测
- `local const table staticization`
- `read-only array param base promotion`
- `tiny helper inline`
- `narrow LICM`
- `loop-local RMW` 的可观测收敛
- `fixed-trip fill` 的可观测收敛

#### Phase C / D 当前状态

- `AddressRecurrencePass`
  当前为**窄实现 + 真实重写**：只覆盖单 `int` 数组参数、最内层 counted loop、body-only runtime-stride 访问
- `RMWPromotionPass`
  当前为**窄实现 + 真实重写**：只覆盖单地址、单 body counted loop 的 accumulator promotion
- `GVNPass`
  当前为**保守挂接**：仍接在默认 `-O1`，但实现为 no-op，等待更可靠的值编号版本
- `GEPOptimizePass`
  当前为**安全子集**：保留 Phase 4 trace 与 `zero-fill -> MemZero`，危险的 GEP 形状改写与真 loop fusion 没有重新放开

#### Phase E 当前状态

- `LoopUnrollPass`
  当前为**窄实现 + 真实重写**：只覆盖 `exact_trip_count <= 16`、单块 counted loop、无 barrier、无复杂内存 payload 的完全展开
- `LoopIdiomPass`
  当前为**安全子集扩展**：支持常量边界零填充、最窄形状的运行时边界零填充 → `MemZero`，以及最窄形状的运行时边界拷贝 → `MemCopy`
- `LoopInterchangePass`
  当前为**窄实现 + 真实 CFG 重写**：只覆盖 5-block outer / 2-block inner 的 perfect nest counted loop，并要求 body 无 scalar carry、array-style 访问
- `LoopTilingPass`
  当前仍未落地；Phase E 里真正面向 `sl/transpose/matmul` 缓存层面的重优化仍然缺这一块

#### Phase F 当前状态

- `DependenceAnalysis`
  当前为**基础实现**：基于 `Loop -> Affine` metadata 输出基本 dependence edge，已接入 `--six-layer-demo --verbose`
- `IfConversionPass`
  当前为**基础实现**：支持最窄合法 if-else diamond 的 `Store/Ret` → `Select`，后端可生成 `csel/fcsel`
- `SimplifyCFGPass`
  当前为**基础实现**：支持空块删除、单前驱块合并、不可达块删除
- `JumpThreadingPass`
  当前为**窄实现**：支持前驱常量传播到后继最窄合法条件分支
- `AffineTiling / AffineVectorize`
  当前仍未落地；它们属于 Phase F 之后的更强 affine 增强，而不是当前基础版完成标准的一部分
- `--six-layer-demo`
  当前已通过 `functional 100/100` 与 `h_functional 40/40`，其中 `23_json.sy` / `29_long_line.sy` 需要放宽 compile timeout 单独验证

#### Phase 5 后端能力

- `madd/msub` integer fusion
- `ldp/stp` 合并
- `%2` compare-chain -> `tbz/tbnz`
- codegen-level immediate/scaled addressing

#### Phase 6 高级能力

- `bit idiom`
- `magic div/rem`
- tail-call 相关最小可用能力

#### Phase 7 产物链

- `summary.json`
- `scoreboard.csv`
- `scoreboard.md`
- `asm/{ours,o2,o3}` 快照输出
- benchmark 输出目录契约

## 与理想方案的差距

当前最大的差距不是 pass 数量，而是**高收益主线还没打穿**：

1. `runtime stride / row-base / address recurrence`
2. `loop-local RMW accumulator`
3. 更深的 fill/fusion 与地址递推协同
4. backend 的真正 machine-level 强化

### 当前最关键的性能缺口

#### 1. Runtime Stride / Row-Base / Address Recurrence

这是当前最大的缺口。

现状：

- `a[i*n+j]` 这种热点地址形状，已经从“完全识别不到”
- 推进到了“能被 affine 识别看见”
- 但还没推进到“真正 rewrite 成 row-base + address recurrence”

也就是说：

- 识别已经有了
- 最窄合法形状的真实重写已经落地
- 但大多数热点地址形状仍未覆盖

#### 2. Loop-local RMW 还不够强

目前：

- 最窄合法形状的真实 `RMWPromotionPass` 已落地
- 但大多数热点循环仍未命中，离“系统性 accumulator promotion”还有距离

#### 3. Backend 还只是最小闭环

当前还差：

- 真正 machine-level regalloc
- post-RA scheduler
- block layout
- prefetch
- alignment
- 更完整的 address mode / pair memory optimization

## 为什么参考方案效果更好

参考实现真正拉开差距的，不是“小 pass 更多”，而是打通了这条链：

1. `LoopDescriptor / SCEV-lite`
2. `runtime stride affine address recurrence`
3. `loop-local RMW accumulator`
4. `fill idiom + strict loop fusion`
5. `direct memory / immediate offset / madd-msub`
6. 更强的 backend 细节

当前我们已经完成：

- 骨架
- 主线
- 高级能力
- 验证制度

但还没有完成：

- `runtime stride -> row-base -> address recurrence` 这条最关键性能改写链

这就是为什么：

- `matmul1`
- `transpose0`
- `sl1`

这些热点仍然差很多。

## 当前实际效果

最近一轮 quick bench 的热点结果大致是：

| Case | Ours | O2 | O3 | 结论 |
|---|---:|---:|---:|---|
| `01_mm1` | ~52.5s | ~5.6s | ~5.0s | 仍严重落后 |
| `matmul1` | ~43.7s | ~13.7s | ~14.4s | 仍明显落后 |
| `transpose0` | ~14.8s | ~1.35s | ~0.87s | 较前一轮略有改善，但仍严重落后 |
| `sl1` | ~30.9s | ~2.5s | ~2.2s | 较前一轮略有改善，但仍是重灾区 |

结论：

- 功能正确性与结构稳定性已经很好
- 中小规模优化已经不少
- 热点性能仍被地址重建、栈流量、行基址处理、访存形状拖住

## 已经开始往正确方向推进的证据

### Runtime stride 已经不是 0 识别

之前：

- `sum(a[i*n+j])`
- 在 six-layer 里 `AffineFunctionView(sum) accesses=0`

现在：

- 已经推进到 `AffineFunctionView(sum) accesses=1`

这说明：

- runtime-stride 这类热点地址已经进入系统视野
- 不是完全黑箱了
- 下一步差的是 rewrite，不是识别入口

### Fill 路线也有推进，但帮助还不够大

已经稳定做出：

- `constant-bound zero-fill -> memset`

但 quick bench 已表明：

- 这条优化对热点帮助还不够大
- 下一步仍然必须回到 `runtime stride / row-base / address recurrence`

## 当前验证状态

当前完整验证链是通的：

### 内部测试

- `compiler_internal_tests`
- `compiler_additional_pass_tests`

### six-layer 测试

- `test_six_layer*.py`

### 分阶段专项测试

- `test_phase4_*.py`
- `test_phase5_backend_*.py`
- `test_phase6_advanced.py`
- `test_phase7_verification.py`

### 热点导向测试

- `test_phase8_fill_idiom.py`

这些目前都保持稳定通过；`test_phase4_loop_fusion.py` 仍只保留 trace 级验证，不代表真 loop fusion 变换已经重新放开。

## 后续应该怎么做

接下来最正确的方向，不是继续优先堆“安全小 pass”，而是：

1. `runtime stride affine recurrence`
2. `row-base hoist`
3. `address recurrence rewrite`
4. `loop-local RMW` 强化
5. backend 继续吃更干净的地址形状

### 建议执行顺序

#### 第一优先级

- 继续把 `a[i*n+j]` 这条从“识别”推进到“重写”
- 让 `pre/post` 地址访问形状真正变化
- 让 six-layer / 主线都能看到地址收敛

#### 第二优先级

- 把 `loop-local RMW accumulator` 做得更强
- 减少 inner loop 的 load/store 往返

#### 第三优先级

- 再把 cleaner IR 形状继续喂给 backend
- 让 `madd/msub`
- immediate/scaled addressing
- `ldp/stp`
- 更容易命中

## 一句话总结

当前项目已经不是“架构没搭好”的阶段了。

最准确的状态是：

> 系统已经稳定、主线已经能跑、pass 也已经很多。现在真正决定最终效果的，是把 `runtime stride / row-base / address recurrence` 这条热点主线彻底打穿。
