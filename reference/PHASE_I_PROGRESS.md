# Phase I 进度文档

**更新时间**: 2026-05-15
**阶段目标**: 在 Phase H 已完成缓存基准、合规审计和一批结构化 helper/loop fast path 后，集中处理当前稳定主热点 `crypto-1`。本阶段只做结构/语义可证明的通用优化，不按样例名、函数名、旧项目路径名或特定测试输入触发。

---

## 1. 阶段边界

Phase I 的主线是把 `crypto-1` 暴露出的优化缺口转成通用编译器能力：helper inlining、块内标量收敛、固定局部常量表、固定 trip-count loop、局部数组访问等。禁止直接识别 `crypto-1`、`pseudo_md5`、`pseudo_sha1`、`get_random` 或旧项目路径；如果优化不能用 IR 形态和语义条件描述，就不进入实现。

性能度量继续沿用 Phase H 的方式：`benchmarks/latest` 是固定五次 O2/O3 基准，日常开发只跑 ours quick，并用 `--baseline-dir ../benchmarks/latest` 合并基准得分。

---

## 2. 子阶段规划

| 子阶段 | 状态 | 内容 |
|--------|------|------|
| I1: Global-State Helper Inlining | 完成 | 扩展 tiny-helper inlining，支持保守单块 scalar global-state helper |
| I2: Block-Local Scalar Convergence | 完成 | helper 展开后做块内纯标量 CSE 与中性代数化简 |
| I3: Fixed Local Const Tables | 完成 | 将确定性构表且后续只读的一维局部 `int` 表静态化为合成全局常量表，删除运行时初始化循环 |
| I4: Matrix Address Recurrence / Loop Cleanup | 进行中 | 已修 correctness blocker，并推进矩阵/地址/后端 strength-reduction 大块；J3 loop-local RMW/zero-forwarding 已收口，下一步转向 fill/fusion |
| I5: Phase I Audit | 计划中 | 全量正确性、quick 性能、asm 证据和下一大阶段种子 |

---

## 3. 当前真实进度

当前项目位置是：`Phase A-H` 已完成，`Phase I1/I2/I3` 已完成，`I4` 正在推进。固定 O2/O3 基准仍来自 `benchmarks/latest`；矩阵簇本轮使用独立 `benchmarks/j*_quick` / `benchmarks/i4_*_quick` 目录记录 repeat-1 triplet quick，不替代五次固定基准。

I3 后 quick 结果：

| Case | Ours O1 Quick (ms) | Cached O2 (ms) | Cached O3 (ms) | Score vs O2 | Score vs O3 |
|------|-------------------:|---------------:|---------------:|------------:|------------:|
| crypto-1 | 416.327 | 127.318 | 146.142 | 30.581 | 35.103 |
| crc1 | 27.269 | 29.724 | 29.412 | 109.001 | 107.859 |

与 I2 quick 对比：`crypto-1` 从 `451.503 ms` 改善到 `416.327 ms`，约快 `35.176 ms`；`crc1` 从 `31.095 ms` 改善到 `27.269 ms`。当前真实主热点仍是 `crypto-1`，离 O2/O3 还有约 `270-289 ms` 绝对 gap。

---

## 4. I1 当前结果

目标：让单块、非分支、无调用、标量全局状态 helper 能被调用点展开，消掉 hot loop 内重复 helper call。

当前已实现：

- `compiler/src/opt/pass_manager.cpp` 的 tiny-helper summary 允许 `GlobalAddr`
- 允许从可用非数组标量地址 `Load`
- 允许向可用非数组标量地址 `Store`
- 继续拒绝多块、分支、调用、`SysYCall`、数组、void return、参数 alloca store、非法 arg
- 该优化不按函数名触发，只看 helper 的 HIR 结构和副作用边界

fresh 验证：

- `rtk proxy bash -lc 'cd compiler && cmake --build build'` -> `[100%] Built target compiler`
- `rtk proxy bash -lc 'cd compiler && python3 -m unittest tests.test_o1_optimizations.O1OptimizationAsmTest.test_single_block_global_state_helper_call_is_inlined tests.test_o1_optimizations.O1OptimizationAsmTest.test_single_block_global_state_helper_inlining_preserves_runtime tests.test_o1_optimizations.O1OptimizationAsmTest.test_idx_style_tiny_helper_call_is_inlined tests.test_o1_optimizations.O1OptimizationAsmTest.test_branching_helper_is_not_inlined'` -> `Ran 4 tests ... OK`
- `crypto-1` 当前 asm 不再包含 `bl get_random`

I1 quick：

| Case | Ours O1 Quick (ms) | Cached O2 (ms) | Cached O3 (ms) | Score vs O2 | Score vs O3 |
|------|-------------------:|---------------:|---------------:|------------:|------------:|
| crypto-1 | 459.395 | 127.318 | 146.142 | 27.714 | 31.812 |
| crc1 | 33.631 | 29.724 | 29.412 | 88.381 | 87.455 |

---

## 5. I2 当前结果

目标：处理 I1 后 helper 展开带来的重复纯标量表达式和中性运算噪声，让已有 codegen 和 DCE 更容易吃到结果。

当前已实现：

- `compiler/src/opt/pass_manager.cpp` 新增 block-local scalar convergence
- 同一 basic block 内，对 side-effect-free integer scalar op 做 value numbering
- 只对安全交换律操作规范化参数顺序；除法/取余/比较大小不交换
- 支持中性运算：`+0`、`-0`、`*1`、`*0`、`/1`、`%1`、`&0`、`|0`、`^0`、`x-x`、`x&x`、`x|x`、`x^x`
- 该 pass 不跨 block、不越过 memory/call、不移动计算，只在当前块内替换为 copy/const 后交给已有 copy-chain 和 dead-scalar cleanup
- 初版曾因调用全函数级 `getConstIntImm` 导致 `86_long_code2.sy -O1` 编译耗时膨胀到旧进程约 `249.96 s`；已修正为仅使用块内已知常量，修复后同一样例编译 `0.52 s`

fresh 验证：

- 红灯：`test_block_local_cse_reuses_duplicate_pure_scalar_expression`、`test_block_local_algebraic_identities_remove_neutral_ops` 初始失败
- 语义 guard：`test_block_local_bitwise_identities_preserve_zero_and_self_semantics` 捕捉到 `x & 0` 不能误化简为 `x`
- 修复后：`rtk proxy bash -lc 'cd compiler && python3 -m unittest tests.test_o1_optimizations.O1OptimizationAsmTest.test_block_local_cse_reuses_duplicate_pure_scalar_expression tests.test_o1_optimizations.O1OptimizationAsmTest.test_block_local_algebraic_identities_remove_neutral_ops tests.test_o1_optimizations.O1OptimizationAsmTest.test_block_local_bitwise_identities_preserve_zero_and_self_semantics'` -> `Ran 3 tests in 19.621s ... OK`
- 相关 O1 slice -> `Ran 11 tests in 1.416s ... OK`
- `rtk proxy bash -lc 'cd compiler && cmake --build build'` -> `[100%] Built target compiler`
- `functional/functional/*.sy -O1` -> `summary: 100/100 passed`
- `functional/h_functional/*.sy -O1` -> `summary: 40/40 passed`

I2 quick：

| Case | Ours O1 Quick (ms) | Cached O2 (ms) | Cached O3 (ms) | Score vs O2 | Score vs O3 |
|------|-------------------:|---------------:|---------------:|------------:|------------:|
| crypto-1 | 451.503 | 127.318 | 146.142 | 28.199 | 32.368 |
| crc1 | 31.095 | 29.724 | 29.412 | 95.592 | 94.590 |

## 6. I3 当前结果

目标：消掉固定局部常量表的运行时构表成本，把可证明只读的构表数组转成更低成本的表示。

当前已实现：

- `compiler/src/opt/pass_manager.cpp` 新增保守 local const-table staticization
- 只处理一维局部 `int` 数组
- 只处理单 latch、`i = const; while (i < bound) { ...; i = i + 1; }` 形态
- 循环体只允许常量整数计算、对 induction 的分支判断、`GEP` 到候选数组、候选数组 `Store`、以及 induction 自身的 `Store`
- 候选数组必须在循环后只读、不能逃逸到调用、不能再被写
- pass 会离线求值每次迭代的真实 CFG 路径，生成 `__o1_local_const_table_*` 合成全局表，把原局部 `Alloca` 改写成 `GlobalAddr`，并绕过运行时构表循环
- 保留 induction 变量的循环退出值，避免后续代码观察到错误状态

