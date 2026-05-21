# 01_mm1 Case Report

## 样例概况

- 工作类：`01_mm`
- 家族：`dense_linear_algebra`
- 原始记录 score：`38.71`
- 本轮本地参考：N=128 合成输入，5 次取最小值，新汇编相对旧记录快约 `27.24%`，参考 score 约 `53.85`
- 阶段结论：`低风险后端 peephole 已完成；仍未达到 100，后续进入下一工作类`
- 结构特征：
  - 三重矩阵相关循环
  - 行主序二维数组
  - 明显的初始化清零阶段
  - 明显的热点内层更新 `C[i][j] = C[i][j] * A[i][k] + B[k][j]`

## `sycc_func` 观察

- `mm` 函数汇编非常膨胀，归一化指令数约 `723`
- 存在大量显式栈槽访问和重复地址重算
- 初始化阶段采用纯标量双重循环清零
- 内层循环控制变量和中间值频繁经由栈槽往返

## `sycc_O1` 相对 `sycc_func` 已吃到的优化

- 指令数从 `723` 降到 `535`
- 一部分临时值被提前保存在物理寄存器中
- 一部分常量与乘法缩减为移位
- 但整体仍保留大量栈流量与重复分支骨架

本轮重新检查后确认，当前默认 `-O1` 已经能在初始化清零阶段生成 `memset`，因此 `01_mm` 的第一优先问题不再是 loop idiom，而是后端热循环保留收益不足。

## `gcc_O2/O3` 相对 `sycc_O1` 的领先点

### 1. 清零循环已能识别成 `memset` 型 idiom

证据：

- `gcc_O2.s` 在 `mm` 开头直接以 `bl memset` 清零 `C` 的每一行
- 当前 `sycc_O1.s` 也已在 `mm` 清零阶段生成 `bl memset`

意义：

- loop idiom 当前不是本类剩余主缺口
- 后续不再围绕 `memset` 做本类首要优化

### 2. 地址计算没有被压到指针递增形态

证据：

- `gcc_O2.s` 通过：
  - `add x2, x2, 4096`
  - `add x5, x5, 4096`
  - `x0` 作为列索引
  - 外层只做固定步长递增
- `sycc_O1.s` 仍频繁出现：
  - `lsl`
  - `add`
  - `sxtw`
  - `add x9, x9, x10, lsl #2`
- 本轮已把内层常量 `GEP ptr, 1` 降成 `add x?, x?, #4`

意义：

- 我们的 LSR / IndVar / addressing-mode 利用明显不够
- 外层和跨层地址递推仍在支付重复线性化成本

### 3. 热循环中寄存器驻留远差于 gcc

证据：

- `gcc_O2` 的 `mm` 使用 `x19..x26` 等寄存器长驻指针和边界
- `sycc_O1` 仍出现大量：
  - `str w10, [sp, #16]`
  - `ldr w24, [sp, #16]`
  - 各类循环计数经栈槽搬运

意义：

- 默认平台路径下的后端寄存器利用率明显不足
- 即便前面 MIR 做了优化，默认 AsmPrinter 路径仍把收益损失掉很多

### 4. 分支骨架已做后端瘦身

证据：

- 原 `sycc_O1` 保留大量 `cbz + b + .Lft_*` / `.Ltt_*` 跳板
- 本轮后端在不需要 Phi 拷贝的边上直接发条件分支
- 当前 `01_mm1 -O1` trampoline 数量为 `0`

意义：

- 这一项的低风险后端补救已完成
- 剩余大头转向 Phi 边拷贝、寄存器驻留和跨层 LSR

## 理论应吃到的优化

| 优化手段 | 理论应吃到 | 当前吃到 | 证据 / 问题位置 |
|---|---|---|---|
| Mem2Reg | 是 | 基本吃到 | MIR 层已能完成大部分 SSA 化 |
| LICM | 是 | 部分 | 内层地址相关开销仍重 |
| LSR / IndVarSimplify | 是 | 不足 | 仍反复做线性化地址计算 |
| LoopUnroll | 是 | 不明显 | 热循环无明显展开痕迹 |
| Loop idiom recognize (`memset`) | 应该吃到 | 已吃到 | `mm` 清零阶段有 `bl memset` |
| Scheduler | 对该类有帮助 | 默认路径未体现 | 默认平台路径不走 LIR 调度收益 |
| 向量化 | 可能有机会 | 未观察到 | 当前汇编无向量路径痕迹 |

## 根因定位

1. **默认平台路径结构问题**
   - 当前平台真实 `-S` 默认走 MIR `AsmPrinter`
   - LIR backend 里的寄存器分配、调度、peephole 收益不会自动吃到

2. **后端 Phi/寄存器驻留不足**
   - 热循环回边仍存在 `str/ldr [sp]` 边拷贝
   - 这部分低风险 peephole 难以继续消掉，需要更系统的寄存器/并行拷贝改造

3. **地址强度削减不彻底**
   - `LoopStrengthReduce.cpp` / `LSR2.cpp` 的效果没有反映到最终默认汇编

4. **最终汇编布尔跳板问题已收敛**
   - 当前无 Phi 边和单侧 Phi 边均已避免 `.Ltt_/.Lft_` trampoline

## 下一步动作

### 本轮已完成：默认 AsmPrinter 后端 peephole

- 改动点：
  - 默认 AArch64 `AsmPrinter` 识别 `add(mul(a, b), c)` / `add(c, mul(a, b))`，输出 `madd`
  - 折叠 `madd` 唯一使用的 `Load`
  - 常量 `GEP ptr, 1` 输出 immediate add
  - 跳过无副作用、无真实可达用户的死 SSA 结果
  - `madd` 唯一结果用户为同块 `Store` 时直接发最终内存写
  - CondBr 在不需要双侧 Phi 拷贝时去掉 trampoline
- 覆盖路径：比赛默认 `compiler -S -O1` 路径，不依赖 LIR、`SYCC_USE_LIR` 或实验开关。
- 当前证据：`01_mm1/2/3` O1 汇编均为 `lines=466`、`madd=1`、`mul=0`、`trampoline=0`。
- 回归入口：`compiler/test/unit/check_optimization_effectiveness.sh` 已检查上述关键后端形态。

剩余主要缺口仍是跨层地址递推化、寄存器驻留和 Phi 边栈槽往返。

1. 后续如回到 `01_mm`，优先检查默认 `AsmPrinter` 路径能否保留更多寄存器驻留
   - 文件：
     - `compiler/src/Target/AArch64/AsmPrinter.cpp`
     - `compiler/src/Target/AArch64/AsmPrinter_Emit.cpp`
     - `compiler/src/Target/AArch64/AsmPrinter_Utils.cpp`

2. 检查 `LSR2`、`LoopStrengthReduce`、`IndVarSimplify2` 的触发条件和产物
   - 目标：把内层按元素寻址改成按行指针递增

3. 切换下一个工作类
   - 本轮本地参考 score 仍约 `53.85`
   - 继续冲 `01_mm > 100` 需要更大范围的 Phi/寄存器/LSR 改造，先进入 backlog
