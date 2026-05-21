# Phase F 进度文档

**更新时间**: 2026-05-14
**阶段目标**: 在已完成的 Phase E 线性 induction / address recurrence family 基础上，继续扩大哪些 forward-loop 入口可以被当前 HIR O1 管线稳定规范化并接入 zero-fill、LSR、LICM 这一层已成型的 loop/scalar 优化组合。

---

## 1. 阶段边界

Phase F 对应从“已经能消费一族保守但真实可工作的线性地址递推 loop 形态”继续推进到“让更多前向循环 guard / loop 入口被统一规范化后，也能进入这套优化入口”的阶段。

当前代码仍主要在 HIR 层做 O1，因此本阶段的策略不是直接跳到完整 generalized loop framework，而是采用以下增量路线：

1. 先扩大共享 forward-loop guard canonicalization 的可识别 family。
2. 再把这些新增 loop 入口统一喂给 zero-fill、LSR、LICM 这批已经存在的窄优化入口。
3. 最后用一轮阶段审计确认“入口规范化”与“地址递推/不变式外提”之间的真实协同边界。

---

## 2. 已完成与规划中的子阶段

| 子阶段 | 状态 | 内容 |
|--------|------|------|
| F1: Forward `!=` Guard Canonicalization | 完成 | 已支持把 exact-trip `i != C` / `C != i` 前向循环统一接入共享 guard matcher |
| F2: Branch-Inverted Forward Guard Canonicalization | 完成 | 已支持让 condbr true/false 边朝向不同，或被 `!cmp` 包装的等价前向循环统一接入共享 guard matcher |
| F3: Broader Invariant Bound Canonicalization | 完成 | 已支持让可折叠 constant-expression bound 与一小类 self-carried invariant-phi bound 进入共享 guard matcher |
| F4: Broader Pure Invariant Motion | 完成 | 已让 LICM hoist 出来的 invariant row-base 地址继续被 zero-fill 复用，而不只服务第二轮 LSR |
| F5: Phase F Audit And Hotspot Alignment | 完成 | 已用 fresh 功能回归、热点样例与修复记录完成阶段审计，并把下一大阶段切到热点导向低层 codegen 强化 |

---

## 3. 本轮计划与结果

### F1: Forward `!=` Guard Canonicalization

目标：把 Phase E4 仍然漏掉的一类 exact-trip 前向循环：

- `i != C`
- `C != i`

统一接入现有共享 forward-loop guard matcher，而不是继续让 downstream pass 各自写一份 `!=` 特判。

状态：已完成。

结果：`compiler/src/opt/pass_manager.cpp` 中的 `matchForwardLoopGuard` 现在除了原有的有序比较 family 之外，也会保守接受一类 exact-trip `!=` family，并继续把同一份规范化 guard 事实交给：

- `recognizeZeroFillLoops`
- `reduceLinearLoopGeps`

当前 `!=` 支持边界刻意保持保守，只接受：

- induction init 来自显式整型常量
- 回边更新是 `next = current + const_step`
- `const_step` 是显式正常量
- compare bound 是显式整型常量
- `init < bound`
- `(bound - init) % step == 0`

满足这些条件时，当前 O1 会把 `!=` family 归一化成与现有 consumer 兼容的同一份 guard 事实：

- 真正参与 compare 的 induction `Phi`
- preheader incoming / body backedge incoming
- body / exit label
- 规范化后的 exclusive upper bound

新增验证：

- `test_not_equal_guard_linear_gep_is_strength_reduced_into_address_phi`
- `test_not_equal_guard_strength_reduction_preserves_runtime`

### F2: Branch-Inverted Forward Guard Canonicalization

目标：把当前仍依赖“true-edge 进入 body”与“CondBr 直接消费比较结果”的共享 guard matcher，再安全扩到两类等价写法：

- direct branch-inverted header：`condbr cmp, exit, body`
- frontend-visible negated guard：`while (!(cmp))`

状态：已完成。

结果：`compiler/src/opt/pass_manager.cpp` 中的 `matchForwardLoopGuard` 现在会先做两层规范化，再把结果继续交给现有 zero-fill 与线性地址递推 consumer：

1. 先把 header 内部的整型 compare 统一归一成一份 `phi-vs-bound` 关系：
   - 支持常量在左或常量在右
   - 支持 `IEq / INe / ILt / ILe / IGt / IGe`
2. 再通过 matched induction `Phi` 的回边 incoming label，判断 `CondBr` 的哪一条边才是真正的 loop body edge，而不是再假设 true-edge 总是进入 body

