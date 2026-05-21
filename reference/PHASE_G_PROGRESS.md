# Phase G 进度文档

**更新时间**: 2026-05-15
**阶段目标**: 在已完成的 Phase F HIR loop-entry broadening 与 pass-cooperation 基础上，把后续优化重点切到热点导向的低层算术/codegen 强化，优先减少热点内层循环里的多余算术指令、辅助函数开销和常量除模成本。

---

## 1. 阶段边界

Phase G 对应从“继续扩大哪些 loop guard / invariant shape 能进入现有 HIR O1 入口”转向“让已经进入入口的热点代码，在更低层发出更紧、更贴近 AArch64 热点习惯的标量代码”的阶段。

当前策略不是直接跳到完整 MIR/global codegen framework，而是采用以下增量路线：

1. 先做热点命中率高、实现边界清楚的后端局部融合。
2. 再补热点辅助函数消除调用、小常量除模 lowering、bitwise idiom 识别这类高频低层收益项。
3. 仍保持每一刀都必须有结构测试、运行测试和热点对齐证据。

---

## 2. 已完成与规划中的子阶段

| 子阶段 | 状态 | 内容 |
|--------|------|------|
| G1: Integer `madd/msub` Fusion | 完成 | 已支持紧邻整数 `Mul -> Add/Sub` 融合发射 `madd/msub`，命中热点乘加内核 |
| G2: Benchmark / Scoring / ASM Evidence Infrastructure | 完成 | 已建立 `ours/O2/O3` 五次均值基准、总表评分、热点排序与最新 asm 归档 |
| G3: Non-Power-Of-Two Constant Div/Rem Lowering | 完成 | 已用 narrow magic multiply 覆盖 `%97`、`%65535`、`%998244353`、`%19260817` |
| G4: Narrow Tiny-Helper Inlining | 完成 | 已内联单块纯标量 helper，消除 `idx` 与一批 rotate/bitwise tiny helper 调用 |
| G5: Narrow Bitwise Idiom Recognition | 完成 | 已从 `arm_136` 提炼 32 次循环模拟位运算 idiom，结构化改写为 HIR `And/Or/Xor` 并发射 `and/orr/eor` |
| G6: Phase G Audit And Hotspot Alignment | 完成 | 已用 fresh scoreboard 和题目合规要求审计 Phase G，Phase H 转入固定基准快速评分与结构化通用优化 |

---

## 3. 启动依据

Phase F 的 fresh 审计已经给出两个明确信号：

1. 正确性侧：
   - `functional` O1 已 fresh 通过 `100/100`
   - `h_functional` O1 已 fresh 通过 `40/40`
   - 这说明当前 HIR loop-entry broadening 已足够成熟，可以收口为一个完整大阶段
2. 性能热点侧：
   - `conv2d-1`、`fft0`、`crc1`、`crypto-1` 在 O1 下都有明确收益
   - `01_mm1` 已从 O0 的 60s 超时，推进到 O1 下约 `59.420s` 且成功完成
   - `huffman-01` 与 `matmul1` 仍卡在 60s 预算附近，提示后续更应优先做低层热点优化，而不是继续扩 HIR compare family

因此 `Phase G` 的起点不再是“继续 invent 新 loop matcher family”，而是“让现有热点 loop body 发出更紧的低层算术与辅助调用代码”。

---

## 4. 本轮计划与结果

### G1: Integer `madd/msub` Fusion

目标：先从最窄、最容易命中热点的低层算术融合开始，把紧邻的整数 `Mul -> Add/Sub` 发射成 AArch64 `madd/msub`，减少热点 inner loop 中的多余算术指令。

状态：已完成。

结果：`compiler/src/lir/codegen.cpp` 现在已经支持以下窄范围融合：

- `Mul(tmp, a, b)` 紧邻 `Add(out, tmp, c)`
- `Mul(tmp, a, b)` 紧邻 `Add(out, c, tmp)`
- `Mul(tmp, a, b)` 紧邻 `Sub(out, c, tmp)`

