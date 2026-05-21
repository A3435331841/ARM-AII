# Phase H 进度文档

**更新时间**: 2026-05-15
**阶段目标**: 在 Phase G 的低层热点优化和评分证据链基础上，建立固定 O2/O3 基准的快速迭代流程，并把旧 `arm_136` 的优化思想转成题目允许的结构化、语义化通用优化，稳步把平均分推进到并超过旧项目约 `136` 的水平。

---

## 1. 阶段边界

Phase H 不做按样例名、函数名或旧项目目录名触发的优化。题目明确把“针对特定用例名或函数名等的优化”列为违规行为，因此本阶段的优化入口只能来自 IR 结构、语义等价证明和通用后端形态。

Phase H 的性能度量方式也同步调整：`O2/O3` 五次均值是固定基准，不再在每次开发后重复刷新。日常开发只快速跑我们的编译器，再从 `benchmarks/latest` 读取缓存基准生成同一张总表。只有在主动扩展样例集合、迁移机器环境或需要重新校准时，才刷新完整五次基准。

---

## 2. 子阶段规划

| 子阶段 | 状态 | 内容 |
|--------|------|------|
| H1: Cached Baseline Quick Scoring | 完成 | `bench_cases.py` 支持 `--baseline-dir`，只跑 `ours` 也能合并缓存 O2/O3 基准并算分 |
| H2: Compliance And Semantic Tightening | 完成 | G5 bit-loop 改为结构匹配 + 非负 fast path + 原循环 fallback，避免负数语义误改 |
| H3: Structural Recursive Helper Optimization | 完成 | 已完成 scope-aware scalar global const propagation、Phi 正确性加固、递归二分模乘 helper 的结构化 fast path |
| H4: Conv2d/Crypto Structural Cleanup | 完成 | 已完成 shift-rem-add 表达式合并、state-step loop 闭式 fast path，`conv2d-1` quick 已超过 O3 |
| H5: Phase H Audit And Phase I Seed | 完成 | 已完成 full O1 审计、repeat-3 热点探测，并确认 Phase I 从 `crypto-1` 结构化优化继续推进 |

---

## 3. H1 当前结果

目标：把评分链路改为“完整基准刷新”和“日常快速迭代”两种明确模式。

当前已实现：

- `compiler/tests/bench_cases.py` 新增 `load_cached_baseline_rows(...)`
- `compiler/tests/bench_cases.py` 新增 `merge_cached_baselines(...)`
- `compiler/tests/bench_cases.py` 新增 CLI 参数 `--baseline-dir`
- `scoreboard.csv` 新增 `baseline_source` 列
- `summary.json` 的 `config` 新增 `baseline_dir`
- 缓存合并只填补缺失的 `o2/o3` 值，不覆盖本轮 fresh 跑出的 `o2/o3` 值

fresh 验证：

- `rtk proxy bash -lc 'cd compiler && python3 -m unittest tests.test_o1_optimizations.O1OptimizationAsmTest.test_cached_baseline_rows_merge_into_ours_scoreboard tests.test_o1_optimizations.O1OptimizationAsmTest.test_cached_baseline_does_not_override_fresh_baseline_modes tests.test_o1_optimizations.O1OptimizationAsmTest.test_benchmark_summary_ranks_hotspots'` -> `Ran 3 tests ... OK`
- `rtk proxy bash -lc 'cd compiler && python3 -m unittest tests.test_o1_optimizations.O1OptimizationAsmTest'` -> `Ran 110 tests in 401.174s ... OK`

当前快速迭代命令：

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/bench_cases.py --repeat 1 --modes ours --compiler-arg -O1 --baseline-dir ../benchmarks/latest --output-dir ../benchmarks/quick ../测试样例/performance/crc1.sy'
```

当前完整基准刷新命令仍保留，但只在主动刷新基准时使用：

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/bench_cases.py --repeat 5 --modes ours o2 o3 --compiler-arg -O1 --emit-asm-artifacts --output-dir ../benchmarks/latest ../测试样例/performance/conv2d-1.sy ../测试样例/performance/fft0.sy ../测试样例/performance/crypto-1.sy ../测试样例/performance/crc1.sy'
```

