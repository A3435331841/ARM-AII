# 第 1 类：01_mm — 条件矩阵乘法

## 1. 源代码特征

三重 `while` 循环嵌套 + 条件跳过 + 矩阵乘法：
```c
// 核心计算: C[i][j] = C[i][j] * A[i][k] + B[k][j]
// 条件: 当 A[i][k] == 1 时跳过当前 i 行 (continue)
```
- 全局静态数组 `A/B/C[1024][1024]`（各 4MB，.bss 段）
- 外层调用 5 次 `mm(n, A, B, C)` 和 5 次 `mm(n, A, C, B)`（共 10 次）
- 最后对 B 矩阵求和验证

---

## 2. O0 → O2 → O3 汇编差异分析

### 2.1 O0 汇编特征（306 行）

| 特征 | 说明 |
|------|------|
| **栈分配密集型** | 所有局部变量（i,j,k,n, 数组指针）存栈帧 `[sp, offset]`。每次使用前 `ldr`，使用后 `str` |
| **重复计算地址** | 每次 `A[i][k]` 访问都做 `i*4096 + k*4` 完整计算（`lsl x0,x0,12` + `add`） |
| **无强度削弱** | 用乘法（`lsl #12` 即 ×4096）代替指针增量 |
| **零初始化用循环** | `while(j<n) C[i][j]=0` 翻译为逐元素 `str wzr` 循环 |
| **无 fused 指令** | `C*B + A` 拆成 `mul` + `add` 两条指令 |
| **无早期退出** | n ≤ 0 时不跳过函数体 |
| **指令选择单一** | 仅用基础 `ldr/str/mul/add/cmp/blt` |

### 2.2 O2 汇编特征（279 行）

#### 相对于 O0 的关键改进：

| 优化 | 汇编表现 | 效果 |
|------|----------|------|
| **寄存器分配 (RegAlloc)** | i/j/k/n/指针从栈移到 x19-x26（callee-saved），函数体内 0 次 sp 访问 | 消除 90%+ 内存读写 |
| **`memset` 替换** | 零初始化循环直接调用 `memset(x0, 0, n*4096)` | 循环 → 库调用 |
| **强度削弱 (Strength Reduction)** | 逐行用 `add x2, x2, 4096` / `add x5, x5, 4` 代替乘法 | 消除 `lsl #12` |
| **FMA 指令选择** | `C*B + A` → `madd w1, w1, w4, w3` | 1 指令代替 2 指令 |
| **循环不变量外提 (LICM)** | `n-1`, 行步长 `4096` 在循环外预计算 | 减少循环内计算 |
| **循环逆置/规范化** | 把 `while(i<n)` 改写成 `do-while(cnt--)` 形式的计数循环 | 减少 cmp 次数 |
| **早期退出** | 入口处 `cmp w0,0; ble .L20` | n≤0 直接返回 |
| **函数调用复写** | main 中 `mm(A,B,C)` 等两次调用复用参数寄存器 | 减少 setup 开销 |

### 2.3 O3 汇编特征（415 行）

#### 相对于 O2 的增强：

| 优化 | 汇编表现 | 效果 |
|------|----------|------|
| **SIMD 向量化** | `ld1r {v2.4s}, [x2]` — 将 `A[i][k]` 广播到 NEON 128位寄存器 4 个 lane | 一次处理 4 个 j 迭代 |
| **SIMD FMA** | `mla v0.4s, v1.4s, v2.4s` — 4 路并行乘加 | 4× 吞吐 |
| **循环展开** | 主循环按 4 展开，尾部处理 1/2/3 个剩余元素 | 减少分支开销 |
| **`addv` 水平加法** | 末尾求和用 `addv s0, v0.4s` 做 SIMD 归约 | 向量化累加 |
| **条件分支重排** | 向量化路径用 `ccmp` + 多条件判断选择最佳路径 | 动态自适应 |
| **预取对齐** | `.p2align 4,,11` | 指令缓存对齐 |
| **更加激进的内联** | 零初始化 `memset` 被完全展开为按行的 `bl memset` 循环 | 平衡函数调用开销 |
| **更紧凑的循环条件** | 使用 `subs w21, w21, #1; bne` 单指令循环计数 | 减少指令数 |

### 2.4 三档量化对比（mm 函数核心循环）