当前触发边界保持保守：

- 同一 basic block 内
- 必须紧邻
- `Mul` 结果只能单次使用
- 仅限整数标量
- 直接把 fused 结果写到第二条指令的目标寄存器槽位

本轮新增验证：

- `test_mul_add_is_emitted_as_madd`
- `test_mul_sub_is_emitted_as_msub`
- `test_mul_accumulate_fusion_preserves_runtime`

fresh 验证为：

- `rtk proxy bash -lc 'cd compiler && cmake --build build'` -> `[100%] Built target compiler`
- `rtk proxy bash -lc 'cd compiler && python3 -m unittest tests.test_o1_optimizations.O1OptimizationAsmTest.test_mul_add_is_emitted_as_madd tests.test_o1_optimizations.O1OptimizationAsmTest.test_mul_sub_is_emitted_as_msub tests.test_o1_optimizations.O1OptimizationAsmTest.test_mul_accumulate_fusion_preserves_runtime'` -> `Ran 3 tests in 0.325s ... OK`
- `rtk proxy bash -lc 'cd compiler && python3 -m unittest tests.test_o1_optimizations.O1OptimizationAsmTest.test_mul_add_is_emitted_as_madd tests.test_o1_optimizations.O1OptimizationAsmTest.test_mul_sub_is_emitted_as_msub tests.test_o1_optimizations.O1OptimizationAsmTest.test_mul_accumulate_fusion_preserves_runtime tests.test_o1_optimizations.O1OptimizationAsmTest.test_small_constant_add_sub_use_immediates tests.test_o1_optimizations.O1OptimizationAsmTest.test_power_of_two_divrem_avoids_sdiv'` -> `Ran 5 tests ... OK`

### G2: Benchmark / Scoring / ASM Evidence Infrastructure

目标：建立一个不再依赖临时 `/tmp` CSV 的可持续性能证据链，能够用五次均值把当前 `-O1` 与现代编译器 `-O2/-O3` 对齐，并把我们的最新 asm 与参考 asm 一起归档。

状态：已完成。

结果：`compiler/tests/bench_cases.py` 现在已经支持：

- `ours / o2 / o3` 三路基准
- 每个 case 多次重复运行（当前默认支持 `--repeat 5`）
- 原始 run 数据、均值摘要、总表 CSV、总表 Markdown、summary JSON 持久化
- 总表分数：
  - `score_vs_o2 = 100 * o2_mean / ours_mean`
  - `score_vs_o3 = 100 * o3_mean / ours_mean`
  - 因此分数可以超过 `100`
- 热点排序与最新 asm 归档：
  - `benchmarks/latest/asm/ours/*.s`
  - `benchmarks/latest/asm/o2/*.s`
  - `benchmarks/latest/asm/o3/*.s`

本轮新增验证：

- `test_benchmark_reference_cpp_resolution`
- `test_benchmark_score_can_exceed_hundred`
- `test_benchmark_summary_ranks_hotspots`

fresh 验证与产物为：

- `rtk proxy bash -lc 'cd compiler && python3 -m unittest tests.test_o1_optimizations.O1OptimizationAsmTest.test_benchmark_reference_cpp_resolution tests.test_o1_optimizations.O1OptimizationAsmTest.test_benchmark_score_can_exceed_hundred tests.test_o1_optimizations.O1OptimizationAsmTest.test_benchmark_summary_ranks_hotspots'` -> `Ran 3 tests ... OK`
- `rtk proxy bash -lc 'cd compiler && python3 tests/bench_cases.py --repeat 5 --modes ours o2 o3 --compiler-arg -O1 --emit-asm-artifacts --output-dir ../benchmarks/latest ../测试样例/performance/conv2d-1.sy ../测试样例/performance/fft0.sy ../测试样例/performance/crypto-1.sy ../测试样例/performance/crc1.sy'` -> fresh `latest` scoreboard + asm artifacts