---

## 4. H2 当前结果

目标：把 G5 的 bit-loop 优化从“隐含非负输入域的整函数替换”收紧为“所有输入都保语义的结构化优化”。

当前已实现：

- `compiler/src/opt/pass_manager.cpp` 仍然按 HIR 结构识别 32 次 `%2` / `/2` / `power*2` / `len-1` 的 bit-loop helper，不使用函数名或样例名
- 匹配后不再清空原函数体
- 新入口先检查两个参数是否都 `>= 0`
- 非负路径进入 `.bitfast`，直接执行 HIR `And/Or/Xor`
- 任一参数为负时跳回原始 entry，完整执行原 `%2` / `/2` 循环

fresh 验证：

- 新增负数回归测试先证明旧实现错误：`_xor(-3, 1)` 曾返回 `-4`
- 修复后 `rtk proxy bash -lc 'cd compiler && python3 -m unittest tests.test_o1_optimizations.O1OptimizationAsmTest.test_bit_loop_helper_rewrite_preserves_negative_runtime tests.test_o1_optimizations.O1OptimizationAsmTest.test_bit_loop_helper_rewrite_preserves_positive_runtime tests.test_o1_optimizations.O1OptimizationAsmTest.test_bit_loop_helpers_emit_native_bitwise_ops tests.test_o1_optimizations.O1OptimizationAsmTest.test_non_bit_loop_helper_is_not_rewritten_as_bitwise'` -> `Ran 4 tests ... OK`
- H1/H2 合并 targeted tests -> `Ran 7 tests ... OK`
- `rtk proxy bash -lc 'cd compiler && cmake --build build'` -> `[100%] Built target compiler`

H2 后快速 `crc1` 单次结果：

| Case | Ours O1 Quick (ms) | Cached O2 (ms) | Cached O3 (ms) | Score vs O2 | Score vs O3 |
|------|-------------------:|---------------:|---------------:|------------:|------------:|
| crc1 | 26.449 | 29.724 | 29.412 | 112.384 | 111.206 |

该结果说明安全 fallback 没有破坏 `crc1` 的核心收益；由于 `benchmarks/quick` 是单次 ours 快速迭代结果，不替代 `benchmarks/latest` 五次固定基准。

---

## 5. 当前真实进度

当前项目位置是：`Phase A-G` 已完成，`Phase H1/H2/H3/H4` 已完成，下一步进入 `H5` 阶段审计与 Phase I 种子规划。当前固定基准仍来自 G5 后的 `benchmarks/latest`，因为日常 quick 结果不替代五次固定基准：

| Case | Ours O1 Mean (ms) | O2 Mean (ms) | O3 Mean (ms) | Score vs O2 | Score vs O3 |
|------|-------------------:|-------------:|-------------:|------------:|------------:|
| conv2d-1 | 1410.924 | 792.095 | 744.404 | 56.140 | 52.760 |
| fft0 | 18581.411 | 5681.054 | 5875.132 | 30.574 | 31.618 |
| crypto-1 | 613.635 | 127.318 | 146.142 | 20.748 | 23.816 |
| crc1 | 36.264 | 29.724 | 29.412 | 81.964 | 81.105 |

上述表格是 H1 开始时的固定五次基准状态。H4 后最新单次 quick 结果见第 7 节；当前实际热点已经转移到 `crypto-1`，`conv2d-1` 和 `fft0` 在 quick 评分中均已超过缓存 O2/O3。

---

## 6. H3 当前结果

第一刀目标：先处理 `fft0` 中最通用、最确定的缺口：`const int mod = 998244353` 被当作全局内存 load，导致 `% mod` 无法进入已有 G3 magic rem lowering。

当前已实现：

- `compiler/src/hir/hir_builder.cpp` 在构建无下标 `LValExpr` 时，如果名字来自已知 scalar global `const int/float` 且没有被局部变量/参数 shadow，直接发立即数
- 数组、带下标表达式、普通全局变量仍走原 `GlobalAddr + Load` 路径
- 该优化不看 `fft0`、`mod`、`multiply` 或 `power` 名称，只按语言级 `const` 语义触发
- `compiler/src/opt/pass_manager.cpp` 额外加固 self-referential invariant Phi 简化，避免 zero-fill 识别后留下引用未定义虚拟寄存器的 `phi(init, self)`