fresh 验证：

- targeted O1 slice：
  `rtk proxy bash -lc 'cd compiler && python3 -m unittest tests.test_o1_optimizations.O1OptimizationAsmTest.test_single_block_global_state_helper_call_is_inlined tests.test_o1_optimizations.O1OptimizationAsmTest.test_single_block_global_state_helper_inlining_preserves_runtime tests.test_o1_optimizations.O1OptimizationAsmTest.test_block_local_cse_reuses_duplicate_pure_scalar_expression tests.test_o1_optimizations.O1OptimizationAsmTest.test_block_local_algebraic_identities_remove_neutral_ops tests.test_o1_optimizations.O1OptimizationAsmTest.test_block_local_bitwise_identities_preserve_zero_and_self_semantics tests.test_o1_optimizations.O1OptimizationAsmTest.test_fixed_local_const_table_loop_is_staticized_to_global_const_array tests.test_o1_optimizations.O1OptimizationAsmTest.test_fixed_local_const_table_staticization_preserves_runtime tests.test_o1_optimizations.O1OptimizationAsmTest.test_fixed_local_const_table_staticization_rejects_post_init_write'`
  -> `Ran 8 tests in 22.773s ... OK`
- `functional/functional/*.sy -O1` -> `summary: 100/100 passed`
- `functional/h_functional/*.sy -O1` -> `summary: 40/40 passed`
- `crypto-1` asm 证据：
  `pseudo_md5` 现在出现 `__o1_local_const_table_pseudo_md5_0/1` 合成表，并在函数体用 `adrp/add` 取表基址，不再重建 `k[64]` / `s[64]`

I3 quick：

| Case | Ours O1 Quick (ms) | Cached O2 (ms) | Cached O3 (ms) | Score vs O2 | Score vs O3 |
|------|-------------------:|---------------:|---------------:|------------:|------------:|
| crypto-1 | 416.327 | 127.318 | 146.142 | 30.581 | 35.103 |
| crc1 | 27.269 | 29.724 | 29.412 | 109.001 | 107.859 |

结论：I3 证明“固定局部只读构表循环 -> 合成全局常量表”是有效收益点，但它主要消掉的是 `pseudo_md5` 的构表开销；对后续 `k[i]` / `s[i]` 读取仍未做到 branch-local immediate 收敛，因此下一步应直接进入 I4。

## 7. 下一步

进入 I4。2026-05-15 已先试做过一刀 branch-local const-table load folding：correctness 能收住，也加出了 layered-GEP / store-forward guard，但 quick 对 `crypto-1` 反而出现明显回退，因此这刀没有保留在主线，当前落地主线仍停在 I3 稳定状态。

下一步的 I4 应换方向：优先检查固定 trip-count 小循环里的 loop-carried scalar 和 rotate/count 形态，避免再把收益建立在会放大栈流量的“load -> const vreg”替换上。

## 8. 全量性能审计快照（2026-05-15）

用户要求补齐全量 `ours/O2/O3` 数据后再分析，因此本轮额外做了 full performance triplet quick。由于 60 个性能样例串行三模 sweep 的 wall time 过大，本轮使用了**按家族拆分的 grouped quick** 来拿到完整 triplet 数据，适合做**优先级重排**，不应当替代正式单机基线或固定五次均值。

本轮 triplet quick 使用分组方式完成三方数据采集，原始临时输出目录已在审计后清理；下面只保留家族级汇总结论。

### 8.1 关键事实

- `crypto/crc/conv2d/fft` 等已有 anchor 之外，这次第一次拿到了全 performance 集的 `O2/O3` 参考运行时间。
- `optimization_scheduling1/2/3`：仅 `ours` mismatch，`O2/O3` 均正确，这一簇应视为真实 correctness blocker。
- `h-4-*`：`ours/O2/O3` 全部 mismatch 或 timeout，不能简单当成“我们独有 bug”；需要按样例/比较口径风险单独看待。
- `h-10-02/03`：`O2/O3` 也 mismatch，不能作为纯性能优先项。
- `conv2d`、`fft`、`huffman` 已经明显强于 `O2/O3`，后续优化要避免把这些家族拉回去。

### 8.2 家族级汇总

| 家族 | Ours Total ms | O2 Total ms | O3 Total ms | Score vs O2 | Score vs O3 | Ours Bad | 结论 |
|---|---:|---:|---:|---:|---:|---:|---|
| `01_mm` | 180200.7 | 20224.4 | 16932.3 | — | — | 3 | 我们三例全部 hit timeout；矩阵地址/循环主簇 |
| `many_mat_cal` | 180183.9 | 120335.6 | 133955.3 | — | — | 3 | timeout 主簇；重复归约/循环融合/地址递推仍缺 |
| `matmul` | 180173.6 | 44501.5 | 44587.1 | — | — | 3 | 我们三例全部 hit timeout；矩阵乘主簇 |
| `h-1` | 138643.6 | 43548.1 | 42591.1 | 12.3 | 12.9 | 2 | 深调用/递归主簇，严重落后 |
| `h-5` | 129390.3 | 26019.8 | 30210.9 | 20.1 | 23.3 | 0 | 运行时除法 + 矩阵/地址主簇 |
| `h-4` | 114902.6 | 15164.9 | 14871.4 | — | — | 3 | 与 `O2/O3` 一起 mismatch；先不当成纯性能簇 |
| `huffman` | 99283.4 | 145352.2 | 140995.3 | 146.4 | 142.0 | 0 | 位运算簇里已领先，不应误伤 |
| `h-8` | 82274.6 | 22429.9 | 21752.5 | 27.3 | 26.4 | 0 | 大数组/地址计算主簇 |
| `transpose` | 77240.6 | 7845.4 | 4411.4 | 10.2 | 5.7 | 0 | 访存/地址递推主簇，极落后 |
| `sl` | 55585.0 | 4189.1 | 3815.7 | 7.5 | 6.9 | 0 | stencil/地址步长主簇，极落后 |
| `shuffle` | 31226.7 | 24252.2 | 24985.0 | 77.7 | 80.0 | 0 | 中等落后 |
| `03_sort` | 18618.9 | 13573.4 | 12964.0 | 72.9 | 69.6 | 0 | 中等落后 |
| `knapsack_naive` | 6031.9 | 3343.3 | 1762.9 | 55.4 | 29.2 | 0 | DP/内循环仍落后 |
| `fft` | 5312.9 | 18317.9 | 20121.1 | 344.8 | 378.7 | 0 | 明显领先，当前不是主问题 |
| `crypto` | 1088.4 | 250.4 | 239.4 | 23.0 | 22.0 | 0 | anchor gap 仍大，但总量不再是唯一矛盾 |
| `conv2d` | 435.3 | 1008.2 | 975.7 | 231.6 | 224.1 | 0 | 明显领先，当前不是主问题 |
| `crc` | 83.2 | 53.9 | 55.7 | 64.8 | 66.9 | 0 | anchor gap 存在，但绝对量很小 |
| `optimization_scheduling` | 43.6 | 41.9 | 40.5 | — | — | 3 | `ours` 独有 mismatch，P0 correctness blocker |

### 8.3 重新排序后的优先级

按“先 correctness blocker，再看能覆盖多个家族的大优化块”的原则，当前建议顺序：

1. **P0: 性能样例 correctness blocker**
   - `optimization_scheduling1/2/3`
   - 这三例此前是 `ours` mismatch、`O2/O3` 正常；该 blocker 已在 2026-05-15 修复，当前 `-O1` 下重新验证为 `3/3 passed`

2. **P1: 矩阵/地址递推/循环归约大簇**
   - 覆盖：`01_mm`、`matmul`、`many_mat_cal`、`h-5`、`h-8`、`transpose`、`sl`
   - 这是当前总拖分量最大、联动最强的一整块
   - 与 `arm_136` 的结论一致：地址递推、循环归约、寄存器分配、loop idiom 是主线

3. **P2: 递归/深调用簇**
   - 覆盖：`h-1`
   - 严重落后，但联动面比 P1 小

4. **P3: 位语义/rotate/小函数簇**
   - 覆盖：`crypto`、`crc`
   - `crypto` 的 anchor gap 依然明显，但这条线不该再孤立推进；应作为完整位语义块一起做
   - `huffman` 已领先，说明位语义簇不能粗暴动

### 8.4 结论