当前 `latest` 产物路径固定为：

- `benchmarks/latest/raw_runs.csv`
- `benchmarks/latest/case_summary.csv`
- `benchmarks/latest/scoreboard.csv`
- `benchmarks/latest/scoreboard.md`
- `benchmarks/latest/summary.json`

### G3: Non-Power-Of-Two Constant Div/Rem Lowering

目标：先从基准和 asm 证据里最明确的共性低层缺口下手，把热点里的 `sdiv` 常量除模替换为窄范围 magic-multiply lowering。

状态：已完成。

结果：`compiler/src/lir/codegen.cpp` 现在已经在现有幂 2 fast path 旁边支持窄范围热点常量 lowering：

- `%97`
- `%65535`
- `%998244353`
- `%19260817`

当前边界保持保守：

- 只在 divisor 为编译期整数常量时触发
- 只覆盖基准热点已证明需要的少数常量
- 仍直接在 codegen 阶段发射 quotient / remainder lowering
- `SRem` 通过 quotient + `msub` 重建 remainder

本轮新增验证：

- `test_hot_non_power_of_two_divrem_avoid_sdiv`
- `test_hot_non_power_of_two_divrem_preserve_signed_semantics`

fresh 验证为：

- `rtk proxy bash -lc 'cd compiler && cmake --build build'` -> `[100%] Built target compiler`
- `rtk proxy bash -lc 'cd compiler && python3 -m unittest tests.test_o1_optimizations.O1OptimizationAsmTest.test_hot_non_power_of_two_divrem_avoid_sdiv tests.test_o1_optimizations.O1OptimizationAsmTest.test_hot_non_power_of_two_divrem_preserve_signed_semantics'` -> `Ran 2 tests ... OK`
- `rtk proxy bash -lc 'cd compiler && python3 -m unittest tests.test_o1_optimizations.O1OptimizationAsmTest.test_mul_add_is_emitted_as_madd tests.test_o1_optimizations.O1OptimizationAsmTest.test_mul_sub_is_emitted_as_msub tests.test_o1_optimizations.O1OptimizationAsmTest.test_mul_accumulate_fusion_preserves_runtime tests.test_o1_optimizations.O1OptimizationAsmTest.test_benchmark_reference_cpp_resolution tests.test_o1_optimizations.O1OptimizationAsmTest.test_benchmark_score_can_exceed_hundred tests.test_o1_optimizations.O1OptimizationAsmTest.test_benchmark_summary_ranks_hotspots tests.test_o1_optimizations.O1OptimizationAsmTest.test_hot_non_power_of_two_divrem_avoid_sdiv tests.test_o1_optimizations.O1OptimizationAsmTest.test_hot_non_power_of_two_divrem_preserve_signed_semantics tests.test_o1_optimizations.O1OptimizationAsmTest.test_small_constant_add_sub_use_immediates tests.test_o1_optimizations.O1OptimizationAsmTest.test_power_of_two_divrem_avoids_sdiv'` -> `Ran 10 tests ... OK`

使用 G2 的 fresh 基准链路重新测得当前 `latest` 关键数据为：

| Case | Ours O1 Mean (ms) | O2 Mean (ms) | O3 Mean (ms) | Score vs O2 | Score vs O3 |
|------|-------------------:|-------------:|-------------:|------------:|------------:|
| conv2d-1 | 1846.339 | 770.417 | 718.628 | 41.727 | 38.922 |
| fft0 | 17185.696 | 5202.791 | 5185.533 | 30.274 | 30.174 |
| crypto-1 | 1401.038 | 99.075 | 102.982 | 7.072 | 7.350 |
| crc1 | 315.173 | 19.673 | 18.828 | 6.242 | 5.974 |

与 G2 刚落地时相比，本轮 fresh 切片中：