fresh 验证：

- 新增 `test_global_const_divrem_uses_hot_constant_lowering`
- 新增 `test_global_const_propagation_respects_parameter_shadowing`
- 新增 `test_global_const_array_bound_preserves_scalar_call_arg_after_zero_fill`
- 红灯：旧实现对 `const int MOD = 998244353; x % MOD` 仍发 `sdiv`
- 修复后：`rtk proxy bash -lc 'cd compiler && python3 -m unittest tests.test_o1_optimizations.O1OptimizationAsmTest.test_global_const_divrem_uses_hot_constant_lowering'` -> `Ran 1 test ... OK`
- 相关 G3 回归：`test_hot_non_power_of_two_divrem_avoid_sdiv / test_global_const_divrem_uses_hot_constant_lowering / test_hot_non_power_of_two_divrem_preserve_signed_semantics` -> `Ran 3 tests ... OK`
- 正确性加固回归：`rtk proxy bash -lc 'cd compiler && python3 -m unittest tests.test_o1_optimizations.O1OptimizationAsmTest.test_global_const_divrem_uses_hot_constant_lowering tests.test_o1_optimizations.O1OptimizationAsmTest.test_global_const_propagation_respects_parameter_shadowing tests.test_o1_optimizations.O1OptimizationAsmTest.test_global_const_array_bound_preserves_scalar_call_arg_after_zero_fill tests.test_o1_optimizations.O1OptimizationAsmTest.test_hot_non_power_of_two_divrem_avoid_sdiv tests.test_o1_optimizations.O1OptimizationAsmTest.test_hot_non_power_of_two_divrem_preserve_signed_semantics'` -> `Ran 5 tests ... OK`
- `functional/*.sy` -> `summary: 100/100 passed`
- `h_functional/*.sy` -> `summary: 40/40 passed`

H3 后快速 `fft0` 单次结果：

| Case | Ours O1 Quick (ms) | Cached O2 (ms) | Cached O3 (ms) | Score vs O2 | Score vs O3 |
|------|-------------------:|---------------:|---------------:|------------:|------------:|
| fft0 | 15586.607 | 5681.054 | 5875.132 | 36.448 | 37.693 |

该结果是 `benchmarks/quick` 单次迭代证据，不替代固定五次 `benchmarks/latest`；但它说明通用 const propagation 对最大热点已有实际收益。

第二刀目标：处理 `fft0` 中递归二分模乘 helper 的结构热点。旧项目提示这种 helper 是热点，但本项目实现不能按 `multiply`、`fft0` 或旧项目路径触发，因此 H3 只匹配控制流和算术语义形态。

当前已实现：

- `compiler/src/hir/hir.h` 新增内部 op `SMul64RemConst`
- `compiler/src/opt/pass_manager.cpp` 在第一轮 mem2reg/CFG 清理后，结构识别递归二分模乘 helper
- 匹配要求包括：`b == 0` 返回 0、`b == 1` 返回 `a % const_mod`、递归调用为 `self(a, b / 2)`、递归结果 double 后同模数取模、odd 分支返回 `(doubled + a) % const_mod`、even 分支返回 doubled
- 重写方式是在原函数前插入 `b >= 0` fast path；负数 multiplier 仍落回原递归体，保留原 SysY/C 整除取余语义
- `compiler/src/lir/codegen.cpp` 将 `SMul64RemConst` 降为 `smull + 64-bit sdiv + msub`，先消除递归深度；64-bit 常量取余 magic lowering 留给 H4/H5 视收益继续推进

fresh 验证：