| 指标 | O0 | O2 | O3 |
|------|----|----|-----|
| 每迭代指令数（inner loop body） | ~12 条 | ~4 条 | ~1.5 条 (4-wide SIMD) |
| 栈内存访问/迭代 | 8+ | 0 | 0 |
| 乘除指令/迭代 | 3× `lsl` + `mul` | 0（add + madd） | 0（SIMD mla） |
| 分支数/迭代 | 2（while 条件 + continue） | 2 | ~0.25（展开后） |
| 理论加速比（vs O0） | 1× | ~8× | ~25× |

---

## 3. 达到各优化水平所需 Pass 管线

### 3.1 编译器架构选择：LLVM + 自定义 SysY Frontend

**推荐架构**：

```
SysY源文件 → [词法] → [语法] → [语义] → LLVM IR → Pass管线 → ARM汇编
                                    ↑
                              SysY Runtime库声明
```

选择 LLVM 的理由：
1. 已有 AArch64 后端（寄存器分配、指令选择、调度全栈）
2. Pass 管线灵活可配置（可通过 `opt` 或 PassManager API 组合）
3. `ScalarEvolution` + `LoopInfo` 是循环优化的基石
4. `LoopVectorize` + `SLPVectorize` 直接产出 SIMD
5. 内核 `madd` / `mla` 指令选择由 AArch64 后端的 TableGen 描述自动完成

如考虑自研，可参考 MLIR 的 `Affine` + `SCF` 方言做高层循环优化，再 lowering 到 LLVM IR 复用后端。

### 3.2 Pass 管线详解

#### 第一阶段：O0 基线 → O2（标量优化）

```
# 1. 内存到寄存器提升（最重要！）
-mem2reg                    # 将 alloca/load/store 提升为 SSA φ节点
                            # 关键：消除所有栈变量 → 虚拟寄存器

# 2. 循环分析与规范化
-loop-simplify              # 规范化循环（前导块+唯一回边+唯一退出块）
-lcssa                      # 建立 LCSSA 形式（循环外使用需φ节点）

# 3. 标量优化
-indvars                    # 归纳变量简化：i*4096 → 指针增量
                            # 将 while(i<n) 转为计数循环
-licm                       # 循环不变量外提：n-1 等提到循环外
-gvn                        # 全局值编号：消除重复地址计算
-simplifycfg                # 合并相同条件的基本块
-early-cse                  # 公共子表达式消除
-correlated-propagation     # 条件传播：利用 if 条件简化

# 4. 循环变换
-loop-rotate                # 循环旋转：while → do-while（减少cmp次数）
-loop-unswitch              # 循环条件外提（如有不变量条件）

# 5. 尾调用/内联
-inline                     # 小函数内联（C=0, madd等简短序列）
                            # 注意：不内联 mm 本身（太大，影响指令缓存）

# 6. 死代码消除
-dce -bdce                  # 消除死代码和死条件分支

# 7. 指令组合
-instcombine                # 合成 madd 等复合指令
-reassociate                # 重关联以暴露 FMA 机会
```

#### 第二阶段：O2 → O3（向量化 + 循环展开）

```
# 1. 循环展开准备
-loop-rotate                 # 确保 do-while 形式
-indvars                     # 确保归纳变量为规范形式
-loop-simplify               # 确保单一出口

# 2. 自动向量化（核心！）
-loop-vectorize              # 将 innermost loop 向量化
                             # 条件：循环为规范形式、无循环携带依赖
                             # 产出：<4 x i32> 向量操作 + ld1r广播
                             # 对应：ld1r {v2.4s}, mla v0.4s, str q0
                             # 需要 -force-vector-width=4 指定 128bit 宽度

# 3. SLP 向量化（补充）
-slp-vectorizer              # 将标量操作收集为向量操作
                             # 对应：addv s0, v0.4s 水平归约

# 4. 循环展开
-loop-unroll                 # 按4展开（配合SIMD宽度）
                             # -unroll-count=4 -unroll-allow-partial
                             # 尾部生成标量路径处理剩余 1/2/3 个元素

# 5. 指令调度
-machine-scheduler           # 在AArch64后端做指令重排
                             # 交错 load/ml 指令以隐藏延迟

# 6. 循环优化补充
-loop-reroll                 # 仅在展开反效果时回滚
-alignment-from-assumptions  # 添加对齐假设（.p2align）
```

### 3.3 Pass 对应关系速查表