这轮审计后的结论和用户反馈一致：接下来不该继续做“只盯 `crypto-1` 的小刀”，而应优先切入**矩阵/地址递推/循环归约**这一整个优化块。`optimization_scheduling` 的 performance correctness 问题已经先修掉，当前主优先级顺延到 P1。

## 9. P0 已修，P1 第一刀结果（2026-05-15）

### P0: `optimization_scheduling*` correctness blocker

根因：`previewMem2RegForTesting` / `runO1` 中 loop-header promotion 的顺序错误，导致 `independent_computation` 这类“先算 `*_new` 再统一提交”的循环，被错误地把回边 `Phi` 绑定到未定义或被删掉的临时值上，语义退化成依赖更新。

修复：

- `promoteSingleBlockAllocas`
- `promoteDominatedSingleStoreAllocas`

现在先于 loop-header phi promotion 执行，避免把 loop-local parallel update 临时槽过早卷进错误的 phi 推导。

验证：

- 新增 targeted 回归：
  - `test_loop_local_parallel_updates_preserve_runtime_under_o1`
  - `test_preview_mem2reg_keeps_loop_parallel_update_backedge_values_defined`
- `optimization_scheduling1/2/3 -O1` -> `3/3 passed`
- `functional/functional/*.sy -O1` -> `100/100 passed`
- `functional/h_functional/*.sy -O1` -> `40/40 passed`

### P1: 矩阵/地址递推第一刀

本轮没有做零碎 peephole，而是落了一个联动块：

1. **只读数组参数基址提升**
   - 对只读数组参数槽在入口只 `Load` 一次
   - 后续循环体中用 SSA 基址，不再反复从参数 slot 取基址

2. **仿射扁平索引地址递推**
   - 将 `GEP(base, invariant + i)` 纳入 `reduceLinearLoopGeps`
   - 允许把 `row * stride + col` 这种行主序扁平索引拆成 row-base + inner address phi

3. **compile-time guard**
   - 该递推 pass 先对含 `Call/SysYCall` 的函数关闭，避免误打到 `graphColoring` 这类递归/调用函数并带来编译时间回归

新增 targeted tests：

- `test_array_param_base_load_is_promoted_out_of_loop_body`
- `test_affine_linear_gep_is_factored_into_row_base_and_address_phi`
- `test_affine_linear_gep_strength_reduction_preserves_runtime`

线性 GEP 相关回归：

- 24 个既有 `linear_gep / layered_gep / bound-copy / multi-address` 测试 -> `OK`

代表性 quick 改善：

| Case | Before (ms) | After (ms) | Delta |
|---|---:|---:|---:|
| `01_mm1` | 54605.843 | 44642.361 | -9963.482 |
| `transpose0` | 19089.174 | 11854.358 | -7234.816 |
| `sl1` | 40031.520 | 28945.390 | -11086.130 |

结论：这刀已经开始打到 P1 主簇，而且收益不是单点波动。下一步应继续沿着矩阵/地址递推/循环归约扩展，而不是回到 `crypto` 单热点。

## 10. P1 第二刀：地址递推饱和 + 单次 GEP-store lowering（2026-05-15）

参考输入：

- `arm_136/arm/docs/asm-analysis/optimization-plans/matmul-plan.md` 将矩阵簇主线归结为仿射行递推、循环展开、归纳变量消除和后端指令选择。
- `T202500000205464-2455` 的主线是 `CanonicalizeLoop + LICM + SCEV + StrengthReduct + PostIncr` 联动；当前项目没有完整 SCEV/ARM IR，因此本轮做现有 HIR/codegen 可承载的 SCEV 子集。

实现：

1. **bounded recurrence saturation**
   - 将 `reduceLinearLoopGeps` 拆成单循环 helper + bounded driver。
   - 单函数最多尝试 8 轮，每轮重算 CFG/dominator，避免只优化前 1-2 个循环。
   - 保留含 `Call/SysYCall` 函数的 compile-time guard。

2. **memory-index linear recurrence**
   - 处理前端常见未 SSA 化形态：
     - header 从 `index_slot` load 后比较
     - body 使用 `GEP(base, loaded_index)` 访问
     - body 尾部唯一 `index_slot = loaded_index + positive_const`
   - 对 loop-local `GlobalAddr` 基址，在语义明确时复制到 preheader，用地址 phi 替换 body 内直接 GEP。

3. **single-use GEP-store lowering**
   - 对立即后继且唯一使用的 integer `GEP -> Store`，codegen 直接生成地址计算和 `str`，不再把 GEP 地址临时写入/读出虚拟寄存器栈槽。
   - 为贴近旧 lowering，仍使用 `lsl w10, w10, #2` 后 `str w8, [x9,x10]`，不引入 `sxtw` 改变索引扩展语义。

新增 targeted tests：

- `test_linear_gep_reduction_saturates_across_multiple_loops`
- `test_single_use_gep_store_does_not_spill_address_to_stack`
- `test_single_use_gep_store_fusion_preserves_runtime`

验证：

- 新增测试初始红灯：
  - multi-loop recurrence 仍有 `remaining_direct_global_base_geps=3`
  - GEP-store asm 仍有 2 个 `str x8, [x17]` 地址栈写
- 修复后 slice2 tests -> `Ran 3 tests ... OK`
- 线性/仿射/layered/multi-address GEP 相关 24 测试 -> `Ran 24 tests ... OK`
- `optimization_scheduling1/2/3 -O1` -> `summary: 3/3 passed`
- `functional/functional/*.sy -O1` -> `summary: 100/100 passed`
- `functional/h_functional/*.sy -O1` -> `summary: 40/40 passed`

构建说明：

- `cd compiler && cmake --build build` 本轮在已有 build tree 的 CMake dependency 文件写入处失败：`Read-only file system`，不是 C++ 编译失败。
- 已用 `cmake --build /tmp/arm_xjx_build` fresh 验证源码编译到 `[100%] Built target compiler`，并将 `/tmp/arm_xjx_build/compiler` 复制到 `compiler/build/compiler` 供当前测试 harness 使用。

`benchmarks/i4_slice2_quick` repeat-1 triplet：

| Case | Ours ms | O2 ms | O3 ms | Score vs O2 | Score vs O3 | Status |
|---|---:|---:|---:|---:|---:|---|
| `01_mm1` | 44950.946 | 5488.889 | 4872.023 | 12.211 | 10.839 | ok |
| `matmul1` | 53645.616 | 12052.050 | 12827.763 | 22.466 | 23.912 | ok |
| `many_mat_cal-1` | 65017.196 | 32216.847 | 38881.736 | — | — | ours timeout |
| `transpose0` | 12178.895 | 1321.871 | 813.568 | 10.854 | 6.680 | ok |
| `sl1` | 30181.698 | 2421.198 | 2136.242 | 8.022 | 7.078 | ok |
| `h-5-01` | 33492.478 | 8803.915 | 9747.992 | 26.286 | 29.105 | ok |

结论：

- 第二刀增加了真实覆盖面并去掉了一个普遍的地址临时栈往返，但还没有把矩阵簇拉近 O2/O3。
- `h-5-01` 相比 full triplet 审计中的 `43436.350 ms` 有明显下降；`01_mm1/transpose0/sl1` 大体维持第一刀后的量级；`many_mat_cal-1` 仍是 timeout。
- 下一步不能只继续堆地址 peephole，应切入更大的 loop-body value recurrence/zero-forwarding/reduction cleanup 块：尤其是 `01_mm` 的“先清零 C，再 RMW 更新 C”以及 `many_mat_cal` 的深层归约/条件乘加形态。

## 11. P1 第三刀：Direct Memory Lowering（2026-05-15）

参考输入：

- `T202500000205464-2455` 使用 ARM `PostIncr` / `StrengthReduct` 等后端 pass 将循环地址留在机器寄存器并折进内存操作。
- 当前项目还没有可做 post-increment 的 ARM IR，因此先在现有直接汇编 lowering 中消除立即单用地址的栈往返。

实现：

- slice2 已有 immediate single-use integer `GEP -> Store` direct lowering。
- 本轮补齐对称的 `GEP -> Load` direct lowering：
  - 仅 `-O1`
  - `GEP` 结果唯一使用
  - 后继立即是 scalar integer `Load`
  - 仍按旧 lowering 做 `lsl w10, w10, #2`，再 `ldr w8, [x9,x10]`
  - 只消掉地址临时；load 结果仍写入虚拟寄存器栈槽并进入已有小寄存器缓存