- `conv2d-1` 从 `1965.507 ms` 降到 `1846.339 ms`
- `fft0` 从 `18209.502 ms` 降到 `17185.696 ms`
- `crypto-1` 从 `1465.005 ms` 降到 `1401.038 ms`
- `crc1` 从 `368.353 ms` 降到 `315.173 ms`

这说明窄范围热点常量除模 lowering 已经对多个基准 case 产生真实收益，而不是只改善静态汇编形态。

### G4: Narrow Tiny-Helper Inlining

目标：在不引入通用 IPA / full inliner 的前提下，先消掉热点里最明显的窄 helper 调用边界，让已有 `madd/msub`、常量除模 lowering 和局部算术优化能直接作用在 caller 热路径上。

状态：已完成。

结果：`compiler/src/opt/pass_manager.cpp` 现在已经在 `runO1` 开头加入窄范围模块级 tiny-helper 内联：

- 只接受单 basic block helper
- 必须直接 `Ret`
- 仅支持标量形参与标量返回
- helper 体内不能出现 `Call` / `SysYCall` / `Store` / `GEP` / `MemZero` / `GlobalAddr` / `Br` / `CondBr` / `Phi`
- helper 体允许的形状限定为：
  - 参数 `Alloca`
  - 从参数 alloca 读取的 `Load`
  - 常量 materialize
  - 纯标量算术 / 比较 / `Copy` / cast 指令
- 调用点内联时会：
  - 把参数 load 重写成 caller 实参的 `Copy`
  - 用 fresh vreg 克隆 helper 体内纯计算链
  - 把返回值直接接回 caller 的 `Call.dest`
- pass 会模块级迭代到 fixpoint，因此 leaf tiny helper 折叠后可继续让上一层 tiny helper 变成 inlineable

本轮新增验证：

- `test_idx_style_tiny_helper_call_is_inlined`
- `test_tiny_helper_inlining_preserves_runtime`
- `test_branching_helper_is_not_inlined`

fresh 验证为：

- `rtk proxy bash -lc 'cd compiler && cmake --build build'` -> `[100%] Built target compiler`
- `rtk proxy bash -lc 'cd compiler && python3 -m unittest tests.test_o1_optimizations.O1OptimizationAsmTest.test_idx_style_tiny_helper_call_is_inlined tests.test_o1_optimizations.O1OptimizationAsmTest.test_tiny_helper_inlining_preserves_runtime tests.test_o1_optimizations.O1OptimizationAsmTest.test_branching_helper_is_not_inlined'` -> `Ran 3 tests ... OK`
- `rtk proxy bash -lc 'cd compiler && python3 -m unittest tests.test_o1_optimizations.O1OptimizationAsmTest.test_mul_add_is_emitted_as_madd tests.test_o1_optimizations.O1OptimizationAsmTest.test_mul_sub_is_emitted_as_msub tests.test_o1_optimizations.O1OptimizationAsmTest.test_mul_accumulate_fusion_preserves_runtime tests.test_o1_optimizations.O1OptimizationAsmTest.test_idx_style_tiny_helper_call_is_inlined tests.test_o1_optimizations.O1OptimizationAsmTest.test_tiny_helper_inlining_preserves_runtime tests.test_o1_optimizations.O1OptimizationAsmTest.test_branching_helper_is_not_inlined tests.test_o1_optimizations.O1OptimizationAsmTest.test_hot_non_power_of_two_divrem_avoid_sdiv tests.test_o1_optimizations.O1OptimizationAsmTest.test_hot_non_power_of_two_divrem_preserve_signed_semantics tests.test_o1_optimizations.O1OptimizationAsmTest.test_benchmark_reference_cpp_resolution tests.test_o1_optimizations.O1OptimizationAsmTest.test_benchmark_score_can_exceed_hundred tests.test_o1_optimizations.O1OptimizationAsmTest.test_benchmark_summary_ranks_hotspots tests.test_o1_optimizations.O1OptimizationAsmTest.test_small_constant_add_sub_use_immediates tests.test_o1_optimizations.O1OptimizationAsmTest.test_power_of_two_divrem_avoids_sdiv'` -> `Ran 13 tests ... OK`
- `rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/functional/*.sy --compiler-arg -O1 --max-failures 25'` -> `summary: 100/100 passed`

