# Phase D 进度文档

**更新时间**: 2026-05-14
**阶段目标**: 在已完成的 Phase C SSA/Mem2Reg 基础上，把 O1 路径推进到更干净、更适合后续循环/标量优化的 HIR 形态，并先落地一批保守但真实生效的 loop/scalar 入口优化。

---

## 1. 阶段边界

Phase D 对应从“已经能构造和保留 first-class `Phi`”继续推进到“让这些 SSA/loop 基础真正开始服务更高层循环优化”的阶段。当前代码仍主要在 HIR 层做 O1，因此本阶段的策略不是直接跳到完整 MIR loop framework，而是采用以下增量路线：

1. 先清理更一般的 SSA 噪声和 CFG 噪声。
2. 再把更干净的 loop 形态接到真正有收益的 idiom/hoist/strength-reduction 上。
3. 最后用一个保守 LICM 入口完成这一大阶段，并对整个 D 阶段做一次完整性审计。

---

## 2. 已完成

| 子阶段 | 状态 | 内容 |
|--------|------|------|
| D1: SSA Simplification And Cleanup | 完成 | 已支持更一般的 trivial-phi simplification、transitive replacement、dead phi/copy cleanup |
| D2: CFG Simplification And Phi-Aware Branch Cleanup | 完成 | 已支持不可达块裁剪后的空 `Br` 中转块坍缩，并规避对 loop header/latch 的误伤 |
| D3: Loop Simplification And Loop Idiom Entry | 完成 | 已支持 loop-side trampoline collapse，以及最窄 zero-fill loop -> `MemZero` / `memset` 识别 |
| D4: Loop-Invariant Hoisting | 完成 | 已支持把 loop body 里的 invariant `GlobalAddr` 外提到 preheader |
| D5: Loop Strength Reduction Entry | 完成 | 已支持最窄零基线性数组遍历的地址 `Phi` + 增量 `GEP` 递推 |
| D6: LICM Entry | 完成 | 已支持把 loop body 里的简单纯标量 invariant 表达式外提到 preheader |

---

## 3. 本轮计划与结果

### D1: SSA Simplification And Cleanup

目标：把 Phase C 完成后的 first-class `Phi` 输入进一步清理成更适合后续 pass 消费的 SSA 形态。

状态：已完成。

结果：`simplifyTrivialPhiNodes` 已支持更一般的 transitive replacement 与 phi-of-phi trivial fold；preview 与生产 O1 路径都能更早删掉 dead `Phi` / `Copy` 残留。

### D2: CFG Simplification And Phi-Aware Branch Cleanup

目标：在 SSA 噪声先收敛后，把常量分支折叠后的 pass-through block 进一步清掉，让 loop/scalar pass 看到更紧凑 CFG。

状态：已完成。

结果：O1 现在会在常量条件折叠、不可达块裁剪后继续坍缩空 `Br` 中转块；同时已显式避免误删 loop header/latch，旧的结构测试也已改成按 `label` / 语义断言，不再依赖 block 向量位置。

### D3: Loop Simplification And Loop Idiom Entry

目标：从一般 CFG 清理推进到真正的 loop 入口优化。

状态：已完成。

结果：loop 内只负责回跳的空 trampoline block 会被收掉；最窄的零填充循环现在能直接识别成 `MemZero` / `memset`，避免 element-by-element store。

### D4: Loop-Invariant Hoisting

目标：先做最窄但真实有收益的 loop invariant hoist。

状态：已完成。

结果：受支持 loop 形状里，body 中重复 materialize 的 `GlobalAddr` 会被外提到 preheader；零填充 idiom 识别也已适配这个 hoist 后形态。

### D5: Loop Strength Reduction Entry

目标：减少 loop body 中每轮从头重建的线性地址计算。

状态：已完成。

结果：对当前已验证形状，`GEP(base, i)` 会被改成地址 `Phi` + `GEP(addr, 1)` 递推。  
审计补充：在 D6 收口审计中发现，最初实现错误地默认了非零起始索引也可直接套用这一规则，导致运行级错误。该 pass 现已显式收窄到“初始索引明确为 `0`”的已验证形状，并新增 runtime regression 锁住边界。

### D6: LICM Entry

目标：完成 Phase D 的第一层真正 LICM。

状态：已完成。

结果：对受支持 reducible loop 形状，body 内简单纯标量表达式如果所有操作数都来自循环外，现已可被外提到 preheader。  
当前实现刻意只覆盖：

- `Copy`
- `Add`
- `Sub`
- `Mul`
- 整数比较 `IEq/INe/ILt/ILe/IGt/IGe`

并且只允许：

