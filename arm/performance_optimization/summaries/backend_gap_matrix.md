# Backend Gap Matrix

## 01_mm

| 后端问题 | 当前判断 | 代码位置 | 备注 |
|---|---|---|---|
| 默认平台路径不走更强后端收益 | 结构性问题 | `compiler/src/Common/Driver.cpp` | 默认 `-S` 仍走默认代码生成路径 |
| 热循环寄存器驻留弱 | 仍存在 | `compiler/src/Target/AArch64/AsmPrinter.cpp` | 本轮已消掉部分死写和 `madd` 栈往返，Phi 回边仍有栈槽拷贝 |
| 地址模式利用不足 | 部分改善 | `compiler/src/Target/AArch64/AsmPrinter_Emit.cpp` | 常量 `GEP ptr, 1` 已变成 immediate add；跨层 LSR 仍不足 |
| 乘加指令选择 | 已补强 | `compiler/src/Target/AArch64/AsmPrinter_Emit.cpp` | `01_mm1/2/3` 当前 `madd=1`、`mul=0` |
| 条件分支 trampoline | 已补强 | `compiler/src/Target/AArch64/AsmPrinter_Emit.cpp` | `01_mm1/2/3` 当前 `.Ltt_/.Lft_` 数量为 `0` |
| 调度收益未体现 | 可疑 | `compiler/src/CodeGen/Scheduling/*` vs 默认路径 | 默认平台路径未直接吃到这套收益 |
| 向量路径未体现 | 当前未观察到 | `compiler/src/Transforms/Vectorize/*`, `compiler/src/Target/AArch64/*` | 此类未必先靠向量化突破 |