新增 targeted tests：

- `test_single_use_gep_load_does_not_spill_address_to_stack`
- `test_single_use_gep_load_fusion_preserves_runtime`

验证：

- direct-memory tests -> `Ran 4 tests ... OK`
- 线性/仿射/layered/multi-address/direct-memory 相关 26 测试 -> `Ran 26 tests ... OK`
- `optimization_scheduling1/2/3 -O1` -> `summary: 3/3 passed`
- `functional/functional/*.sy -O1` -> `summary: 100/100 passed`
- `functional/h_functional/*.sy -O1` -> `summary: 40/40 passed`
- `/tmp/arm_xjx_build` 构建 -> `[100%] Built target compiler`，并复制到 `compiler/build/compiler`

`benchmarks/i4_direct_memory_quick` repeat-1 triplet：

| Case | Ours ms | O2 ms | O3 ms | Score vs O2 | Score vs O3 | 对 slice2 方向 |
|---|---:|---:|---:|---:|---:|---:|
| `01_mm1` | 40435.879 | 5536.870 | 4922.063 | 13.693 | 12.173 | 约 -4515 ms |
| `transpose0` | 11696.229 | 1352.448 | 869.040 | 11.563 | 7.430 | 约 -483 ms |
| `sl1` | 27244.754 | 2211.741 | 1946.484 | 8.118 | 7.144 | 约 -2937 ms |
| `h-5-01` | 30922.465 | 8295.789 | 9815.401 | 26.828 | 31.742 | 约 -2570 ms |

结论：

- direct memory lowering 是一个有效共享基础块，尤其对 `01_mm1/sl1/h-5-01` 有可见收益。
- 但当前与 O2/O3 仍有数量级 gap。下一刀应进入更大的**loop-body value recurrence / zero-forwarding / reduction cleanup**：把 `C[i][j]` 清零循环和后续 RMW 更新联系起来，减少反复从内存取回刚建立的零值/累积值；同时处理 `many_mat_cal` 的条件乘加归约形态。

## 12. P1 第四刀：RMW Localization + Store-Load Forwarding（2026-05-15）

参考输入：

- `arm_136/arm/docs/asm-analysis/optimization-plans/matmul-plan.md` 明确提到矩阵簇需要局部零值转发、归纳变量消除和后端指令选择联动。
- `T202500000205464-2455/src/arm/PostIncr.cpp` 的核心思想是把循环地址保持到内存操作附近，让 load/store/post-increment 能在后端被合并。
- 当前项目没有完整 machine IR，因此本轮继续在 HIR/codegen 之间做可承载的通用结构：让 `GEP` 地址使用更接近内存操作，并让同块精确 store-load 链进入标量收敛。

实现：

1. **block-local store-load forwarding**
   - 在单个 basic block 内，只记住最近一次 scalar integer `Store(addr, value)`。
   - 每遇到任何 `Store` 先清空旧记忆，再记录当前精确地址；遇到 `MemZero/Call/SysYCall` 也清空。
   - 后续 `Load(addr)` 在没有内存屏障穿过时改写为 `Copy(value)`，再交给已有 block-local scalar convergence 和 DCE。

2. **multi-use local-memory GEP localization**
   - 对同一 block 内、所有使用都是 scalar integer `Load/Store` 地址操作数的多用 `GEP`，删除共享原始地址值。
   - 在每个内存操作前插入克隆 `GEP`，让每个 load/store 都变成邻接的单用地址链。
   - 这使已有 `GEP -> Load` / `GEP -> Store` direct lowering 能同时命中 RMW 的读和写。

新增 targeted tests：

- `test_rmw_gep_address_is_split_for_direct_load_store_lowering`
- `test_block_local_store_then_load_same_address_is_forwarded`
- `test_multiuse_gep_memory_ops_are_localized_after_store_load_forwarding`
- `test_rmw_address_split_and_store_load_forwarding_preserve_runtime`

验证：

- 新增测试初始红灯：
  - RMW address split 未发生。
  - `Store(addr, 0); Load(addr)` 未 forward 到常量。
  - `store/load/store` 多用 GEP 仍保留共享地址。
- 修复后 targeted tests -> `Ran 4 tests in 22.483s ... OK`
- 线性/仿射/layered/direct-memory/RMW 相关 slice -> `Ran 21 tests in 101.011s ... OK`
- O1 全类测试 -> `Ran 144 tests in 482.370s ... OK`
- `optimization_scheduling1/2/3 -O1` -> `summary: 3/3 passed`
- `functional/functional/*.sy -O1` -> `summary: 100/100 passed`
- `functional/h_functional/*.sy -O1` -> `summary: 40/40 passed`
- `/tmp/arm_xjx_build` 构建 -> `[100%] Built target compiler`，并复制到 `compiler/build/compiler`

`benchmarks/i4_rmw_quick` repeat-1 triplet：

| Case | Ours ms | O2 ms | O3 ms | Score vs O2 | Score vs O3 | Status |
|---|---:|---:|---:|---:|---:|---|
| `01_mm1` | 42246.985 | 6193.452 | 5929.361 | 14.660 | 14.035 | ok |
| `matmul1` | 55083.549 | 13577.993 | 14000.042 | 24.650 | 25.416 | ok |
| `many_mat_cal-1` | 60062.720 | 31418.382 | 37273.231 | — | — | ours timeout |
| `transpose0` | 10964.863 | 1333.700 | 877.604 | 12.163 | 8.004 | ok |
| `sl1` | 27872.124 | 2487.475 | 1972.690 | 8.925 | 7.078 | ok |
| `h-5-01` | 32895.583 | 11770.108 | 13379.234 | 35.780 | 40.672 | ok |

结论：

- 这刀是安全的联动基础块：它让 RMW/零值局部链进入已有标量收敛和 direct-memory lowering，对 `h-5/transpose/sl` 相比 slice2 方向有改善。
- 它没有解决 `01_mm/matmul/many_mat_cal` 的主要差距；这些样例仍主要受固定 stride 乘法、循环体寄存器/栈流量、归约形态和后端强度削减拖累。
- 下一刀应直接沿 `T202500000205464-2455/src/arm/StrengthReduct.cpp` 的通用思想推进：AArch64 integer constant multiply strength reduction，把 `x * C` 降成 shift/add/sub，优先覆盖 row-major stride、stencil offset 和矩阵归约中的固定常数乘法。

## 13. P1 第五刀：AArch64 Constant Multiply Strength Reduction（2026-05-15）

参考输入：

- `T202500000205464-2455/src/arm/StrengthReduct.cpp` 对 `x * C` 做通用 strength reduction：幂二、两个置位 bit、以及接近幂二的减法形态。
- `arm_136/arm/docs/asm-analysis/optimization-plans/matmul-plan.md` 把矩阵主簇的差距归结到仿射行递推、归纳变量消除、后端指令选择和寄存器/栈流量联动。

实现：

- 在 `compiler/src/lir/codegen.cpp` 的 `Op::Mul` lowering 中识别结构常量乘法。
- 支持：
  - `*0`、`*1`、`*-1`
  - 正/负幂二：`lsl`，负数再 `neg`
  - 两个置位 bit：shift + shift + `add`
  - `2^high - 2^low`：shift + shift + `sub`
- 不新增 HIR op，不按样例名/函数名/变量名触发；所有触发来自 codegen 的常量表。
- 修复过一个真实正确性风险：若前一条 `Load` 被 fused 到当前 `Mul` 的 arg0，strength reduction 必须直接复用 live `w8`，不能重新从尚未写入的虚拟槽 reload。

新增 targeted tests：

- `test_constant_multiply_power_of_two_uses_shift`
- `test_constant_multiply_two_bits_uses_shift_add`
- `test_constant_multiply_near_power_uses_shift_sub`
- `test_constant_multiply_strength_reduction_preserves_runtime`

验证：

- targeted + 相关 backend/direct-memory tests -> `Ran 15 tests in 9.066s ... OK`
- O1 全类测试 -> `Ran 148 tests in 493.068s ... OK`
- `optimization_scheduling1/2/3 -O1` -> `summary: 3/3 passed`
- `functional/functional/*.sy -O1` -> `summary: 100/100 passed`
- `functional/h_functional/*.sy -O1` -> `summary: 40/40 passed`
- `/tmp/arm_xjx_build` 构建 -> `[100%] Built target compiler`，并复制到 `compiler/build/compiler`

