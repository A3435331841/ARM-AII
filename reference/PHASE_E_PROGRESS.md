# Phase E 进度文档

**更新时间**: 2026-05-14
**阶段目标**: 在已完成的 Phase D 保守 loop/scalar 入口之上，继续扩大当前 HIR O1 管线能稳定识别和消费的线性循环形态，把更一般的归纳变量入口逐步接到真实可工作的地址递推与后续循环优化上。

---

## 1. 阶段边界

Phase E 对应从“已经有一层可工作的 loop/scalar 入口优化”继续推进到“让这层优化开始覆盖更一般但仍可严格验证的线性归纳变量家族”的阶段。

当前代码仍主要在 HIR 层做 O1，因此本阶段的策略不是直接跳到完整 loop canonicalization framework，而是采用以下增量路线：

1. 先把当前已验证的地址递推入口从零基线性遍历扩到更一般但仍然简单的 induction family。
2. 再把这些更一般的线性循环形态接回 narrow LICM / LSR 组合，让 pass 之间的协同开始增强。
3. 每推进一块都必须先补结构与运行回归，避免 D5 那类“边界放宽后才暴露正确性漏洞”的问题重演。

---

## 2. 已完成

| 子阶段 | 状态 | 内容 |
|--------|------|------|
| E1: Non-Zero Start Linear Walks | 完成 | 已支持常量非零起始、`+1` 步长的线性数组遍历地址递推 |
| E2: Constant Positive-Step Linear Walks | 完成 | 已支持常量起始、显式正常量步长的线性数组遍历地址递推 |
| E3: Invariant GEP Hoist And LSR Resweep | 完成 | 已支持把 loop body 内纯不变 row-base `GEP` 外提，并在同一轮 O1 中继续完成线性地址递推 |
| E4: Forward Loop Guard Canonicalization | 完成 | 已支持把一小族等价前向常量上界 loop guard 统一接到 zero-fill 与线性地址递推入口 |
| E5: Multi-Address Linear Recurrences | 完成 | 已支持让同一 induction 驱动的多个独立线性地址流在同一轮 O1 中一起转成地址 `Phi` 递推 |
| E6: Layered Address Recurrences | 完成 | 已支持让已识别地址流再喂给一层依赖型 `GEP(parent_candidate, invariant_offset)` 地址递推 |

---

## 3. 本轮计划与结果

### E1: Non-Zero Start Linear Walks

目标：把 D5 里被审计收窄到零基起始值的地址递推入口，重新安全扩回一类明确受支持的非零起始线性遍历。

状态：已完成。

结果：`reduceLinearLoopGeps` 现在不再要求初始索引必须为 `0`。只要：

- 初始索引来自显式整型常量
- 回边更新仍是 `+1`
- loop body 仍满足当前单地址、单递推、纯线性访问形态

就会先在 preheader 构造正确的起始地址，再把 body 中每轮 `GEP(base, i)` 重建改成地址 `Phi` + 增量 `GEP`。

新增验证：

- `test_nonzero_start_linear_gep_is_strength_reduced_into_address_phi`
- 既有 runtime regression `test_linear_gep_strength_reduction_preserves_nonzero_loop_start`

### E2: Constant Positive-Step Linear Walks

目标：在 E1 的基础上，继续把线性地址递推从“固定 `+1`”扩到“固定正常量步长”。

状态：已完成。

结果：当前 `reduceLinearLoopGeps` 现在还能识别：

- 初始索引来自显式整型常量
- 回边更新是 `next = current + const_step`
- `const_step` 是 loop body 中显式 materialize 的正常量
- 访问形状仍是当前已验证的单 `GEP(base, current)` 线性遍历

并把地址递推同步扩成：

- header：地址 `Phi`
- latch：`GEP(addr_phi, const_step)`

新增验证：

- `test_constant_step_linear_gep_is_strength_reduced_into_address_phi`
- `test_linear_gep_strength_reduction_preserves_constant_step_loop`

### E3: Invariant GEP Hoist And LSR Resweep

目标：让当前 narrow LICM 与线性地址递推真正协同，覆盖 loop body 里先重建 invariant row-base、再做 element walk 的常见入口。

