# 01_mm2 Case Report

## 样例概况

- 工作类：`01_mm`
- 家族：`dense_linear_algebra`
- 原始记录 score：`38.62`
- 阶段结论：`同 01_mm1，本轮低风险后端 peephole 已覆盖`
- 源码结构与 `01_mm1` 相同，属于同一矩阵乘更新模式

## 汇编差异结论

本样例的 `sycc_func / sycc_O1 / gcc_O2 / gcc_O3` 结构特征与 `01_mm1` 基本一致：

- `sycc_func`：指令数约 `723`
- `sycc_O1`：指令数约 `535`
- `gcc_O2`：指令数约 `154`
- `gcc_O3`：指令数约 `266`

关键 gap 同 `01_mm1`：

1. 清零循环当前已生成 `memset`
2. 内层常量 pointer walk 已用 immediate add，但跨层地址递推仍不足
3. 默认平台路径寄存器驻留能力偏弱
4. 条件分支 trampoline 本轮已消除，剩余大头是 Phi 边栈槽往返

## 当前判断

- `01_mm2` 不是一个新的优化模式
- 它验证的是 `01_mm1` 的问题具有类内稳定性，而不是偶然个例
- 当前 `01_mm2 -O1` 汇编与 `01_mm1/3` 一致：`lines=466`、`madd=1`、`mul=0`、`trampoline=0`

## 下一步动作

- 与 `01_mm1` 共用同一组后端 peephole
- 后续若回到本类，重点转向 Phi/寄存器驻留和跨层 LSR