`benchmarks/i4_constmul_quick` repeat-1 triplet：

| Case | Ours ms | O2 ms | O3 ms | Score vs O2 | Score vs O3 | Status |
|---|---:|---:|---:|---:|---:|---|
| `01_mm1` | 43163.145 | 6378.734 | 5975.941 | 14.778 | 13.845 | ok |
| `matmul1` | 55479.617 | 14378.550 | 14853.239 | 25.917 | 26.772 | ok |
| `many_mat_cal-1` | 60063.332 | 31165.934 | 37426.477 | — | — | ours timeout |
| `transpose0` | 10845.750 | 1261.380 | 875.371 | 11.630 | 8.071 | ok |
| `sl1` | 29328.492 | 2956.920 | 2390.389 | 10.082 | 8.150 | ok |
| `h-5-01` | 34963.337 | 12138.086 | 12731.701 | 34.717 | 36.414 | ok |

结论：

- 这刀本身不是矩阵主差距的终点，但它是后端基础设施：固定 stride、固定 scalar multiplier 和后续地址/value recurrence 都能复用。
- quick 有波动和混合结果，不按单次数据回退；保留该通用 lowering，下一刀继续做更联动的 div/rem/bit-test 和 loop-body value cleanup。

## 14. P1 第六刀：General Const DivRem + `%2` Bit-Test Branch（2026-05-15）

参考输入：

- `T202500000205464-2455/src/arm/StrengthReduct.cpp` / `src/rv/StrengthReduct.cpp` 使用 Granlund-Montgomery magic multiply 处理 signed constant division。
- `many_mat_cal-1` 暴露出固定 `/3`，原先当前 codegen 只对少数热点常数和幂二除数消掉 `sdiv`。
- 条件乘加类内核常见 `%2 == 0` / `%2 != 0`，只用于分支时不需要 materialize signed remainder。

实现：

1. **general const div/rem**
   - 扩展 `HotConstDivInfo` 路径，保留旧热点表，同时对任意合法非幂二正除数计算 magic multiplier。
   - `SDiv` 用 `smull + asr/lsr + sign correction` 得到 truncate-toward-zero 商。
   - `SRem` 复用商，再用 `msub` 得到余数。
   - 仍拒绝除数 `0`、`1` 和 `INT32_MIN` 的危险路径；幂二走既有 signed-bias lowering。

2. **`%2` branch-chain lowering**
   - 匹配同一 block 内单用 `SRem(x, 2)` -> `IEq/INe` against `0/1` -> `CondBr`。
   - 允许前端在 rem 和 compare 之间插入一个单用立即数常量。
   - 在 `SRem` 处直接发 `tbz/tbnz w8,#0,target` 并跳过 rem/compare/branch materialization。
   - 如果余数结果还有其他 use，回退到原 lowering。

新增 targeted tests：

- `test_mod_two_compare_branch_uses_bit_test`
- `test_general_non_power_of_two_divrem_avoid_sdiv`
- `test_general_non_power_of_two_divrem_preserve_signed_semantics`

验证：

- 新增测试初始红灯：
  - `%2 == 0` 分支没有 `tbnz/tbz`
  - `/3/%3` 和 `/1000/%1000` 仍含 `sdiv`
  - 初版 magic 信息 shift 编码错误，负数语义测试失败；已按现有 emitter 所需的 `32 + shPost` 编码修复
- 修复后新增 tests -> `Ran 3 tests in 0.638s ... OK`
- compare/divrem/multiply/backend 相关 slice -> `Ran 14 tests in 1.705s ... OK`
- 构建 -> `cmake --build /tmp/arm_xjx_build && cp /tmp/arm_xjx_build/compiler compiler/build/compiler`，`[100%] Built target compiler`
- asm 证据：
  - synthetic `%2 == 0` 现在直接生成 `tbnz w8,#0,...`，不再出现 signed remainder materialization `sub w8,w11,w10`
  - `many_mat_cal-1` 当前 asm 的 `/3` 从 `sdiv` 变为 `smull` magic lowering；该样例当前优化后未保留可见 `%2` branch-chain，因此 bit-test 作为通用覆盖记录，不作为该样例专项证据

待补 fresh 验证：

- 2026-05-16 已补 fresh closeout：
  - targeted div/rem/bit tests -> `Ran 3 tests in 1.212s ... OK`
  - `cmake --build /tmp/arm_xjx_build && cp /tmp/arm_xjx_build/compiler compiler/build/compiler` -> `[100%] Built target compiler`
  - `functional/functional/*.sy -O1` -> `summary: 100/100 passed`
  - `functional/h_functional/*.sy -O1` -> `summary: 40/40 passed`
  - P1 representative repeat-1 triplet 写入 `benchmarks/j0_divbit_audit`；命令退出非零的直接原因是 `many_mat_cal-1` 在 ours 下 60s timeout，O2/O3 均正常完成，输出目录和 scoreboard 已生成

`benchmarks/j0_divbit_audit` repeat-1 triplet：

| Case | Ours ms | O2 ms | O3 ms | Score vs O2 | Score vs O3 | Status |
|---|---:|---:|---:|---:|---:|---|
| `01_mm1` | 48723.625 | 6559.850 | 5636.724 | 13.463 | 11.569 | ok |
| `matmul1` | 52149.044 | 13745.386 | 14262.992 | 26.358 | 27.350 | ok |
| `many_mat_cal-1` | 60007.120 | 36966.486 | 37918.662 | — | — | ours timeout |
| `transpose0` | 11270.356 | 1334.699 | 854.031 | 11.843 | 7.578 | ok |
| `sl1` | 27871.902 | 2289.953 | 2072.412 | 8.216 | 7.435 | ok |
| `h-5-01` | 34282.386 | 10047.929 | 11533.830 | 29.309 | 33.644 | ok |

结论：I4 的 div/rem/bit-test correctness 已收口，但 P1 矩阵/地址/循环簇仍是最大拖分项，且 `many_mat_cal-1` 仍是 ours 独有 timeout。下一步正式进入 Phase J：先建立 `LoopDescriptor/SCEV-lite` 基础，再联动推进 affine address recurrence、loop-local RMW accumulator、fill/fusion 和后端闭环。

## 15. Phase J 启动：LoopDescriptor / SCEV-lite 基础设施（2026-05-16）

计划文档：`docs/superpowers/plans/2026-05-16-phase-j-matrix-loop-scev-roadmap.md`。

目标：把当前矩阵簇优化从分散的局部 matcher 收敛到一个可复用的 loop/SCEV-lite 基础层，后续 J2/J3/J4 都基于同一套 canonical loop、reachable CFG、affine expression 和 memory effect 判断。

J1 已实现：

- `compiler/src/opt/pass_manager.h`
  - 新增测试可见 `AffineExprPreview`
  - 新增测试可见 `LoopSCEVPreview`
  - 新增 `previewLoopSCEVForTesting`
- `compiler/src/opt/pass_manager.cpp`
  - 新增内部 `LoopDescriptor`
  - 新增内部 `AffineExprLite`
  - 新增 `collectCanonicalLoops`
  - 新增 loop region collection，沿用 `analyzeFunctionCFG` 的 unreachable edge 过滤结果
  - 新增 loop memory side-effect summary：`Call/SysYCall` 与非 loop-local store 会被标记
  - 新增 parameter-aware invariant 检测，使运行时 stride/base 可作为 loop-invariant term 进入 affine summary
  - 新增 `tryBuildAffineExprLite`，当前覆盖 `iv`、常量、loop-invariant、`Add/Sub` 的保守子集
- `compiler/tests/test_o1_optimizations.py`
  - 新增 `test_loop_scev_preview_reports_canonical_affine_loop`
  - 新增 `test_loop_scev_preview_ignores_unreachable_and_flags_side_effects`

fresh 验证：

- J1 targeted tests -> `Ran 2 tests in 16.159s ... OK`
- CFG / linear GEP related slice -> `Ran 7 tests in 64.147s ... OK`
- `cmake --build /tmp/arm_xjx_build && cp /tmp/arm_xjx_build/compiler compiler/build/compiler` -> `[100%] Built target compiler`
- `functional/functional/*.sy -O1` -> `summary: 100/100 passed`
- `functional/h_functional/*.sy -O1` -> `summary: 40/40 passed`

结论：J1 只是基础设施，不期待性能变化；它为 J2 的 2D/3D affine address recurrence 和 J3 的 loop-local RMW accumulator 提供统一边界。下一步直接进入 J2。

