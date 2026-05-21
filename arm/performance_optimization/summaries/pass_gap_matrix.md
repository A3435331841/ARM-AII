# Pass Gap Matrix

## 01_mm

| 优化手段 | 当前判断 | 代码位置 | 备注 |
|---|---|---|---|
| Mem2Reg | 已有 | `compiler/src/Transforms/Scalar/Mem2Reg.cpp` | MIR 层基础 SSA 化存在 |
| LICM | 部分有效 | `compiler/src/Transforms/Loop/LICM.cpp` | 汇编层面收益不够明显 |
| LSR / IndVarSimplify | 不足 | `compiler/src/Transforms/Loop/LoopStrengthReduce.cpp`, `compiler/src/Transforms/Scalar/LSR2.cpp` | 地址仍反复线性化 |
| LoopUnroll | 不明显 | `compiler/src/Transforms/Loop/LoopUnroll.cpp` | 热循环未明显缩短 |
| Loop idiom recognize | 已吃到 | `pipeline` | `01_mm` 清零阶段当前生成 `bl memset` |
| SimplifyCFG / JumpThreading | 部分有效 | `compiler/src/Transforms/Scalar/SimplifyCFG.cpp`, `JumpThreading.cpp` | 本轮后端已去掉无必要 `.Ltt_/.Lft_`，但 MIR 层仍可继续简化 |
| Phi 边拷贝 / 寄存器驻留 | 不足 | `compiler/src/Target/AArch64/AsmPrinter_Emit.cpp`, `AsmPrinter.cpp` | 热循环回边仍有少量 `str/ldr [sp]` |