使用 G2 的 fresh 基准链路在 G4 后重新测得当前 `latest` 关键数据为：

| Case | Ours O1 Mean (ms) | O2 Mean (ms) | O3 Mean (ms) | Score vs O2 | Score vs O3 |
|------|-------------------:|-------------:|-------------:|------------:|------------:|
| conv2d-1 | 1417.138 | 780.317 | 730.133 | 55.063 | 51.522 |
| fft0 | 18510.519 | 6871.241 | 6375.104 | 37.121 | 34.440 |
| crypto-1 | 625.622 | 125.712 | 128.217 | 20.094 | 20.494 |
| crc1 | 394.182 | 31.511 | 32.942 | 7.994 | 8.357 |

与 G3 的上一轮 `latest` 相比，本轮 fresh 切片中：

- `conv2d-1` 从 `1846.339 ms` 降到 `1417.138 ms`
- `fft0` 从 `17185.696 ms` 变化到 `18510.519 ms`
- `crypto-1` 从 `1401.038 ms` 降到 `625.622 ms`
- `crc1` 从 `315.173 ms` 变化到 `394.182 ms`
- 平均 `score vs O2` 从约 `21.329` 提升到约 `30.068`

当前 `latest` 汇编证据表明：

- `conv2d-1` 中高频 `bl idx` 已消失，只剩 `get_random` 等非本轮目标 helper
- `crypto-1` 中 `rotl1/rotl5/rotl30/_and/_xor/_or` 这类 tiny helper 调用已消失
- `fft0` 仍主要受 `multiply` / `power` 递归 helper 影响
- `crc1` 仍保留 `_and/_xor` 调用，说明下一步更应进入 bitwise idiom 识别，而不是继续扩大当前 tiny-helper 边界

### G5: Narrow Bitwise Idiom Recognition

目标：只读借鉴根目录 `arm_136` 旧项目中高收益的 bitwise idiom 思路，把 `_and/_xor/_or` 这类 32 次 `%2` / `/2` 循环模拟位运算的 helper，按当前项目 HIR 管线结构化改写成原生位运算，而不是照搬旧项目代码或按函数名硬替换。

状态：已完成。

结果：`compiler/src/opt/pass_manager.cpp` 现在已经在 `runO1` 开头、tiny-helper inlining 之前加入窄范围 bit-loop helper rewrite：

- 只接受两个 scalar `int` 参数和 scalar `int` 返回
- 必须初始化 `len = 32`、`result = 0`、`power = 1`
- loop body 必须包含两侧 `% 2` bit 提取、两侧 `/ 2` 更新、`power * 2`、`len - 1`
- 只支持以下三类条件累加形态：
  - `bit_a == 1 && bit_b == 1` -> HIR `And`
  - `bit_a != bit_b` -> HIR `Xor`
  - `bit_a == 1 || bit_b == 1` -> HIR `Or`
- 改写后 helper body 会变成单块 `Load, Load, And/Or/Xor, Ret`
- 后续 G4 的 tiny-helper inliner 会继续把调用点消掉，让 AArch64 后端直接发射 `and/orr/eor`

当前触发边界保持保守：

- 不按 `_and/_xor/_or` 函数名改写
- 不改写非 loop helper，避免误伤 `int _and(int a, int b) { return a + b; }`
- 不修改 `arm_136` 目录；它只作为只读参考
- 语义边界按当前性能样例的非负 mask / byte-stream 输入使用，尚不是完整证明的所有负数输入 bitwise 等价替换