此外还保守接住了一层前端常见包装：

- `IEq(inner_cmp, 0)` 解释为 `!inner_cmp`
- `INe(inner_cmp, 0)` 解释为对 compare truthiness 的保留包装

在这层规范化后，当前共享 matcher 能继续把以下 forward family 统一喂给 downstream pass：

- `i < C`
- `i <= C`
- `C > i`
- `C >= i`
- exact-trip `i != C`
- exact-trip `C != i`
- 上述家族的 branch-inverted `CondBr` 朝向
- 上述家族的一小层 `!cmp` 包装

新增验证：

- `test_branch_inverted_forward_guard_linear_gep_is_strength_reduced_into_address_phi`
- `test_negated_forward_guard_zero_fill_avoids_element_by_element_stores`
- `test_negated_forward_guard_strength_reduction_preserves_runtime`

### F3: Broader Invariant Bound Canonicalization

目标：把当前共享 guard matcher 仍然要求“header compare bound 必须是字面量常量”的入口，再安全扩到一层更真实的 invariant bound family，同时保持 downstream consumer 仍能拿到编译期常量 `exclusiveUpperBound`。

状态：已完成。

结果：`compiler/src/opt/pass_manager.cpp` 中原本的 `getConstIntImm` 已经从“只识别 literal `Add`”扩成一层窄递归整型常量求值器，会保守处理：

- `Copy(x)`，当 `x` 可折叠为整型常量
- literal `Add`
- binary `Add(lhs, rhs)`，当两侧都可折叠为整型常量
- unary / binary `Sub`
- `Mul(lhs, rhs)`，当两侧都可折叠为整型常量
- 一小类 invariant `Phi`：当所有非自引用 incoming 都折叠到同一个整型常量

这层 broaden 之后，共享 matcher 在以下位置都会复用同一份常量查询：

- compare bound 提取
- compare-to-zero wrapper 识别
- exact-trip `!=` 步长证明
- 正常量步长识别

因此当前 O1 现在不仅能识别 header compare 里直接 materialize 的字面量上界，还能继续吃住：

- preheader 常量复制后的 bound
- preheader 常量表达式折叠后的 bound
- Mem2Reg 后形成的 self-carried invariant bound `Phi`

同时 zero-fill 与线性地址递推 consumer 均未增加各自独立的 bound 特判，仍然复用同一份 `ForwardLoopGuardMatch`。

新增验证：

- `test_preheader_bound_copy_linear_gep_is_strength_reduced_into_address_phi`
- `test_invariant_bound_phi_linear_gep_is_strength_reduced_into_address_phi`
- `test_preheader_bound_expr_zero_fill_avoids_element_by_element_stores`
- `test_preheader_bound_expr_strength_reduction_preserves_runtime`

### F4: Broader Pure Invariant Motion

目标：把当前已经存在的 narrow LICM / invariant address motion 再推进一步，不是泛化成完整 LICM framework，而是让它和现有 zero-fill 入口真正形成双向协同，而不再只是“hoist 给第二轮 LSR 用”。

状态：已完成。

结果：`compiler/src/opt/pass_manager.cpp` 里的 `recognizeZeroFillLoops` 现在不再只接受“zero / one / base 全都仍写在 loop body 里”的最旧 spelling，而是保守放宽到以下 family：

- store value reg 可折叠为整型常量 `0`
- induction step helper 可折叠为整型常量 `1`
- 数据地址仍是 `GEP(loop_invariant_base, induction)`
- `loop_invariant_base` 可以已经在 preheader 中 materialize，包括 narrow LICM hoist 出来的 invariant row-base `GEP`

此外当前 O1 管线也已调整为：

1. 先跑一轮早期 zero-fill / LSR
2. prune 一次 dead CFG
3. 跑 narrow LICM
4. 再跑一轮 zero-fill
5. 再 prune 一次 dead CFG
6. 最后再跑 LSR resweep

这样 Phase E3 已经能 hoist 出来的 invariant row-base 地址，现在不再只会喂给第二轮线性地址递推，也能继续喂给 `MemZero` / `memset` 识别。

这次 broaden 仍保持边界保守：

- 没有引入更一般 multi-store memset grouping
- 没有放宽到非 4-byte element family
- 没有放宽到 runtime trip-count byte size
- 没有引入 generalized invariant address DAG matcher

新增验证：

- `test_invariant_row_base_zero_fill_avoids_element_by_element_stores`
- `test_invariant_row_base_zero_fill_preserves_runtime`

### F5: Phase F Audit And Hotspot Alignment

