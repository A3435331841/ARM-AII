# Phase B 进度文档

**更新时间**: 2026-05-13
**阶段目标**: 在不破坏 Phase A 功能正确性的前提下，让 `-O1` 拥有可验证的标量优化能力，并逐步降低性能样例的运行成本。

---

## 1. 阶段边界

Phase B 对应 `reference/architecture/ARCHITECTURE.md` 中的“标量 -O1”阶段，完整目标包含过程间优化 P1-P4 与标量优化 S1-S10。当前代码还没有 MIR/SSA，因此本阶段采用增量路线：

1. 先建立 `-O1` 独立入口、测试参数透传和性能基线脚本。
2. 在现有 HIR + AArch64 直出后端上实现低风险标量优化。
3. 等基础优化和基线稳定后，再引入更重的 SSA/Mem2Reg/循环优化结构。

---

## 2. 已完成

| 子阶段 | 状态 | 内容 |
|--------|------|------|
| B0: O1 基础设施 | 完成 | `-O1` 调用 `opt::PassManager::runO1`，当前可承载后续 pass |
| B0: 测试入口 | 完成 | `tests/run_cases.py` 支持 `--compiler-arg -O1` |
| B0: 基线脚本 | 完成 | `tests/bench_cases.py` 输出 compile/link/run CSV，并能记录 timeout |
| B1: HIR 常量折叠 | 完成 | `-O1` 对块内整数/浮点常量表达式做保守折叠 |
| B2: 常量除模展开 | 完成 | `-O1` 对 `x / 2^k` 与 `x % 2^k` 生成有符号安全的移位序列 |
| B3: 立即数算术发射 | 完成 | `-O1` 对小整数常量的 `add/sub` 发射 AArch64 立即数形式 |
| B4: 轻量 forwarding | 进行中 | `-O1` 已支持 producer→store / ret 融合、保守局部标量 load forwarding，以及 recent-vreg spill cache |
| B5: 常量 CFG 简化 | 进行中 | `-O1` 已支持把 HIR 中已知常量条件的 `CondBr` 改写为 `Br` |

验证记录：

```bash
rtk cmake --build build
rtk python3 tests/test_o1_harness.py
rtk python3 tests/run_cases.py ../测试样例/functional/functional/*.sy --max-failures 1
rtk python3 tests/run_cases.py ../测试样例/functional/h_functional/*.sy --max-failures 1
rtk python3 tests/run_cases.py ../测试样例/functional/functional/95_float.sy ../测试样例/functional/h_functional/35_math.sy --compiler-arg -O1 --max-failures 1
rtk python3 tests/test_o1_optimizations.py
```

---

## 3. 本轮计划

### B1: HIR 常量折叠

目标：在 `-O1` PassManager 中折叠基本整数/浮点常量表达式，消除明显的运行期 `add/mul/sdiv/fadd/fmul` 等指令。

状态：已完成。

验收：

```bash
rtk python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_constant_expression_is_folded
```

结果：`int x = 2 * 3 + 4;` 的 `-O1` 汇编中不再出现运行期 `mul w8,w8,w9`。

### B2: AArch64 常量除模展开

目标：在 `-O1` 后端生成阶段识别 `x / 2^k` 和 `x % 2^k`，用 `cmp/csel/asr/lsl/sub` 替代 `sdiv/msub`，保持有符号整数向零截断语义。

状态：已完成。

验收：

```bash
rtk python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_power_of_two_divrem_avoids_sdiv
```

结果：`x / 16` 和 `x % 16` 的 `-O1` 汇编中不再出现 `sdiv`，并出现 `asr`；运行级回归覆盖 `-33 / 16 == -2` 与 `-33 % 16 == -1`。

### B3: AArch64 小常量 add/sub 立即数发射

目标：在不改变当前 HIR 和栈式后端结构的前提下，让 `-O1` 在基础块内识别已知小整数常量操作数，把 `x + c` / `x - c` 直接降为 `add/sub ... #imm`。

状态：已完成。

验收：

```bash
rtk python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_small_constant_add_sub_use_immediates
```