- 无内存访问
- 无副作用
- 无更一般的 alias / exception / speculative motion 语义问题

---

## 4. Phase D Audit

支持的内容：

- broader SSA cleanup：trivial `Phi` simplification、dead phi/copy cleanup
- broader CFG cleanup：不可达块裁剪、空中转块坍缩、loop-side trampoline collapse
- loop idiom entry：最窄 zero-fill -> `MemZero`
- narrow invariant hoisting：body-local `GlobalAddr` preheader hoist
- narrow loop strength reduction：零基线性地址递推
- narrow LICM entry：简单纯标量 invariant 表达式 preheader hoist

明确仍不支持的内容：

- generalized loop canonicalization / full loop-simplify framework
- 非零起始或更一般 induction shape 的 LSR
- 包含内存读取、函数调用、浮点异常语义、或更复杂 side-effect 条件的一般 LICM
- generalized multi-value loop recurrence normalization
- MIR 级别的更强 GVN / SCCP / LICM / LSR 组合
- 真正面向性能样例的大规模循环变换，如 tile、vectorize、parallel

审计中发现并已修正的问题：

- D5 最初对非零起始索引的线性遍历做了错误 strength reduction，已通过收窄触发条件修正，并新增 `test_linear_gep_strength_reduction_preserves_nonzero_loop_start`。
- D6 首版与 D3 zero-fill idiom 组合时，会在 `MemZero` 识别后仍遍历已死 loop skeleton，导致 `runO1` 卡住；已通过把 unreachable CFG cleanup 放到 D6 hoist 前解决。
- 一个旧的 immediate-increment 汇编测试原先把“循环体不物化 `1`”写成了“整个函数都绝不能出现 `movz #1`”；在 D6 合法外提常量后，这个断言已被修正为只检查 loop body。

审计结论：

- 从 Phase D 的实际目标看，“让 Phase C 的 SSA/loop 基础开始转化成真实 loop/scalar 优化收益，并把这一层实现打磨到可以稳定作为后续阶段输入”的目标已经达到。
- 当前最该继续推进的已不再是继续把 Phase D 拆得更碎，而是进入下一大阶段，围绕更一般的 loop canonicalization、broader induction normalization、以及更贴近性能样例的高收益优化做更大块推进。
- 因此建议将 `Phase D` 视为**完成**。

---

## 5. 当前真实进度

当前项目的优化演进应表述为：

1. `Phase C` 已完成：first-class `Phi`、loop-aware scalar Mem2Reg、multi-exit / multi-latch 基础都已落地。
2. `Phase D` 已完成：基于这套 SSA/loop 基础，SSA cleanup、CFG cleanup、zero-fill idiom、narrow invariant hoist、narrow LSR、narrow LICM 都已落地并通过当前验证。
3. 当前实际位置已经不是“还在补 Mem2Reg 基础”或“只是在做零散 O1 peephole”，而是进入了“已有一层可工作的 loop/scalar 优化入口，但距离完整 MIR loop optimization framework 还有明显差距”的阶段。

当前 fresh 验证为：

- `rtk proxy bash -lc 'cd compiler && cmake --build build'` -> `[100%] Built target compiler`
- `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_harness.py'` -> `Ran 1 test ... OK`
- `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py'` -> `Ran 65 tests ... OK`
- `rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/functional/26_while_test1.sy --compiler-arg -O1 --max-failures 1'` -> `summary: 1/1 passed`

---

## 6. 待推进

| 优先级 | 项目 | 说明 |
|--------|------|------|
| P1 | Phase E 起步 | 规划并落地下一大阶段的高收益 loop/scalar 提升 |
| P1 | Broader induction normalization | 把当前只覆盖零基线性地址递推的 D5 扩到更一般起始值/步长形状 |
| P1 | Broader LICM | 在保守语义前提下覆盖更多纯计算、不变地址/比较/转换形态 |
| P2 | 更强 loop canonicalization | 为后续更一般的 loop pass 提供更统一入口 |
| P2 | 面向性能样例的优化优先级校准 | 把后续阶段目标和 01_mm / conv2d / fft 等热点样例对齐 |

---

## 7. 当前风险

- 当前 loop/scalar 优化仍主要在 HIR 层完成，缺少更成熟的 MIR loop framework，后续继续扩展时复杂度会明显上升。
- D5 与 D6 目前都依赖强保守触发条件；如果盲目放宽而不先补 canonicalization / loop info，容易再次引入正确性问题。
- 当前验证集已经能覆盖不少结构与运行边界，但距离真正覆盖性能样例中的复杂循环形状仍有差距，后续阶段需要更主动地补热点回归。