目标：不再继续往 Phase F 内塞新的 compare / invariant family，而是用 fresh 正确性回归、热点样例和真实修复记录，把这一整个大阶段的真实边界审计清楚，并明确下一大阶段的切换方向。

状态：已完成。

结果：本轮审计确认，Phase F 在功能正确性和热点收益两侧都已经完成了它应承担的“HIR loop-entry broadening + pass cooperation”职责。

本轮纳入 F5 审计的两类 fresh 正确性修复：

- `compiler/src/hir/hir_builder.cpp`
  - `buildBlock` 现在会在当前 block 已经拥有 terminator 后停止继续追加语句
  - 这修复了 `continue` / `break` / `return` 后死尾语句仍进入 HIR，继而污染后续 SSA 与 loop pass 的问题
- `compiler/src/opt/pass_manager.cpp`
  - loop-aware Mem2Reg 在重写 predecessor block 后，现在会同步把 successor `Phi` incoming 参数按别名替换重映射
  - 这修复了 `sortC` 一类场景中，predecessor 里的旧 `Load` 已删掉，但 successor `Phi` 仍残留旧寄存器的错误

围绕这两类修复，本轮 fresh 验证为：

- `rtk proxy bash -lc 'cd compiler && cmake --build build'` -> `[100%] Built target compiler`
- `rtk proxy bash -lc 'cd compiler && python3 -m unittest tests.test_o1_optimizations.O1OptimizationAsmTest.test_continue_discards_dead_tail_before_loop_recheck tests.test_o1_optimizations.O1OptimizationAsmTest.test_selection_sort_conditional_loop_carried_index_preserves_runtime'` -> `Ran 2 tests in 0.454s ... OK`
- `rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/h_functional/*.sy --compiler-arg -O1 --max-failures 25'` -> `summary: 40/40 passed`
- `rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/functional/*.sy --compiler-arg -O1 --max-failures 25'` -> `summary: 100/100 passed`

本轮还补了一组 fresh 热点审计，分别记录到：

- `/tmp/perf_hot_o0_fresh.csv`
- `/tmp/perf_hot_o1_fresh.csv`

代表性结果如下：

- `01_mm1`
  - O0: `60006.585 ms`, `timeout`
  - O1: `59419.650 ms`, `ok=True`
- `conv2d-1`
  - O0: `3981.511 ms`
  - O1: `1650.040 ms`
- `fft0`
  - O0: `25457.183 ms`
  - O1: `17153.854 ms`
- `03_sort1`
  - O0: `26499.786 ms`
  - O1: `23392.932 ms`
- `crypto-1`
  - O0: `1674.586 ms`
  - O1: `1360.570 ms`
- `crc1`
  - O0: `506.037 ms`
  - O1: `294.592 ms`

当前仍在 60s 预算内未收敛的代表性热点：

- `huffman-01`
- `matmul1`

F5 审计结论：

- Phase F 应正式视为**完成**，因为它的阶段目标本来就是“扩大当前 HIR O1 可稳定接住的 forward-loop 入口，并补齐这些入口与 zero-fill / LSR / LICM 的协同边界”。
- 当前热点剩余瓶颈已经开始更明显地指向低层算术/codegen 路线，而不是继续在 Phase F 内追加新的 compare family。
- 因此下一大阶段应切到 `Phase G`，优先做热点导向的低层 codegen 强化。

---

## 4. 当前真实进度

当前项目的优化演进应表述为：

1. `Phase C` 已完成：first-class `Phi`、loop-aware scalar Mem2Reg、multi-exit / multi-latch 基础都已落地。
2. `Phase D` 已完成：SSA cleanup、CFG cleanup、zero-fill idiom、narrow invariant hoist、narrow LSR、narrow LICM 都已落地并经过审计。
3. `Phase E` 已完成：常量起始值/正常量步长线性地址递推、共享前向常量上界 guard family、invariant row-base 协同、多独立地址流、以及一小类 dependent layered address recurrence 都已落地并经过审计。
4. `Phase F` 已完成并经过阶段审计：
   - `F1`：forward exact-trip `!=` guard canonicalization
   - `F2`：branch-inverted / `!cmp` guard canonicalization
   - `F3`：broader foldable invariant-bound canonicalization
   - `F4`：LICM-to-zero-fill broader pure invariant motion
   - `F5`：fresh correctness audit + hotspot alignment + next-phase handoff