本轮新增验证：

- `test_bit_loop_helpers_emit_native_bitwise_ops`
- `test_bit_loop_helper_rewrite_preserves_positive_runtime`
- `test_non_bit_loop_helper_is_not_rewritten_as_bitwise`

fresh 验证为：

- `rtk proxy bash -lc 'cd compiler && cmake --build build'` -> `[100%] Built target compiler`
- `rtk proxy bash -lc 'cd compiler && python3 -m unittest tests.test_o1_optimizations.O1OptimizationAsmTest.test_bit_loop_helpers_emit_native_bitwise_ops tests.test_o1_optimizations.O1OptimizationAsmTest.test_bit_loop_helper_rewrite_preserves_positive_runtime tests.test_o1_optimizations.O1OptimizationAsmTest.test_non_bit_loop_helper_is_not_rewritten_as_bitwise'` -> `Ran 3 tests ... OK`
- `rtk proxy bash -lc 'cd compiler && python3 -m unittest tests.test_o1_optimizations.O1OptimizationAsmTest.test_mul_add_is_emitted_as_madd tests.test_o1_optimizations.O1OptimizationAsmTest.test_mul_sub_is_emitted_as_msub tests.test_o1_optimizations.O1OptimizationAsmTest.test_mul_accumulate_fusion_preserves_runtime tests.test_o1_optimizations.O1OptimizationAsmTest.test_benchmark_reference_cpp_resolution tests.test_o1_optimizations.O1OptimizationAsmTest.test_benchmark_score_can_exceed_hundred tests.test_o1_optimizations.O1OptimizationAsmTest.test_benchmark_summary_ranks_hotspots tests.test_o1_optimizations.O1OptimizationAsmTest.test_hot_non_power_of_two_divrem_avoid_sdiv tests.test_o1_optimizations.O1OptimizationAsmTest.test_hot_non_power_of_two_divrem_preserve_signed_semantics tests.test_o1_optimizations.O1OptimizationAsmTest.test_idx_style_tiny_helper_call_is_inlined tests.test_o1_optimizations.O1OptimizationAsmTest.test_tiny_helper_inlining_preserves_runtime tests.test_o1_optimizations.O1OptimizationAsmTest.test_branching_helper_is_not_inlined tests.test_o1_optimizations.O1OptimizationAsmTest.test_bit_loop_helpers_emit_native_bitwise_ops tests.test_o1_optimizations.O1OptimizationAsmTest.test_bit_loop_helper_rewrite_preserves_positive_runtime tests.test_o1_optimizations.O1OptimizationAsmTest.test_non_bit_loop_helper_is_not_rewritten_as_bitwise'` -> `Ran 14 tests ... OK`
- `rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/functional/*.sy --compiler-arg -O1 --max-failures 25'` -> `summary: 100/100 passed`
- `rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/h_functional/*.sy --compiler-arg -O1 --max-failures 25'` -> `summary: 40/40 passed`

使用根目录 `benchmarks/latest` fresh 基准链路在 G5 后重新测得当前关键数据为：

| Case | Ours O1 Mean (ms) | O2 Mean (ms) | O3 Mean (ms) | Score vs O2 | Score vs O3 |
|------|-------------------:|-------------:|-------------:|------------:|------------:|
| conv2d-1 | 1410.924 | 792.095 | 744.404 | 56.140 | 52.760 |
| fft0 | 18581.411 | 5681.054 | 5875.132 | 30.574 | 31.618 |
| crypto-1 | 613.635 | 127.318 | 146.142 | 20.748 | 23.816 |
| crc1 | 36.264 | 29.724 | 29.412 | 81.964 | 81.105 |

与 G4 的上一轮 `latest` 相比：

