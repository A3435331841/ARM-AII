# 按工作类汇总

## 01_mm

- 家族：`dense_linear_algebra`
- 样例：`01_mm1 / 01_mm2 / 01_mm3`
- 原始记录 score：
  - `01_mm1`：`38.71`
  - `01_mm2`：`38.62`
  - `01_mm3`：`39.07`
- 平均 score：`38.80`
- 本轮本地参考：`01_mm1` N=128 合成输入，5 次取最小值，新汇编相对旧记录快约 `27.24%`，参考 score 约 `53.85`
- 阶段结论：**低风险后端 peephole 已完成，仍未达到 100，后续切到下一类；大改动进入 backlog**

### 结论

`01_mm` 本轮已经在默认 MIR AArch64 `AsmPrinter` 路径吃到一组通用后端优化，但仍明显慢于 `gcc O2`。剩余问题不是某个孤立 bug，而是默认平台路径下的结构性优化不足：

1. 清零阶段当前已能生成 `memset`
2. 内层 `j` 方向已出现 pointer walk，但外层/跨层地址强度削减仍不彻底
3. 默认汇编生成路径没有保留足够的寄存器与调度收益
4. 热循环 Phi 边仍有栈槽往返

### 结论动作

- 本轮不再继续扩大 `01_mm` 改动面
- 切到下一个工作类前保留 `01_mm` backlog：Phi/寄存器驻留、跨层 LSR、循环级重写
- 本轮新增的后端 peephole 均为通用优化，不依赖样例名、路径或输入

### 本轮优化记录

- 已在默认 AArch64 `AsmPrinter` 路径补 `mul+add -> madd` 指令选择。
- 已折叠 `madd` 唯一使用的 `Load`，避免 `madd` 操作数从栈槽 reload。
- 已对常量 `GEP ptr, 1` 输出 `add x?, x?, #4`，避免常量 pointer walk 走 `mov/sxtw/add-shift`。
- 已跳过无副作用、无真实可达用户的 SSA 结果发射，避免死结果落栈。
- 已将 `madd` 唯一结果用户 `Store` 直接发射成 `madd` 后直存，避免结果 `sp` spill/reload。
- 已在 CondBr 目标边不需要 Phi 拷贝时去掉 `.Ltt_/.Lft_` trampoline；一侧有 Phi 时也尽量把无 Phi 边直跳。
- 当前 `01_mm1/2/3 -O1` 汇编均为：`lines=466`、`madd=1`、`mul=0`、`trampoline=0`、`str_w_sp=4`、`ldr_w_sp=3`。
- 回归入口：`compiler/test/unit/check_optimization_effectiveness.sh`、`compiler/test/unit/check_01_mm_small_correctness.sh`。