5. 当前真实边界已经推进到：
   - 一小族前向常量上界 guard：`i < C`、`i <= C`、`C > i`、`C >= i`
   - 一小族 exact-trip 前向 guard：`i != C`、`C != i`
   - 上述 guard family 的 branch-inverted `CondBr` 朝向
   - 上述 guard family 的一小层 `!cmp` compare-to-zero 包装
   - 一小层可折叠 invariant bound：`Copy` / `Add` / `Sub` / `Mul` constant-expression family
   - 一小类所有 incoming 折叠到同一常量的 self-carried invariant bound `Phi`
   - LICM hoist 出来的 invariant row-base 地址现在也已能继续喂给 zero-fill，而不只服务第二轮 LSR
   - 这些 guard / invariant 事实已能继续喂给 zero-fill 与线性地址递推
   - `Phase F` 的阶段审计已经完成
   - 但更一般 runtime invariant bound、更一般 boolean/compare canonicalization、以及更低层热点 codegen 强化都已进入后续新阶段

当前 fresh 顺序验证为：

- `rtk proxy bash -lc 'cd compiler && cmake --build build'` -> `[100%] Built target compiler`
- `rtk proxy bash -lc 'cd compiler && python3 -m unittest tests.test_o1_optimizations.O1OptimizationAsmTest.test_continue_discards_dead_tail_before_loop_recheck tests.test_o1_optimizations.O1OptimizationAsmTest.test_selection_sort_conditional_loop_carried_index_preserves_runtime'` -> `Ran 2 tests in 0.454s ... OK`
- `rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/h_functional/*.sy --compiler-arg -O1 --max-failures 25'` -> `summary: 40/40 passed`
- `rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/functional/*.sy --compiler-arg -O1 --max-failures 25'` -> `summary: 100/100 passed`
- `rtk proxy bash -lc 'cd compiler && python3 tests/bench_cases.py ../测试样例/performance/01_mm1.sy ../测试样例/performance/conv2d-1.sy ../测试样例/performance/fft0.sy ../测试样例/performance/huffman-01.sy ../测试样例/performance/matmul1.sy ../测试样例/performance/03_sort1.sy ../测试样例/performance/crypto-1.sy ../测试样例/performance/crc1.sy > /tmp/perf_hot_o0_fresh.csv'` -> fresh curated O0 hotspot baseline
- `rtk proxy bash -lc 'cd compiler && python3 tests/bench_cases.py --allow-failures --compiler-arg -O1 ../测试样例/performance/01_mm1.sy ../测试样例/performance/conv2d-1.sy ../测试样例/performance/fft0.sy ../测试样例/performance/huffman-01.sy ../测试样例/performance/matmul1.sy ../测试样例/performance/03_sort1.sy ../测试样例/performance/crypto-1.sy ../测试样例/performance/crc1.sy > /tmp/perf_hot_o1_fresh.csv'` -> fresh curated O1 hotspot baseline

本轮继续沿用的验证约束：

- 构建与测试不能并行执行。
- 在当前 WSL/Windows 文件系统上，并行跑 `cmake --build build` 与依赖 `compiler/build/compiler` 的 Python 测试，会触发 `OSError: [Errno 26] Text file busy`。
- 因此 Phase F 的 fresh 结论以顺序验证结果为准。

---

## 5. 当前优先级

| 优先级 | 项目 | 说明 |
|--------|------|------|
| P1 | Phase G 启动 | 把下一大阶段切到热点导向低层 codegen 强化，而不是继续在 Phase F 内扩 compare family |
| P1 | G1: Integer `madd/msub` Fusion | 先用窄范围 `Mul -> Add/Sub` 融合命中热点乘加内核 |
| P1 | G2: Narrow Tiny-Helper Inlining | 用 `idx` 一类小辅助函数消除调用/参数搬运 |
| P2 | G3: Non-Power-Of-Two Constant Div/Rem Lowering | 覆盖 `%97`、`%65535`、`%998244353` 一类热点常量 |
| P2 | G4: Narrow Bitwise Idiom Recognition | 识别 `_and/_xor/_or` 一类 32 次循环模拟位运算 |

---

## 6. 当前风险

- 当前 HIR loop/scalar 优化在 Phase F 已经进入较窄但可工作的成熟边界，继续在同一阶段里堆 compare / invariant family 的边际收益会下降。
- fresh 热点审计已经显示，后续收益更可能来自低层 codegen 和热点辅助逻辑消除，而不是继续扩当前 guard matcher。
- `huffman-01` 与 `matmul1` 仍然卡在 60s 预算附近，说明下一阶段必须更主动地对齐热点内层算术与 helper 形态。