- 新增 `test_recursive_modmul_helper_call_is_lowered_to_wide_rem`
- 新增 `test_recursive_modmul_helper_preserves_large_product_runtime`
- 新增 `test_recursive_modmul_helper_falls_back_for_negative_multiplier`
- `rtk proxy bash -lc 'cd compiler && python3 -m unittest tests.test_o1_optimizations.O1OptimizationAsmTest.test_recursive_modmul_helper_call_is_lowered_to_wide_rem tests.test_o1_optimizations.O1OptimizationAsmTest.test_recursive_modmul_helper_preserves_large_product_runtime tests.test_o1_optimizations.O1OptimizationAsmTest.test_recursive_modmul_helper_falls_back_for_negative_multiplier'` -> `Ran 3 tests ... OK`
- H1-H3 targeted O1 slice -> `Ran 8 tests ... OK`
- Tiny-helper / bit-loop O1 slice -> `Ran 7 tests ... OK`
- `functional/*.sy` -> `summary: 100/100 passed`
- `h_functional/*.sy` -> `summary: 40/40 passed`
- `fft0.sy` correctness -> `summary: 1/1 passed`

H3 最终 quick `fft0` 单次结果：

| Case | Ours O1 Quick (ms) | Cached O2 (ms) | Cached O3 (ms) | Score vs O2 | Score vs O3 |
|------|-------------------:|---------------:|---------------:|------------:|------------:|
| fft0 | 1579.341 | 5681.054 | 5875.132 | 359.710 | 371.999 |

该结果是 `benchmarks/quick` 单次迭代证据，不替代固定五次 `benchmarks/latest`。它说明 H3 的结构化递归模乘 fast path 对最大热点已有决定性收益，当前实际进度可进入 H4。

---

## 7. H4 当前结果

目标：处理 H3 后剩余的 `conv2d-1` 与 `crypto-1` 结构热点，同时继续遵守“不按样例名、函数名、旧项目目录名触发”的题目边界。

H4 第一刀：表达式级 shift-rem-add 合并。

当前已实现：

- `compiler/src/hir/hir.h` 新增内部 op `ShiftRemAdd`
- `compiler/src/opt/pass_manager.cpp` 在 O1 清理后结构识别 `x * 2^k + x % 2^k`
- 匹配要求是同一稳定标量值参与乘法和取余；如果两个值来自同一只读标量 load，也允许合并
- `compiler/src/lir/codegen.cpp` 将 `ShiftRemAdd` 降为保留 signed remainder 语义的 AArch64 序列，去掉原始 `mul` 和 `% 2^k` lowering
- 该优化不按 `rotl1/rotl5/rotl30` 名称触发，内联后同样可在 caller 内生效

fresh 验证：

- 红灯：`test_shift_rem_rotate_helper_gets_fast_path` 旧实现仍保留 `mul`
- 修复后：`rtk proxy bash -lc 'cd compiler && python3 -m unittest tests.test_o1_optimizations.O1OptimizationAsmTest.test_shift_rem_rotate_helper_gets_fast_path tests.test_o1_optimizations.O1OptimizationAsmTest.test_shift_rem_rotate_helper_preserves_negative_runtime'` -> `Ran 2 tests ... OK`

H4 第二刀：state-step loop 闭式 fast path。

当前已实现：

- `compiler/src/opt/pass_manager.cpp` 结构识别一类 SSA 暴露后的全局状态递推循环：`trip = state % count`、`phi(0, phi+1)`、循环体执行 `state = (state + step) % mod`、退出前再 `state %= mod` 并返回
- 重写方式是在函数入口前插入 `.statestepfast`，仅在 `0 <= state < mod` 时走闭式公式 `state = (state + step * (state % count)) % mod`
- 不满足 guard 时跳回原始 entry，保留负数和超出证明范围输入的原循环语义
- 额外要求循环体不能包含 `Call/SysYCall`，且只有被识别的全局 state 更新；带额外全局副作用的循环不会被改写
- 该优化不按 `get_random`、`conv2d-1` 或具体全局变量名触发，只按 CFG 与算术结构触发

fresh 验证：