状态：已完成。

结果：当前 O1 现在可以在同一轮里完成以下组合：

- 先把 loop body 内纯不变 `GEP(base, invariant)` 外提到 preheader
- 再对 hoist 后可见的线性 element 访问重跑一次 `reduceLinearLoopGeps`
- 最终把 body 里的 `GEP(row_base, i)` 重建改成 header 地址 `Phi` + latch 增量地址更新

本轮还顺手修正了两个协同边界问题：

- `hoistSimpleLoopInvariantComputations` 现在不会把依赖未定义寄存器的指令误判成 invariant
- `reduceLinearLoopGeps` 现在识别步长常量时会查定义点，不再要求步长常量一定是在 loop body 内物化

新增验证：

- `test_invariant_row_base_gep_is_hoisted_and_then_strength_reduced`

### E4: Forward Loop Guard Canonicalization

目标：把当前仍依赖固定 compare spelling 的 zero-fill / linear-walk 入口，再安全扩到一小族等价前向常量上界 guard，而不是继续让每个 pass 各自硬编码一种比较形态。

状态：已完成。

结果：当前 `pass_manager.cpp` 中新增了一层共享的 narrow forward-loop-guard matcher，会从 header 里真正喂给 `CondBr` 的 compare 反推出：

- 哪个 `Phi` 才是实际 induction `Phi`
- preheader incoming / body backedge incoming
- body / exit label
- 归一化后的 exclusive upper bound

当前已支持并统一消费的 guard family：

- `i < C`
- `i <= C`
- `C > i`
- `C >= i`

在这层 canonical guard 之上：

- `recognizeZeroFillLoops` 不再只认固定 `i < bound` 形态，`<=` 的零填充循环也能继续折叠到 `MemZero` / `memset`
- `reduceLinearLoopGeps` 不再盲目拿 header 里的第一个 `Phi` 当 induction，而是跟着 compare 真正使用的 `Phi` 走，因此在 header 里有多个 `Phi`、且 guard 写成 commuted 形式时，也还能继续完成地址 `Phi` 递推

新增验证：

- `test_zero_fill_loop_with_inclusive_bound_avoids_element_by_element_stores`
- `test_commuted_compare_linear_gep_is_strength_reduced_into_address_phi`
- `test_commuted_compare_linear_gep_strength_reduction_preserves_runtime`

### E5: Multi-Address Linear Recurrences

目标：把当前已能识别的单地址线性递推，再安全扩到“同一 induction、同一步长、多个独立 `GEP(base_k, induction)` 地址流并行前进”的常见 loop 形态。

状态：已完成。

结果：当前 `reduceLinearLoopGeps` 不再因为 loop body 中出现第二个线性 `GEP(base_k, induction)` 就整轮放弃，而是会在当前保守边界内收集多个独立 candidate，并对每个 candidate 分别构造：

- preheader 起始地址
- header 地址 `Phi`
- latch 递推 `GEP(addr_phi_k, step)`

当前支持的多地址递推边界：

- 所有地址流共享同一个 induction 和同一个已识别步长
- 每个地址流仍是独立的 `GEP(base_k, induction)` 形态
- base 仍要求在 preheader 可见
- 当前不尝试处理 candidate 之间相互依赖的 layered recurrence

本轮还暴露并修正了一个隐藏的 codegen 正确性问题：

- 多地址递推在 HIR 侧重写后，会新增更多 pointer-like `Phi -> Copy` 传递
- 原有 codegen 的 `Copy` 路径会把这些 pointer-like 值按 32 位普通整型搬运，导致地址高位被截断
- 现在 `lir/codegen.cpp` 已补一层 pointer-like vreg 识别，使这类 `Copy` 改走 64 位 load/store 路径

新增验证：

- `test_multi_address_linear_geps_are_strength_reduced_into_address_phis`
- `test_multi_address_linear_gep_strength_reduction_preserves_runtime`

### E6: Layered Address Recurrences

目标：把 E5 仍然排除在外的“candidate 之间存在依赖关系”的地址组合，先保守接住最窄的一层，让 row-base / column-offset 这类 layered recurrence 也能在同一轮 O1 中转成 carried address。