## 16. Phase J2：Affine Address Recurrence 扩展（2026-05-16）

目标：把 J1 的 loop/SCEV-lite 基础接入现有 `reduceLinearLoopGeps`，优先覆盖矩阵主簇中的运行时行步长和 3D/stencil 地址形态。

实现：

- `compiler/src/opt/pass_manager.cpp`
  - `AffineExprLite` 支持 loop-invariant 乘法作为 invariant term，例如 `row * stride`
  - 新增 `isFunctionParamReg`，让数组参数基址和运行时 stride/base 可作为 preheader 可用值
  - `reduceOneLinearLoopGep` 在旧 matcher 前增加 SCEV-lite 增强路径
  - 当 SCEV descriptor 不适用时保留旧 matcher fallback，避免缩小原有 coverage
  - `collectCanonicalLoops` 在单轮 reduction 内只收集一次，避免 header 内重复扫描
- `compiler/tests/test_o1_optimizations.py`
  - 新增 `test_runtime_stride_affine_gep_is_factored_into_row_base_and_address_phi`
  - 新增 `test_three_dimensional_affine_gep_is_factored_into_base_and_address_phi`

fresh 验证：

- J1/J2 related slice -> `Ran 8 tests in 58.004s ... OK`
- `cmake --build /tmp/arm_xjx_build && cp /tmp/arm_xjx_build/compiler compiler/build/compiler` -> `[100%] Built target compiler`
- `functional/functional/*.sy -O1` -> `summary: 100/100 passed`
- `functional/h_functional/*.sy -O1` -> `summary: 40/40 passed`

`benchmarks/j2_runtime_stride_quick` repeat-1 triplet：

| Case | Ours ms | O2 ms | O3 ms | Score vs O2 | Score vs O3 |
|---|---:|---:|---:|---:|---:|
| `01_mm1` | 40829.223 | 6717.571 | 5595.356 | 16.453 | 13.704 |
| `transpose0` | 10547.566 | 1216.659 | 870.354 | 11.535 | 8.252 |
| `sl1` | 26797.077 | 2563.355 | 2016.393 | 9.566 | 7.525 |
| `h-5-01` | 33018.316 | 12968.000 | 14266.981 | 39.275 | 43.209 |

结论：J2 当前切片方向正确，`01_mm1` 相对 J0 的 `48723.625 ms` 有明显下降，`transpose/sl/h-5` 也维持改善方向；但与 O2/O3 仍有数量级 gap。下一步进入 J3，处理 loop-local RMW accumulator 和 zero-forwarding，让矩阵乘与 repeated matrix ops 不再在 inner loop 反复 load/store 同一累加地址。

## 17. Phase J3：Loop-local RMW Accumulator / Zero-forwarding（2026-05-16）

目标：把 loop body 内同一精确地址的 `load -> add/sub -> store` memory recurrence 提升为标量 accumulator phi，把最终值在 loop exit 写回，减少 inner loop 的重复内存读写。该优化只按 CFG、loop/SCEV-lite、地址可用性和内存 side-effect 边界触发，不按样例/函数/变量名触发。

实现：

- `compiler/src/opt/pass_manager.cpp`
  - 修补 loop-header scalar alloca promotion 的 alias 传播边界：header 中被替换的 load reg 会沿 header->body 边传入单前驱/一致多前驱区域，避免 body 的 next-index 继续引用已删除旧 load reg，恢复 canonical loop 识别。
  - 新增 `promoteLoopLocalRmwAccumulators`，当前覆盖单 latch canonical loop、无 call/syscall、正步长固定 trip、body entry 即 latch 的保守形态。
  - 候选形态支持 body 内 GEP，也支持 LICM 已把同一地址 GEP 提到 preheader 后 body 只剩 load/store 的真实 IR 形态。
  - preheader 初始值支持同址 `Load`，也支持同址 `Store` 作为 zero/known-value forwarding 初值。
  - loop region 中除目标 RMW store 外若有其他 store，直接拒绝，避免未知 alias 下错误提升。
  - pass 放在 `combineShiftRemAdds` 后、block-local scalar cleanup / RMW address split / DCE 前，让后续清理吃到新 phi/update 形态。
- `compiler/tests/test_o1_optimizations.py`
  - 新增 `test_loop_local_exact_address_rmw_is_promoted_to_scalar_accumulator`
  - 新增 `test_loop_local_exact_address_rmw_uses_preheader_store_as_initial_value`
  - 新增 `test_loop_local_rmw_with_extra_store_is_not_promoted`

fresh 验证：

- J3 targeted -> `Ran 1 test in 7.833s ... OK`
- J3 zero-forwarding 正例 + 原正例 -> `Ran 2 tests in 15.714s ... OK`
- J3 extra-store negative guard -> `Ran 1 test in 8.397s ... OK`
- J1/J2/J3 related slice -> `Ran 11 tests in 82.384s ... OK`
- `cmake --build /tmp/arm_xjx_build && cp /tmp/arm_xjx_build/compiler compiler/build/compiler` -> `[100%] Built target compiler`
- `functional/functional/*.sy -O1` -> `summary: 100/100 passed`
- `functional/h_functional/*.sy -O1` -> `summary: 40/40 passed`

`benchmarks/j3_rmw_accum_quick` repeat-1 triplet：

| Case | Ours ms | O2 ms | O3 ms | Score vs O2 | Score vs O3 | Status |
|---|---:|---:|---:|---:|---:|---|
| `01_mm1` | 44961.481 | 11170.481 | 9006.381 | 24.845 | 20.031 | ok |
| `matmul1` | 49706.207 | 33471.515 | 13526.357 | 67.339 | 27.213 | ok |
| `many_mat_cal-1` | 60063.049 | 31515.005 | 37791.137 | — | — | ours timeout |
| `transpose0` | 10726.400 | 1307.101 | 855.531 | 12.186 | 7.976 | ok |
| `sl1` | 26843.358 | 2284.824 | 1928.556 | 8.512 | 7.184 | ok |
| `h-5-01` | 32660.889 | 10706.930 | 11271.553 | 32.782 | 34.511 | ok |

结论：J3 的 correctness 和 IR 形态已闭环，且修补了一个会影响后续 SCEV 的 CFG/alias 传播边界；但 repeat-1 quick 没有让矩阵簇产生数量级改善，`many_mat_cal-1` 仍是 ours timeout。下一步继续 J4：优先处理 fill idiom 和严格 loop fusion，让 repeated matrix ops 的初始化/清零/连续同界循环先降下来，再进入 J5 后端 addressing/madd/msub 闭环。

## 18. Phase J4：Fill Idioms + Strict Loop Fusion（2026-05-16）

目标：把 `many_mat_cal` 暴露出的固定/动态行填充和连续同界循环转成通用优化。参考 `reference/analysis/many_mat_cal/analysis.md` 的 `memset(-1)`、循环合并方向，以及 `T202500000205464-2455/src/pre-opt/Fusion.cpp` 的严格 fusion 边界：相同 start/stop/step、无 impure call、内存基址/下标可证明。

实现：

- `compiler/src/opt/pass_manager.cpp`
  - 将 dynamic fill recognizer 从 zero-only 推广为 repeated-byte int fill。
  - 对 `GEP(base, i * stride)` 后接 `GEP(row_base, j)` 的嵌套行填充形态，生成 `MemSet(base, byte_count, fill_byte)`；fill byte 为 0 时仍走 `MemZero`。
  - 继续拒绝非 byte-repeat 值、非零 init、非单位步长、额外 store、call/syscall 和非连续 final index。
  - 新增严格相邻同界 loop fusion：只处理 zero-init、unit-step、same dynamic bound、single-block body、无 call/syscall、跨循环内存 root 无 read/write 冲突的相邻 loops。
  - fusion 会把第二个 loop preheader 中的常量/`GlobalAddr` setup 前移到第一个 preheader，把第二个 body 的无副作用内存/标量操作插入第一个 body 的 step 前，并让第一个 loop exit 直达第二个 loop exit；随后 prune unreachable blocks。
- `compiler/tests/test_o1_optimizations.py`
  - 新增 `test_nested_dynamic_byte_pattern_fill_loop_becomes_memset`
  - 新增 `test_nested_dynamic_byte_pattern_fill_memset_preserves_runtime`
  - 新增 `test_adjacent_same_bound_disjoint_loops_are_fused`
  - 新增 `test_adjacent_loop_fusion_rejects_mismatched_bounds`
  - 新增 `test_adjacent_loop_fusion_rejects_cross_loop_memory_dependency`
  - 新增 `test_adjacent_loop_fusion_preserves_runtime`