结果：`x + 7` 与 `x - 9` 的 `-O1` 汇编中出现 `add w8,w8,#7` 和 `sub w8,w8,#9`，`while (i < 10)` 这类模式也能发出 `cmp w8,#10` 并直接融合成条件跳转，单次使用的算术结果还能直接写回目标地址，不再强制物化比较常量、中转布尔结果或为紧邻 `Store` 做无意义临时 spill。

### B4: 轻量 forwarding / spill avoidance

目标：在不引入 SSA 或寄存器分配的前提下，用保守的块内 forwarding 减少最明显的临时值 spill/reload 和重复局部标量加载。

状态：进行中。

验收：

```bash
rtk python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_single_use_add_followed_by_ret_skips_temp_spill
rtk python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_redundant_local_reload_is_forwarded
```

当前结果：`return i + 1` 这类模式已经可以直接发出 `mov w0,w8` 返回 live 结果；对于安全识别出的局部标量地址，块内重复 `Load` 现在可以复用 `w12/s12` 中缓存的值，并把样例中的 `ldr w8, [x9]` 次数从 4 次压到 2 次；最近两个虚拟寄存器 spill 结果也会缓存到 `w14/w15` 或 `s14/s15`，使 `a + b` 这类收尾组合样例中的 `x17` 临时 reload 降到 0。

### B5: HIR 常量条件分支简化

目标：在 HIR 层直接把块内已知常量条件的 `CondBr` 折叠成 `Br`，减少后端无意义的零比较和条件跳转。

状态：进行中。

验收：

```bash
rtk python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_constant_condbr_is_simplified_to_unconditional_branch
```

当前结果：`if (1)` 这类模式在 `-O1` 下不再发出 `cmp w8,#0` / `b.eq`，而是直接走无条件分支；与之对应的死整数常量物化也已被裁掉，并且折叠后不可达的 HIR block 会在进入后端前被剪除。

## 3.5 Phase C Handoff

`Phase C` 已经从 **2026-05-13** 起单独记录在 [PHASE_C_PROGRESS.md](/mnt/c/Users/34353/Desktop/arm_xjx/reference/PHASE_C_PROGRESS.md)，这里不再继续混记 `C0/C1/C2` 的阶段进展。

---

## 4. 待推进

| 优先级 | 项目 | 说明 |
|--------|------|------|
| P0 | O1 功能回归 | 每个子阶段后跑 functional + h_functional |
| P2 | 基础块 peephole | 合并局部 `load/store`、立即数运算 |
| P2 | 轻量寄存器缓存 | 在不引入完整寄存器分配前减少重复栈读写 |
| P3 | SSA/Mem2Reg 设计 | 需要单独计划，风险高于 B1/B2 |
| P3 | 循环优化 | 依赖 CFG/SSA/LoopInfo |

---

## 5. 当前风险

- 当前 HIR 不是 SSA，常量折叠只能做块内线性传播，遇到分支、循环和内存别名必须保守。
- 常量除模展开必须严格保持 SysY/C 风格有符号除法向零截断，不能用简单 `asr` 直接替代负数除法。
- 当前立即数算术优化仍依赖已有常量虚拟寄存器追踪，常量本身的物化与栈槽写回尚未消除，后续仍需更完整的 peephole / load-store forwarding。
- 当前 compare-immediate 只覆盖右侧为小正整数常量的整数比较，左常量翻转、负立即数与更广的 compare/branch 组合仍未处理。
- 当前 compare/branch 融合只覆盖“整数比较结果被紧邻的单一 `CondBr` 使用”的线性块内模式，浮点比较和更远距离的布尔消费仍未覆盖。
- 当前 `producer -> Store` 融合仍是局部单步规则，尚未形成跨多条指令的值缓存或 load forwarding；后续需要单独的轻量转发阶段来系统性减少栈流量。
- 当前 B4 forwarding 仍是小规模、块内、强保守缓存；如果继续扩大命中范围，复杂度会开始逼近简化版寄存器分配，需要评估是否应该转向 SSA/Mem2Reg。
- 当前 B5 已做常量条件到 `Br` 的改写、死整数常量物化清理和不可达块裁剪；如果继续扩展这一层，收益会逐渐转向更一般的 CFG / SSA 问题。
- `performance/01_mm1.sy` 在当前空 O1 路径下 qemu 运行会 timeout，说明后续优化必须优先减少栈流量和循环内重复计算。