状态：已完成。

结果：当前 `reduceLinearLoopGeps` 现在不仅能收集多个独立 root candidate：

- `GEP(preheader_base, induction)`

还可以继续按 body 顺序接住一小类依赖型 candidate：

- `GEP(parent_candidate, invariant_offset)`

其中：

- `parent_candidate` 必须已经是当前轮已支持的 carried address candidate
- `invariant_offset` 必须在 preheader 可见
- loop 仍要求共享同一个已识别 induction 和同一个正常量步长

在这层 broaden 后，每个 dependent candidate 也会分别获得：

- preheader 起始地址
- header 地址 `Phi`
- latch 增量 `GEP(addr_phi, step)`

当前支持的 layered recurrence 边界：

- 允许小型按 body 顺序展开的 dependency chain
- parent 必须是当前轮已支持 candidate
- offset 只允许 preheader-visible invariant
- 当前仍不处理更一般的 candidate DAG、动态 offset、或不同层之间步长不一致的情况

新增验证：

- `test_layered_linear_geps_are_strength_reduced_into_address_phis`
- `test_layered_linear_gep_strength_reduction_preserves_runtime`

---

## 4. Phase E Audit

支持的内容：

- 常量起始值、正常量步长的线性地址递推
- 一小族共享前向常量上界 guard：`i < C`、`i <= C`、`C > i`、`C >= i`
- compare 真正使用的 induction `Phi` 归一识别，而不是盲目依赖 header 第一个 `Phi`
- 纯不变 row-base `GEP` 的 preheader hoist 与同轮 recurrence resweep
- 多个独立 `GEP(base_k, induction)` 地址流并行递推
- 一小类 dependent `GEP(parent_candidate, invariant_offset)` layered recurrence

明确仍不支持的内容：

- `!=`、反向 loop、branch inversion、动态/符号边界等更一般 guard canonicalization
- 负步长、零步长、或更复杂 induction update 规范化
- 更一般 candidate DAG、动态 offset、不同层不同步长的 dependent recurrence
- 更一般 invariant pointer-expression family 与 generalized LICM / LSR framework
- MIR 级 loop framework、vectorize、tile、parallel 等更高层路线

审计结论：

- 从 Phase E 的实际目标看，“把已有 loop/scalar 入口从零基 `i += 1` 的狭窄形态，逐步扩到一族真实可工作的线性 induction / address recurrence family，并开始让 guard canonicalization、narrow LICM 与地址递推发生协同”的目标已经达到。
- 当前 `Phase E` 已经正好完成 6 个有实质内容的子阶段，继续把同类内容往 `E7` 之后硬拆，会开始稀释阶段边界，不符合当前项目的推进节奏。
- 因此建议将 `Phase E` 视为**完成**，下一轮提升应切换到新的大阶段，优先扩大“哪些 loop guard / loop shape 能进入这套已成型的 loop/scalar 优化入口”。

---

## 5. 当前真实进度

当前项目的优化演进应表述为：

1. `Phase C` 已完成：first-class `Phi`、loop-aware scalar Mem2Reg、multi-exit / multi-latch 基础都已落地。
2. `Phase D` 已完成：SSA cleanup、CFG cleanup、zero-fill idiom、narrow invariant hoist、narrow LSR、narrow LICM 都已落地并经过审计。
3. `Phase E` 已完成并经过阶段审计：
   - `E1`：常量非零起始值线性遍历
   - `E2`：显式正常量步长线性遍历
   - `E3`：不变 row-base 地址外提 + LSR 同轮重跑协同
   - `E4`：前向常量上界 loop guard 共享归一化
   - `E5`：同一 induction 下多个独立线性地址流并行递推
   - `E6`：一小类 dependent layered address recurrence
4. 当前实际位置已经从“只有零基 `i += 1` 的地址递推入口”推进到“已能覆盖一小族常量起始值/常量步长线性递推，支持 invariant row-base + element walk 协同，把一小族等价前向常量上界 compare 统一接入 zero-fill / LSR 入口，并处理同一 induction 下多个独立地址流以及一小类 dependent layered address stream 一起递推”，但仍未进入更一般的 `!=` / 反向 loop / 动态边界 compare canonicalization、broader pure invariant motion、或 generalized loop canonicalization。