fresh 验证：

- J4 fill/fusion targeted slice -> `Ran 11 tests in 43.956s ... OK`
- fusion dependency guard slice -> `Ran 3 tests in 34.557s ... OK`
- `cmake --build /tmp/arm_xjx_build && cp /tmp/arm_xjx_build/compiler compiler/build/compiler` -> `[100%] Built target compiler`
- `functional/functional/*.sy -O1` -> `summary: 100/100 passed`
- `functional/h_functional/*.sy -O1` -> `summary: 40/40 passed`
- `many_mat_cal-1` asm 证据：`/tmp/many_mat_cal_j4_fill.s` 出现 2 个 `bl memset`

`benchmarks/j4_fill_fusion_quick` repeat-1 triplet：

| Case | Ours ms | O2 ms | O3 ms | Score vs O2 | Score vs O3 | Status |
|---|---:|---:|---:|---:|---:|---|
| `01_mm1` | 51783.078 | 7463.165 | 6873.916 | 14.412 | 13.274 | ok |
| `matmul1` | 58372.304 | 16482.440 | 16050.976 | 28.237 | 27.498 | ok |
| `many_mat_cal-1` | 60062.934 | 33193.950 | 37225.422 | — | — | ours timeout |
| `transpose0` | 12734.397 | 1492.081 | 1027.057 | 11.717 | 8.065 | ok |
| `sl1` | 31767.834 | 4433.877 | 2664.969 | 13.957 | 8.389 | ok |
| `h-5-01` | 38436.213 | 12604.472 | 14101.013 | 32.793 | 36.687 | ok |

结论：

- J4 是正确且通用的基础块，确实让真实 `many_mat_cal-1` 生成了 row `memset`。
- 但 repeat-1 quick 显示 `many_mat_cal-1` 仍 timeout，矩阵簇主差距还在 inner-loop addressing、寄存器/栈流量、mul/add 指令选择和更深的 loop-body value recurrence。
- 下一步进入 J5：后端 addressing 和 `madd/msub` 指令选择闭环。这里要继续参考 `T202500000205464-2455` 的 StrengthReduct/PostIncr 思路和 `arm_136` 的矩阵 asm 分析，但只迁移结构化通用 lowering，不做样例专项。

## 19. Phase J5：Backend Addressing / Instruction Selection Closure（2026-05-16）

目标：收住 J2/J3/J4 暴露出来的后端基本缺口：单用 GEP 直接内存 lowering、常量索引 immediate offset、`madd/msub` 融合与 fused-load 链接。该阶段继续只做 AArch64 通用 lowering，不按样例名或变量名触发。

实现：

- `compiler/src/lir/codegen.cpp`
  - 新增常量索引 `GEP -> Load/Store` immediate-offset lowering。
  - runtime index 继续使用 `[x9,w10,uxtw #2]`，不改变已有扩展语义。
  - direct memory `ldr/str [base,#imm]` 使用 AArch64 unsigned scaled offset 范围。
  - 非 fused GEP 地址物化只在 `add x8,x9,#imm` 可编码时使用 immediate；否则回退到 scaled register address generation。
  - 保持已有 `Mul -> Add/Sub` 的 `madd/msub` 融合，并新增 fused-load 场景测试钉住它。
- `compiler/tests/test_o1_optimizations.py`
  - 新增 `test_const_index_gep_load_uses_immediate_offset`
  - 新增 `test_const_index_gep_store_uses_immediate_offset`
  - 新增 `test_const_index_gep_immediate_offset_preserves_runtime`
  - 新增 `test_large_const_row_gep_falls_back_when_add_immediate_cannot_encode`
  - 新增 `test_loaded_mul_add_is_emitted_as_madd_without_reload`
  - 新增 `test_loaded_mul_sub_is_emitted_as_msub_without_reload`

调试记录：

- 初版把 memory scaled-offset 范围误用于普通 `add x8,x9,#imm`，导致 public functional 的 `84_long_array2.sy`、`88_many_params2.sy` 汇编失败：`Error: immediate out of range`。
- 根因是 AArch64 `ldr/str` unsigned scaled offset 与 `add` immediate 的编码范围不同。
- 修复后为 large const row GEP 加回归，确保不能用 `add` immediate 的场景会回退。

fresh 验证：

- J5 backend slice -> `Ran 17 tests in 1.484s ... OK`
- const-index/fallback focused slice -> `Ran 6 tests in 0.717s ... OK`
- `cmake --build /tmp/arm_xjx_build && cp /tmp/arm_xjx_build/compiler compiler/build/compiler` -> `[100%] Built target compiler`
- `functional/functional/*.sy -O1` 初跑暴露 assembler failure，修复后 -> `summary: 100/100 passed`
- `functional/h_functional/*.sy -O1` -> `summary: 40/40 passed`

`benchmarks/j5_backend_closure_quick` repeat-1 triplet：

| Case | Ours ms | O2 ms | O3 ms | Score vs O2 | Score vs O3 | Status |
|---|---:|---:|---:|---:|---:|---|
| `01_mm1` | 46079.627 | 6963.003 | 6721.366 | 15.111 | 14.586 | ok |
| `matmul1` | 48558.381 | 15434.606 | 15978.479 | 31.786 | 32.906 | ok |
| `many_mat_cal-1` | 60062.360 | 37538.706 | 42122.313 | — | — | ours timeout |
| `transpose0` | 14706.233 | 1690.816 | 1157.866 | 11.497 | 7.873 | ok |
| `sl1` | 37802.771 | 3130.163 | 2766.874 | 8.280 | 7.319 | ok |
| `h-5-01` | 39385.795 | 13552.801 | 14079.174 | 34.410 | 35.747 | ok |

asm 证据：

- `many_mat_cal-1` 仍有 2 个 `bl memset`。
- `01_mm1` 当前仍没有 `madd`，说明 hot IR 没有形成后端可直接融合的邻接 `Mul -> Add/Sub` 链。

结论：

- J5 修掉了一个真实后端 encoding gap，并把 direct memory lowering 的语义边界补严。
- 但 P1 矩阵簇的数量级差距仍不在单个 codegen peephole；下一步 Phase J audit 之后，应把“IR/value recurrence canonicalization、循环旋转/计数、寄存器/栈流量削减”作为后续矩阵大块种子，或按全量优先级切到 K1 的递归/深调用簇。

## 20. Phase J6 Audit（2026-05-16）

审计目标：确认 Phase J 的矩阵/loop/SCEV/backend 联动块在正确性、性能数据、asm 证据、合规边界和下一阶段种子上闭环。

审计中发现并修复的问题：

1. `%2 == 1` bit-test lowering 的 signed remainder 语义问题
   - 失败：`test_recursive_modmul_helper_falls_back_for_negative_multiplier`，`mulmod(5, -7)` 从期望 `0` 变成 `35`。
   - 根因：此前 `%2` branch-chain lowering 同时允许 compare against `0` 和 `1`。`x % 2 == 0` / `!= 0` 可用最低位判断；但 `x % 2 == 1` 对负奇数不等价，因为 C/SysY signed remainder 中 `-7 % 2 == -1`，最低位仍为 1。
   - 修复：`matchRemTwoCompareZero` 只允许 compare constant 为 `0`。新增 `test_mod_two_compare_one_preserves_signed_remainder_semantics`。

2. loop-invariant `GlobalAddr` 旧测试断言过期
   - 失败：`test_loop_invariant_globaladdr_is_hoisted_out_of_loop`。
   - 根因：J4/J5 后更强的 zero-fill idiom 会把该手写 IR 直接改成 `MemZero` 并删除 loop body；旧测试要求 `body` 必须存在。
   - 修复：测试现在接受两种合法结果：若 body 仍存在，则其中不能有 `GlobalAddr`；若 body 被删除，则必须看到 `MemZero`。

fresh audit 验证：

- Full O1 optimization unittest:
  `rtk proxy bash -lc 'cd compiler && python3 -m unittest tests.test_o1_optimizations.O1OptimizationAsmTest'`
  -> `Ran 185 tests in 647.397s ... OK`
- `functional/functional/*.sy -O1` -> `summary: 100/100 passed`
- `functional/h_functional/*.sy -O1` -> `summary: 40/40 passed`
- `benchmarks/j5_backend_closure_quick` 保留为 Phase J matrix triplet quick。
- `benchmarks/j6_anchor_regression_quick` 作为 anchor regression triplet quick。