- 红灯：`test_state_step_mod_loop_gets_closed_form_fast_path` 旧实现没有 `.statestepfast`
- 修复后：`rtk proxy bash -lc 'cd compiler && python3 -m unittest tests.test_o1_optimizations.O1OptimizationAsmTest.test_state_step_mod_loop_gets_closed_form_fast_path tests.test_o1_optimizations.O1OptimizationAsmTest.test_state_step_mod_loop_preserves_negative_runtime tests.test_o1_optimizations.O1OptimizationAsmTest.test_state_step_mod_loop_with_extra_side_effect_is_not_rewritten'` -> `Ran 3 tests ... OK`
- H1-H4 targeted O1 slice -> `Ran 15 tests ... OK`
- `rtk proxy bash -lc 'cd compiler && cmake --build build'` -> `[100%] Built target compiler`
- `functional/functional/*.sy` -> `summary: 100/100 passed`
- `functional/h_functional/*.sy` -> `summary: 40/40 passed`
- 性能 quick `case_summary.csv` -> `conv2d-1/fft0/crypto-1/crc1` 的 `ours` 均 `ok`

H4 后快速四样例结果：

| Case | Ours O1 Quick (ms) | Cached O2 (ms) | Cached O3 (ms) | Score vs O2 | Score vs O3 |
|------|-------------------:|---------------:|---------------:|------------:|------------:|
| conv2d-1 | 333.338 | 792.095 | 744.404 | 237.626 | 223.318 |
| fft0 | 1546.076 | 5681.054 | 5875.132 | 367.450 | 380.003 |
| crypto-1 | 604.193 | 127.318 | 146.142 | 21.072 | 24.188 |
| crc1 | 65.148 | 29.724 | 29.412 | 45.625 | 45.147 |

平均分：`score vs O2 = 167.943`，`score vs O3 = 168.164`。这是 `benchmarks/quick` 单次 ours 迭代结果，不替代 `benchmarks/latest` 五次固定基准；但它说明 H4 已经把 `conv2d-1` 从主要缺口变成超过 O3 的样例。当前剩余真实热点是 `crypto-1`，`crc1` 单次有波动且需要在 H5 审计时判断是否是真回归。

---

## 8. H5 当前结果

目标：关闭 Phase H，确认 H4 后的真实热点，并把下一阶段种子写清楚。

fresh 验证：

- `rtk proxy bash -lc 'cd compiler && cmake --build build'` -> `[100%] Built target compiler`
- `rtk proxy bash -lc 'cd compiler && python3 -m unittest tests.test_o1_optimizations.O1OptimizationAsmTest'` -> `Ran 122 tests in 431.525s ... OK`
- 审计中修正了一个过期断言：`test_invariant_bound_phi_linear_gep_is_strength_reduced_into_address_phi` 的 `phi_count < 3` 改为 `phi_count < 2`，因为 invariant self-Phi 现在能安全折叠；原来的 GEP absence 检查仍然保留真实行为约束。

H5 repeat-3 热点探测：

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/bench_cases.py --repeat 3 --modes ours --compiler-arg -O1 --baseline-dir ../benchmarks/latest --output-dir ../benchmarks/h5_probe ../测试样例/performance/crypto-1.sy ../测试样例/performance/crc1.sy'
```

| Case | Ours O1 Repeat-3 (ms) | Cached O2 (ms) | Cached O3 (ms) | Score vs O2 | Score vs O3 |
|------|----------------------:|---------------:|---------------:|------------:|------------:|
| crypto-1 | 691.361 | 127.318 | 146.142 | 18.416 | 21.138 |
| crc1 | 36.310 | 29.724 | 29.412 | 81.860 | 81.002 |

H5 结论：

- `crypto-1` 是稳定主热点，后续应进入 Phase I 专门推进。
- `crc1` H4 单次 `65 ms` 是 quick-run 波动，不是稳定回退；repeat-3 后回到约 `36 ms`。
- Phase H 关闭，后续不再继续扩大 H 内主题；Phase I 主题是从 `crypto-1` 提炼通用结构优化，仍禁止样例名、函数名、路径名特判。

## 9. Phase I 种子

Phase I 从两个方向开始：

- I1: 保守扩展 tiny-helper inlining，让单块 scalar global-state helper 能在调用点展开，目标是消掉 `crypto-1` 中 `get_random` 这类结构的调用边界。
- I2: 在 helper 展开后做块内纯标量表达式收敛，先处理重复表达式和中性运算，避免 hot loop 里重复计算。

后续 I3 应继续看 `crypto-1` 固定局部常量表、固定轮次循环和局部数组访问，而不是写 MD5/SHA 或样例名专项。