当前 fresh 顺序验证为：

- `rtk proxy bash -lc 'cd compiler && cmake --build build'` -> `[100%] Built target compiler`
- `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_harness.py'` -> `Ran 1 test ... OK`
- `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py'` -> `Ran 76 tests in 344.923s ... OK`
- `rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/functional/26_while_test1.sy --compiler-arg -O1 --max-failures 1'` -> `summary: 1/1 passed`

本轮过程中还确认了一个非实现问题：

- 如果并行执行 `cmake --build build` 与依赖 `compiler/build/compiler` 的 Python 测试，WSL/Windows 文件系统上会出现 `OSError: [Errno 26] Text file busy`。
- 这是验证方式冲突，不是代码回归；因此 Phase E 的 fresh 结论以顺序验证结果为准。

---

## 6. 当前支持边界

当前已支持的线性地址递推 family：

- 显式整型常量起始值
- 显式正常量步长
- 一小族共享前向常量上界 guard：`i < C`、`i <= C`、`C > i`、`C >= i`
- 回边更新是单一 `Add`
- compare 驱动的真实 induction `Phi` 不必恰好是 header 中的第一个 `Phi`
- body 中可以有多个共享同一 induction 的独立线性 `GEP(base_k, induction)`
- body 中还可以有一小类依赖已支持 candidate 的 `GEP(parent_candidate, invariant_offset)`
- base 仍要求是当前可验证的单来源基址
- 对一类二维入口，允许 body 里先构造纯不变 `GEP(base, invariant)`，再做线性 `GEP(row_base, induction)`，并在同一轮 O1 中完成 hoist + recurrence rewrite

当前仍未支持的内容：

- 负步长或零步长
- 更一般的归纳变量规范化，如 `i = i - c`、`i = c + i` 之外更复杂更新
- `!=`、反向 loop、branch inversion、动态/符号边界等更一般 compare 归一化
- 更一般的 candidate 依赖图，例如动态 offset、多层不同步长、或更复杂 row-base / column-base 组合
- 更一般的 invariant pointer-expression family，不仅限于当前纯 `GEP(base, invariant)` 形状
- generalized loop canonicalization / MIR loop framework

---

## 7. 待推进

| 优先级 | 项目 | 说明 |
|--------|------|------|
| P1 | Phase F 启动 | 把下一大阶段切到更一般 forward-loop canonicalization 与 loop 入口规范化 |
| P1 | F1: Forward `!=` Guard Canonicalization | 让 `i != C` / `C != i` 一类 exact-trip 前向循环接入 zero-fill / LSR 入口 |
| P1 | F2: Branch-Inverted Forward Guard Canonicalization | 让 body/exit 位于 condbr 相反边的前向循环也能统一接进入口 |
| P1 | Broader pure invariant motion | 在保守语义前提下扩大纯地址/纯标量 hoist 能力 |
| P2 | 更强 loop canonicalization | 为后续更一般的 loop pass 提供统一入口 |
| P2 | 面向性能样例的热点对齐 | 把后续阶段目标和 01_mm / conv2d / fft 等热点样例更直接对齐 |

---

## 8. 当前风险

- 当前 loop/scalar 优化仍主要在 HIR 层完成，继续扩展时 pass 之间的相互作用会越来越明显。
- 当前 E4 虽已把一小族前向常量上界 compare 统一接进入口，但 compare canonicalization 仍然只覆盖非常保守的子集；如果继续放宽到 `!=`、反向 loop 或动态边界而不先补回归，仍可能再次引入正确性问题。
- 当前 E6 虽已支持一小类 layered pointer recurrence，但 candidate 依赖仍然只覆盖非常窄的 `GEP(parent_candidate, invariant_offset)` 形态；如果继续放宽到更一般的 candidate DAG 或动态 offset 而不先补结构回归，仍可能再次引入正确性问题。