Anchor regression quick：

| Case | Ours ms | O2 ms | O3 ms | Score vs O2 | Score vs O3 | 结论 |
|---|---:|---:|---:|---:|---:|---|
| `conv2d-1` | 251.740 | 645.041 | 705.819 | 256.234 | 280.377 | 仍显著领先 |
| `fft0` | 1465.311 | 4739.564 | 4930.803 | 323.451 | 336.502 | 仍显著领先 |
| `huffman-01` | 27454.860 | 37746.221 | 36781.323 | 137.485 | 133.970 | 仍领先 |
| `crypto-1` | 404.914 | 89.533 | 99.997 | 22.112 | 24.696 | 后续 bit/rotate 簇 |
| `crc1` | 41.167 | 25.240 | 19.475 | 61.311 | 47.307 | 后续 bit/rotate 簇 |

Phase J 总结：

- 已完成 loop/SCEV-lite 基础、affine address recurrence 扩展、loop-local RMW accumulator、dynamic byte-pattern fill、strict adjacent loop fusion、direct memory/backend immediate offset。
- correctness 稳定性已通过全 O1 单测和功能套件审计。
- `many_mat_cal-1` 已生成 row `memset`，但仍 timeout；`01_mm1/matmul1/sl1/transpose0/h-5-01` 仍有数量级 gap。
- `01_mm1` representative asm 当前仍没有 `madd`，说明后端融合已有能力但 hot IR 没形成合适邻接链，后续矩阵大收益要回到 IR/value recurrence canonicalization、loop rotation/countdown、寄存器/栈流量削减，而不是单独继续堆 codegen peephole。

下一阶段种子：

1. **Phase K1: Tail / Deep Recursion Elimination**
   - 覆盖 `h-1` family。
   - 这是全量审计里独立且严重的 P2 family，联动风险低于继续深挖 P1。
   - 结构化实现：只匹配 self tail call，参数更新后跳回函数入口，不按函数名触发。

2. **Phase K2: Bit Loop / Rotate Cluster**
   - 覆盖 `crypto`、`crc`，同时保护 `huffman` 已领先状态。
   - 修正 `%2` signed semantic 经验要保留：bit trick 只在语义严格等价时启用。

3. **Phase L seed: Matrix IR Canonicalization v2**
   - 回到 P1 时不再做单点 codegen，而是做 loop rotation/countdown、scalarized inner accumulators、address/value recurrence 更深规范化，为 `madd`、post-index-like lowering 和 unroll/vector-lite 创造 IR 条件。

## 21. Phase K1：Structural Tail Recursion + Proven Helper Inline（2026-05-16）

计划文档：`docs/superpowers/plans/2026-05-16-phase-k-tailrec-bit-rotate-roadmap.md`。

目标：处理全量审计中的 P2 `h-1` 深递归家族。该阶段不按 `fun` 或样例名触发，只识别通用 HIR 结构：同函数自调用、参数类型/个数匹配、调用结果被直接 `Ret` 返回、所有自调用都在尾部位置。

实现：

- `compiler/src/opt/pass_manager.cpp`
  - 新增 `rewriteSelfTailRecursions`。
  - K1 只处理非 void、非数组返回，参数为标量 `int/float` 的自尾递归函数。
  - 每个 `return self(args...)` 改写为先把参数表达式复制到临时，再并行 `Store` 到参数 slot，最后跳回 `entry.tailrec.loop`。
  - 原 entry 保留 ABI 参数 alloca/store，一次性跳入 loop entry，避免每轮重放 ABI 参数初始化。
  - 新增 `inlineSelfTailRecHelperCalls`，仅内联本轮已被结构化 TRE 证明过的 helper；普通 branching helper 和非尾递归不进入此路径。
  - helper inline 会 remap 所有 label/register，并把多个 cloned return 通过 continuation `Phi` 合成原 call result，避免 SSA 多定义。
- `compiler/src/lir/codegen.cpp`
  - 修复 `simplifyCopyChainsForCodegen` 的 alias 失效边界：当某个 vreg 被重新定义时，所有以它为 key 或 value 的旧 copy alias 都必须删除。
  - 该 bug 由 K1 的参数 swap / phi lowering 暴露；不修会把并行 copy 退化成错误顺序。
- `compiler/tests/test_o1_optimizations.py`
  - 新增 `test_self_tail_recursion_is_rewritten_to_loop`
  - 新增 `test_self_tail_recursion_preserves_parallel_parameter_updates`
  - 新增 `test_self_tail_recursion_with_multiple_returns_preserves_runtime`
  - 新增 `test_non_tail_recursive_call_is_not_rewritten`

调试记录：

- 初始红灯：`sum_down` 自尾递归 asm 仍有 `bl sum_down`。
- TRE-only 版本 correctness 通过，但 `main` hot loop 仍有 `bl fun`；`benchmarks/k1_tailrec_quick` 中 `h-1-01` 仍 timeout，`h-1-02/03` 平均分约 `33`。
- helper inline 初版将多个 cloned `Ret` 都写到原 call dest，破坏 SSA 唯一定义，导致 h-1 小输入 `lim=10` 输出 `70` 而参考为 `48`；已改为 return temp + continuation `Phi`。
- 另一个交互 bug 是 codegen copy-chain alias 没在 vreg redefine 时失效，`gcd_like(b, a % b)` 这类并行参数更新曾输出 `0`；已在 codegen 层修复。

fresh 验证：

- K1/递归/copy-chain focused slice：
  `rtk proxy bash -lc 'cmake --build /tmp/arm_xjx_build && cp /tmp/arm_xjx_build/compiler compiler/build/compiler && cd compiler && python3 -m unittest tests.test_o1_optimizations.O1OptimizationAsmTest.test_self_tail_recursion_is_rewritten_to_loop tests.test_o1_optimizations.O1OptimizationAsmTest.test_self_tail_recursion_preserves_parallel_parameter_updates tests.test_o1_optimizations.O1OptimizationAsmTest.test_self_tail_recursion_with_multiple_returns_preserves_runtime tests.test_o1_optimizations.O1OptimizationAsmTest.test_non_tail_recursive_call_is_not_rewritten tests.test_o1_optimizations.O1OptimizationAsmTest.test_branching_helper_is_not_inlined tests.test_o1_optimizations.O1OptimizationAsmTest.test_o1_preserves_phi_predecessor_labels_after_trivial_block_collapse tests.test_o1_optimizations.O1OptimizationAsmTest.test_loop_local_parallel_updates_preserve_runtime_under_o1 tests.test_o1_optimizations.O1OptimizationAsmTest.test_recursive_modmul_helper_falls_back_for_negative_multiplier'`
  -> `Ran 8 tests in 17.838s ... OK`
- `functional/functional/*.sy -O1` -> `summary: 100/100 passed`
- `functional/h_functional/*.sy -O1` -> `summary: 40/40 passed`
- h-1 小输入 sanity：`lim=1/2/3/4/5/10/20/50/100/1000` 输出与参考 C `-O0` 一致。
- asm 证据：`h-1-01` 最终 asm `grep -c "bl fun"` 为 `0`，并出现 `tailrec.inline` blocks；`%2` 分支有 `tbnz`。

`benchmarks/k1_tailrec_inline_fixed_quick` repeat-1 triplet：

| Case | Ours ms | O2 ms | O3 ms | Score vs O2 | Score vs O3 | Status |
|---|---:|---:|---:|---:|---:|---|
| `h-1-01` | 55480.128 | 22660.426 | 22130.539 | 40.844 | 39.889 | ok |
| `h-1-02` | 4536.889 | 1923.288 | 1957.134 | 42.392 | 43.138 | ok |
| `h-1-03` | 24908.961 | 10285.150 | 10243.489 | 41.291 | 41.124 | ok |

结论：

- K1 把 `h-1` 从 timeout/mismatch 边缘拉回全部可评分，平均分约 `41.5`。
- 与 O2/O3 仍有约 `2.4x` gap。后续若继续深挖 h-1，应优先看 inlined loop 的参数 slot 栈流量、global `lim` load、`%1000000007` loop accumulation 和 branch layout。
- 按 Phase K 计划，下一步进入 K2：bit loop / rotate / branch idiom cluster，覆盖 `crypto`、`crc`，同时保护 `huffman`。