| 汇编现象 | LLVM Pass | 标志 |
|----------|-----------|------|
| 栈→寄存器 | `mem2reg` | `-mem2reg` |
| 零初始化→memset | `loop-idiom` | `-loop-idiom` |
| 乘→加 (强度削弱) | `indvars` | `-indvars` |
| 地址重复计算消除 | `gvn` + `early-cse` | `-gvn -early-cse` |
| `madd` 指令 | `instcombine` + AArch64 ISel | `-instcombine` |
| n≤0 早期退出 | `simplifycfg` | `-simplifycfg` |
| 循环不变量外提 | `licm` | `-licm` |
| SIMD 向量化 (ld1r,mla v) | `loop-vectorize` | `-loop-vectorize -force-vector-width=4` |
| SIMD 水平归约 (addv) | `slp-vectorizer` | `-slp-vectorizer` |
| 循环展开 (4x) | `loop-unroll` | `-loop-unroll -unroll-count=4` |
| 指令重排 | `machine-scheduler` | 后端自动 |
| 分支对齐 | `branch-folder` + 对齐 | `-align-loops=32` |

### 3.4 完整编译流程（`compiler` 实现）

```
// compiler.cpp 伪代码

int main(int argc, char** argv) {
    bool opt = false;
    // 解析 -S -o output.s input.sy [-O1]

    // 1. 前端: SysY → LLVM IR
    auto module = parseSysYToLLVM(input.sy);
    //    内部: Lexer → Parser → AST → IRBuilder
    //    处理: getint/putint等声明为 external
    //    数组: 全局 i32 [1024 x [1024 x i32]] 类型

    // 2. 构建 Pass 管线
    legacy::PassManager PM;
    legacy::FunctionPassManager FPM(module.get());

    // --- O1+ 基线 ---
    if (opt) {
        FPM.add(createPromoteMemoryToRegisterPass());  // mem2reg
        FPM.add(createCFGSimplificationPass());         // cfg简化
        FPM.add(createEarlyCSEPass());                  // 公共子表达式
        FPM.add(createGVNPass());                       // 全局值编号
        FPM.add(createIndVarSimplifyPass());            // 归纳变量
        FPM.add(createLoopIdiomPass());                 // memset识别
        FPM.add(createLoopRotatePass());                // 循环旋转
        FPM.add(createLICMPass());                      // 不变量外提
        FPM.add(createInstructionCombiningPass());      // 指令合成(madd)
        FPM.add(createCFGSimplificationPass());         // 再次简化
        FPM.add(createDeadCodeEliminationPass());       // 死代码

        // --- O2+ 额外 ---
        PM.add(createLoopVectorizePass());               // SIMD向量化
        PM.add(createSLPVectorizerPass());               // SLP向量化
        PM.add(createLoopUnrollPass());                  // 循环展开
    }

    // 3. 目标代码生成
    auto target = lookupTarget("aarch64-unknown-linux-gnu");
    auto TM = target->createTargetMachine(..., CodeGenOpt::Default);

    // 4. 输出
    TM->addPassesToEmitFile(PM, output_stream,
        CGFT_AssemblyFile);  // ARMv8 .s 输出
    PM.run(*module);
}
```

### 3.5 关键注意事项

1. **mem2reg 是 O0→O2 的最关键一步**。没有它，后续所有优化（GVN/indvars/LICM/向量化）全部失效。必须确保：
   - 所有局部变量都用 `alloca` 创建
   - 没有取地址操作（否则降级为 memory SSA）
   - 前端生成 IR 时应避免产生带地址取用的 alloca

2. **循环规范化是向量化前提**。`loop-vectorize` 要求：
   - 前导块（preheader）
   - 单回边（single backedge）
   - 单退出块
   - 归纳变量可被 ScalarEvolution 分析

3. **AArch64 的 madd/mla** 由 InstCombine 生成 `llvm.fmuladd` 内部函数，后端 ISel 自动选择对应 ARM 指令。无需显式处理。

4. **数组基址计算**：前端应使用 `getelementptr`（GEP）而非手算偏移，这样才能被 `indvars` 正确识别为可强度削弱的形式。

---

## 4. 三个样例的一致性

01_mm1、01_mm2、01_mm3 的 `.sy` 源码完全相同，仅输入数据（`.in` 文件）不同。生成的 `.cpp` 和 `.s` 文件完全一致。该类优化策略同上，无需分别处理。

---

*下一类：03_sort — 排序算法*