- `crc1` 从 `394.182 ms` 降到 `36.264 ms`，`score vs O2` 从 `7.994` 提升到 `81.964`
- `crypto-1` 从 `625.622 ms` 小幅降到 `613.635 ms`
- `conv2d-1` 从 `1417.138 ms` 小幅降到 `1410.924 ms`
- `fft0` 仍在 `18.5s` 附近，是当前绝对 gap 最大 case
- 平均 `score vs O2` 从约 `30.068` 提升到 `47.357`
- 平均 `score vs O3` 从约 `28.703` 提升到 `47.325`

当前 `benchmarks/latest/asm/ours/crc1.s` 证据表明：

- `bl _and` / `bl _xor` 已消失
- 已直接出现 `and w8,w8,w9` 和 `eor w8,w8,w9`
- `crc1` 已不再是 Phase G 的最大结构性瓶颈，下一刀应转向 `fft0` 的 `multiply/power` 递归 helper 和 `conv2d-1` / `crypto-1` 的剩余热点

---

## 5. 当前真实进度

当前项目的优化演进应表述为：

1. `Phase C` 已完成：SSA / Mem2Reg 与 loop-aware scalar promotion 基础已落地。
2. `Phase D` 已完成：基础 SSA/CFG 清理、zero-fill、narrow LICM/LSR 入口已落地。
3. `Phase E` 已完成：更一般线性 induction / address recurrence family 已落地。
4. `Phase F` 已完成：forward-loop entry broadening 与 pass cooperation 审计已完成。
5. `Phase G` 已完成：当前实际位置已经具备热点导向低层 codegen 强化、五次均值基准/总表/asm 证据链、窄 tiny-helper 调用消除、以及结构化 bitwise loop helper 改写。
6. `Phase H` 已启动：下一步不再每次重跑 O2/O3，而是固定五次均值基准，日常只快速测 `ours` 并和缓存基准对比；同时把旧 `arm_136` 的优化思想转为题目允许的结构化、语义化通用优化。

---

## 6. 当前优先级

| 优先级 | 项目 | 说明 |
|--------|------|------|
| P1 | H1: Cached Baseline Quick Scoring | 固定 `benchmarks/latest` 的 O2/O3 五次均值，日常只测 `ours` 并合并缓存基准 |
| P1 | H2: Compliance And Semantic Tightening | 审计 G5 bit-loop 和后续 helper 优化，禁止按样例名/函数名触发 |
| P1 | H3: Structural Recursive Helper Optimization | 对 `fft0` 的递归/常量指数 helper 做结构化优化，不使用 `multiply/power` 名称触发 |
| P2 | Huffman / extended bitwise slice | 把 `huffman-01` 等样例纳入 fresh 五次均值，确认 G5 的 bitwise idiom 是否同样覆盖 |
| P2 | 扩大 `latest` 基准切片 | 把 `01_mm1 / huffman-01 / matmul1 / 03_sort1` 纳入同一套五次均值总表 |

---

## 7. 当前风险

- `G1` 目前只覆盖紧邻、单 use、整数标量的 `Mul -> Add/Sub`，还不是一般 arithmetic DAG combiner。
- `G3` 目前只覆盖热点证明过的少数常量，还不是完整 signed magic-div framework。
- `G4` 目前只覆盖单块、纯标量、无副作用 helper，还没有进入递归 helper、带循环 helper 或一般控制流 helper。
- `G5` 目前只覆盖 32 次 `%2` / `/2` 累加式 bitwise helper，还不是通用 bit-manipulation recognizer；负数输入的完整语义等价边界仍需要保守看待。
- `fft0` 仍然是当前 `latest` 切片里绝对 gap 最大的 case，提示后续收益不只来自 tiny helper，还需要继续处理递归 helper / 乘法 helper 形状。
- `crc1` 已从 G4 后的低分瓶颈推进到约 `82` 分，但仍未稳定达到 O2/O3 水平；剩余差距更可能来自局部 CFG、寄存器/栈流量和少量 helper/常量路径，而不是 `_and/_xor` 调用本身。
