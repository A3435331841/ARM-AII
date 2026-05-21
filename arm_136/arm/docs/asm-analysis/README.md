# 汇编对比分析与优化差距检查方案

> 版本: v1.0  
> 日期: 2026-05-12  
> 目标: 通过系统化的汇编对比分析，找出编译器优化差距，制定逐样例优化路线图

---

## 一、目录结构

```
docs/asm-analysis/
├── README.md                  ← 本文件（总方案）
├── o0-baseline/               ← O0 无优化汇编（每个样例一份 .s）
├── o1-ours/                   ← O1 我们的最强优化汇编
├── o2-gcc/                    ← GCC -O2 基线汇编
├── o3-gcc/                    ← GCC -O3 基线汇编
├── diff-reports/              ← 差异分析报告（按类别分组）
│   ├── matmul/                ← 矩阵乘法类
│   ├── sort/                  ← 排序类
│   ├── conv2d/                ← 卷积类
│   ├── fft/                   ← FFT 类
│   ├── transpose/             ← 转置类
│   ├── crypto/                ← 加密类
│   ├── crc/                   ← CRC 类
│   ├── huffman/               ← 霍夫曼编码类
│   ├── knapsack/              ← 背包问题类
│   ├── shuffle/               ← 洗牌类
│   ├── sl/                    ← SL 类
│   ├── h-series/              ← H 系列（动态规划/图算法）
│   ├── many_mat_cal/          ← 多矩阵计算类
│   └── optimization_scheduling/ ← 优化调度类
└── optimization-plans/        ← 逐样例优化执行计划
    ├── matmul-plan.md
    ├── sort-plan.md
    └── ...
```

---

## 二、汇编收集规范

### 2.1 收集命令

```bash
# O0: 无优化（基线）
./build/compiler -S -o docs/asm-analysis/o0-baseline/<name>.s testcases/performance/<name>.sy

# O1: 我们的最强优化
./build/compiler -S -o docs/asm-analysis/o1-ours/<name>.s testcases/performance/<name>.sy -O1

# O2: GCC 基线
aarch64-linux-gnu-gcc -march=armv8-a -O2 -S -o docs/asm-analysis/o2-gcc/<name>.s testcases/performance/<name>.sy

# O3: GCC 最高优化
aarch64-linux-gnu-gcc -march=armv8-a -O3 -S -o docs/asm-analysis/o3-gcc/<name>.s testcases/performance/<name>.sy
```

### 2.2 命名规范

每个样例生成 4 个汇编文件，统一使用样例名（不含扩展名）：
- `01_mm1.s`、`matmul1.s`、`conv2d-1.s` 等

### 2.3 收集脚本（待实现）

在 `tests/` 目录下创建 `collect_all_asm.sh` 脚本，自动化收集全部 60+ 性能用例的四级汇编。

---

## 三、差异分析方法论

### 3.1 对比维度

对每个样例，进行以下对比分析：

| 对比对 | 目的 |
|--------|------|
| O0 vs O2 | 识别 GCC O2 做了哪些基础优化（我们应吃到的） |
| O0 vs O3 | 识别 GCC O3 做了哪些高级优化（我们应追求的） |
| O0 vs O1 | 验证我们的优化是否生效 |
| O1 vs O2 | 找出我们与 O2 的差距（核心优化缺口） |
| O1 vs O3 | 找出我们与 O3 的差距（高级优化缺口） |

### 3.2 分析工具

```bash
# 汇编指令统计
grep -c '^\s' <file>.s  # 总指令数
grep -c 'ldr\|str' <file>.s  # 内存访问指令数
grep -c 'mul\|madd\|msub' <file>.s  # 乘法指令数
grep -c 'f.*\.' <file>.s  # 浮点指令数

# 关键模式搜索
grep -E 'fmadd|fmsub|fnmadd|fnmsub' <file>.s  # FMA 融合
grep -E 'ldp|stp' <file>.s  # 成对加载/存储
grep -E 'csel|cset|csinc' <file>.s  # 条件选择（分支消除）
grep -E 'lsl|lsr|asr' <file>.s  # 移位（强度削弱）
grep -E 'and.*#.*0x' <file>.s  # 位运算（模优化）
grep -E 'add.*<<' <file>.s  # 地址计算优化
```

### 3.3 差异报告模板

每个类别的 `diff-reports/<category>/` 目录下包含：

```markdown
# <类别> 汇编差异分析报告

## 样例列表
- <name1>.sy
- <name2>.sy
- ...

## O0 → O2 变化总结
- GCC O2 在此类样例上典型做了哪些优化
- 指令数变化: O0=N → O2=M (减少 X%)
- 关键优化手段: [列表]

## O0 → O3 变化总结
- GCC O3 在此类样例上额外做了哪些优化
- 指令数变化: O0=N → O3=M (减少 X%)
- 关键优化手段: [列表]

## O1 vs O2 差距
- 我们缺失的优化: [列表]
- 我们过度优化的地方: [列表]
- 指令数对比: O1=N vs O2=M

## 优化方向建议
1. [具体优化手段] → 预期收益 [X%]
2. ...
```

---

## 四、当前优化管线审计

### 4.1 已启用的优化 Pass

**AST 级优化（main.cpp 中直接调用）：**
| Pass | 文件 | 状态 |
|------|------|------|
| 重复计算归约提升 | `rewrite/repeated_reduction.cpp` | ✅ 已启用 |
| 位模式识别 | `rewrite/bit_patterns.cpp` | ✅ 已启用 |
| 尾递归消除 | `hir/tail_recursion.cpp` | ✅ 已启用 |

**CoreIR 优化管线（`passes.cpp:runCoreIROptimizations`）：**
| Pass | 状态 | 备注 |
|------|------|------|
| 局部 Load Forwarding | ✅ 已启用 | 基本块内标量 |
| 单块 Mem2Reg | ✅ 已启用 | 单基本块标量提升 |
| 常量折叠 | ✅ 已启用 | 整数+浮点 |
| IR 代数重写 | ✅ 已启用 | `applyIRAlgebraicRewrite` |
| 基本块 CSE | ✅ 已启用 | 公共子表达式消除 |
| 线性块合并 | ✅ 已启用 | `mergeLinearBlocks` |
| CFG 简化 | ✅ 已启用 | 死分支消除+不可达块删除 |
| DCE | ✅ 已启用 | 死代码消除 |
| 全局 Mem2Reg | ✅ 已启用 | 基于支配树的 Phi 提升 |
| 支配树 CSE | ✅ 已启用 | 跨基本块 CSE |
| 小函数内联 | ✅ 已启用 | 成本≤24 的函数 |
| 循环不变量外提 | ✅ 已启用 | `loopInvariantCodeMotion` |

### 4.2 已禁用/注释掉的优化

| Pass | 位置 | 禁用原因 |
|------|------|----------|
| `applyBitPatternRecognition` (IR 级) | `passes.cpp:2122` | 注释: "requires more testing before enabling" |
| `applyArrayAddressRecurrence` | `passes.cpp:2169` | 注释: "causes >10-25% performance regressions" |
| `eliminateTailRecursion` (IR 级) | `passes.cpp:2170` | 注释: "need more work on register pressure modeling" |

### 4.3 条件启用的优化

| Pass | 触发条件 | 说明 |
|------|----------|------|
| 循环向量化 | `enableVectorize` 或 `enableBetaMatrixRmw` | 4 宽 NEON SIMD |
| 矩阵 RMW 向量化 | `enableBetaMatrixRmw` | 允许读-修改-写循环向量化 |
| FMA 融合 | `enableBetaMatrixRmw` | 向量化时启用 `VFMA` |
| 浮点融合 | `enableFloatFusion` (main.cpp 硬编码为 true) | `ir_to_aarch64` 中启用 |
| FFT 快速操作 | `enableFastFftOps` (main.cpp 硬编码为 true) | 特殊 FFT 模式识别 |
| 转置快速操作 | `enableFastTransposeOps` (main.cpp 硬编码为 true) | 特殊转置模式识别 |

### 4.4 后端优化

| Pass | 文件 | 状态 |
|------|------|------|
| AArch64 窥孔优化 | `rewrite/a64_peephole.cpp` | ✅ O1 时启用 |
| 除法转乘法 | `ir_to_aarch64.cpp` | ✅ 内置 |
| GEP 优化 | `ir_to_aarch64.cpp` | ✅ 内置 |
| 寄存器分配 | `ir_to_aarch64.cpp` | ✅ 基于活跃性分析 |

---

## 五、优化差距检查清单

### 5.1 通用优化（应覆盖所有样例）

| # | 优化手段 | 当前状态 | 检查方法 |
|---|----------|----------|----------|
| 1 | 常量传播 | ✅ 常量折叠已启用 | 对比 O0/O1 常量是否被传播 |
| 2 | 常量折叠 | ✅ 已启用 | 检查 `x+0`, `x*1`, `x*0` 是否消除 |
| 3 | 代数化简 | ✅ 代数重写已启用 | 检查 `x-x→0`, `x/1→x` 等 |
| 4 | 公共子表达式消除 | ✅ 基本块+支配树 CSE | 对比重复计算是否被消除 |
| 5 | 死代码消除 | ✅ DCE 已启用 | 检查无用计算是否被删除 |
| 6 | 循环不变量外提 | ✅ LICM 已启用 | 对比循环内常量计算是否外提 |
| 7 | 标量替换（Mem2Reg） | ✅ 全局 Mem2Reg 已启用 | 检查栈访问是否减少 |
| 8 | 小函数内联 | ✅ 已启用 | 检查简单函数是否被内联 |
| 9 | 强度削弱 | ⚠️ 部分（除法转乘法在后端） | 检查 `x*2→x<<1`, `x/2^n→x>>n` |
| 10 | 归纳变量消除 | ❌ 未实现 | 检查循环索引是否被优化 |
| 11 | 循环展开 | ❌ 未实现 | 对比 GCC O2/O3 是否有展开 |
| 12 | 寄存器分配优化 | ⚠️ 基础实现 | 检查 spill 数量 |
| 13 | 分支预测优化 | ❌ 未实现 | 检查 `csel` 等条件选择指令 |
| 14 | 跳转表优化 | ❌ 未实现 | 检查 switch 是否生成跳转表 |

### 5.2 循环优化（性能关键）

| # | 优化手段 | 当前状态 | 检查方法 |
|---|----------|----------|----------|
| 1 | 循环不变量外提 | ✅ LICM 已启用 | 对比循环前后指令 |
| 2 | 循环向量化 (NEON) | ⚠️ 条件启用 | 检查是否生成 `vld1`, `vadd`, `vmul` |
| 3 | 循环融合 | ❌ 未实现 | 检查相邻循环是否合并 |
| 4 | 循环分块/平铺 | ❌ 未实现 | 检查矩阵乘法是否有分块 |
| 5 | 循环展开 | ❌ 未实现 | 对比 GCC 展开因子 |
| 6 | 循环不变量代码下沉 | ❌ 未实现 | 检查 exit block 优化 |
| 7 | 循环交换 | ❌ 未实现 | 检查嵌套循环顺序优化 |
| 8 | 数组递推优化 | ❌ 已禁用 | 检查 `passes.cpp:2169` |
| 9 | 归纳变量消除 | ❌ 未实现 | 检查地址计算优化 |

### 5.3 内存优化

| # | 优化手段 | 当前状态 | 检查方法 |
|---|----------|----------|----------|
| 1 | 标量 Mem2Reg | ✅ 已启用 | 检查栈访问消除 |
| 2 | 数组访问优化 | ⚠️ 部分（GEP 优化） | 检查地址计算是否最优 |
| 3 | 缓存友好访问 | ❌ 未实现 | 检查矩阵访问模式 |
| 4 | 预取指令 | ❌ 未实现 | 检查是否插入 `prfm` |
| 5 | 成对加载/存储 | ❌ 未实现 | 检查 `ldp/stp` 使用 |

### 5.4 特定模式优化

| # | 优化手段 | 当前状态 | 适用样例 |
|---|----------|----------|----------|
| 1 | 矩阵乘法分块+向量化 | ⚠️ Beta 向量化 | matmul, mm1-3, many_mat_cal |
| 2 | FFT 快速操作 | ✅ 硬编码启用 | fft0-2 |
| 3 | 转置快速操作 | ✅ 硬编码启用 | transpose0-2 |
| 4 | 卷积优化 | ⚠️ 依赖向量化 | conv2d-1-3 |
| 5 | 位运算优化 | ✅ AST 级 | crc1-3, crypto1-3 |
| 6 | 尾递归消除 | ✅ AST 级 | h-series, huffman |
| 7 | 模乘优化 | ⚠️ 后端模式识别 | crypto, h-series |

---

## 六、逐类别优化路线图

### 6.1 性能测试用例分类

| 类别 | 样例 | 核心计算模式 | 关键优化手段 |
|------|------|-------------|-------------|
| **矩阵乘法** | 01_mm1/2/3, matmul1/2/3 | 三重循环矩阵乘 | 分块、向量化、循环展开、寄存器优化 |
| **排序** | 03_sort1/2/3 | 比较排序 | 循环优化、分支消除、内联 |
| **卷积** | conv2d-1/2/3 | 多维循环+乘加 | 向量化、循环分块、FMA |
| **FFT** | fft0/1/2 | 蝶形运算+复数乘 | 复数运算融合、循环优化 |
| **转置** | transpose0/1/2 | 矩阵元素交换 | 分块、缓存优化、向量化 |
| **加密** | crypto-1/2/3 | 位运算+查表 | 位模式优化、常量折叠 |
| **CRC** | crc1/2/3 | 多项式除法 | 查表优化、位运算 |
| **霍夫曼** | huffman-01/02/03 | 树遍历+编码 | 尾递归、内联、分支优化 |
| **背包** | knapsack_naive-1/2/3 | 动态规划 | 循环优化、数组访问 |
| **洗牌** | shuffle0/1/2 | 数组重排 | 循环优化、内存访问 |
| **SL** | sl1/2/3 | 未知（待分析） | 待分析 |
| **H 系列** | h-1/4/5/8/9/10-* | 图算法/DP | 循环优化、内联、数组优化 |
| **多矩阵** | many_mat_cal-1/2/3 | 多矩阵运算 | 分块、向量化、融合 |
| **优化调度** | optimization_scheduling1/2/3 | 综合测试 | 全管线优化 |

### 6.2 每类分析步骤

对每个类别，按以下步骤执行：

```
步骤 1: 汇编收集
  → 收集 O0/O1/O2/O3 四级汇编
  → 统计指令数、内存访问数、关键指令数

步骤 2: O0→O2 差异分析
  → 识别 GCC O2 的典型优化手段
  → 记录每个优化的指令级表现
  → 总结该类样例的优化模式

步骤 3: O0→O3 差异分析
  → 识别 GCC O3 的额外优化手段
  → 对比 O2 和 O3 的差距
  → 总结高级优化模式

步骤 4: O1 vs O2 差距分析
  → 逐条对比关键循环的汇编
  → 找出我们缺失的优化
  → 找出我们过度优化的地方（负面效果）

步骤 5: 代码审计
  → 检查相关 Pass 是否正确实现
  → 检查 Pass 执行顺序是否合理
  → 检查是否有 Pass 被错误禁用
  → 检查后端代码生成是否有改进空间

步骤 6: 制定优化计划
  → 列出需要新增/修复/启用的优化
  → 预估每个优化的收益
  → 制定实施优先级
  → 编写测试用例验证

步骤 7: 实施与验证
  → 按优先级实施优化
  → 运行功能测试确保正确性
  → 运行性能测试验证收益
  → 如有回归，分析原因并修复
```

---

## 七、合规性要求

### 7.1 禁止行为（题目明确禁止）

- ❌ 针对特定用例名做特判（如 `if (filename == "matmul1") ...`）
- ❌ 针对特定函数名做特判（如 `if (funcname == "matrix_mul") ...`）
- ❌ 直接输出给定答案（如硬编码汇编输出）
- ❌ 尝试获取评测机、隐藏用例等信息
- ❌ 其他试图获取不公平优势的行为

### 7.2 允许的优化

- ✅ 通用编译优化技术（常量传播、循环优化、向量化等）
- ✅ 基于代码模式的优化（识别循环结构、数组访问模式等）
- ✅ 基于目标架构的优化（ARMv8-A 指令选择、寄存器分配等）
- ✅ 基于程序分析的优化（支配树、活跃性分析、循环分析等）

### 7.3 合规性检查清单

在每次优化实施后，检查：
- [ ] 优化是否基于代码结构/模式，而非文件名/函数名
- [ ] 优化是否对所有同类模式生效，而非仅对特定样例
- [ ] 优化是否有通用的触发条件，而非硬编码阈值
- [ ] 优化是否可以在隐藏用例上正常工作

### 7.4 模式识别 vs 特判的界限

| 行为 | 合规性 | 说明 |
|------|--------|------|
| 识别三重循环矩阵乘法模式并分块 | ✅ 合规 | 基于代码结构 |
| 识别 `if (name == "matmul1")` 做特殊处理 | ❌ 违规 | 基于文件名 |
| 识别递归函数并做尾递归消除 | ✅ 合规 | 基于代码结构 |
| 识别 `if (func == "huffman")` 做特殊处理 | ❌ 违规 | 基于函数名 |
| 识别循环中 `a[i] = a[i] + b[i]` 并向量化 | ✅ 合规 | 基于代码模式 |
| 识别 `for(i=0;i<64;i++)` 做特殊展开 | ⚠️ 边界 | 基于常量阈值，需谨慎 |

---

## 八、执行计划

### Phase 1: 汇编收集与基线建立（预计 1-2 天）

1. 创建收集脚本 `tests/collect_all_asm.sh`
2. 收集全部 60+ 性能用例的 O0/O1/O2/O3 汇编
3. 生成基础统计报告（指令数、内存访问数等）
4. 验证所有汇编可正确链接执行

### Phase 2: 差异分析与报告生成（预计 2-3 天）

1. 按类别分组分析汇编差异
2. 生成每个类别的 `diff-reports/<category>/` 报告
3. 总结 GCC O2/O3 的典型优化手段
4. 对比 O1 vs O2，列出优化差距清单

### Phase 3: 代码审计与问题定位（预计 2-3 天）

1. 对照优化差距清单，审计相关 Pass 代码
2. 检查已禁用 Pass 的禁用原因是否仍然成立
3. 检查 Pass 执行顺序是否最优
4. 检查后端代码生成是否有改进空间
5. 生成 `optimization-plans/` 下的逐类别优化计划

### Phase 4: 优化实施与验证（预计 5-7 天）

1. 按优先级实施优化（从高收益、低风险开始）
2. 每个优化实施后运行功能测试
3. 运行性能测试验证收益
4. 如有回归，分析原因并修复
5. 更新汇编快照和优化报告

### Phase 5: 迭代优化与调优（持续）

1. 根据性能测试结果，调整优化策略
2. 分析性能瓶颈，针对性优化
3. 持续对比 GCC O2/O3，缩小差距
4. 记录优化经验，更新文档

---

## 九、关键代码位置索引

### 9.1 优化 Pass 入口

| Pass | 文件 | 函数 |
|------|------|------|
| 常量折叠 | `src/core_ir/passes/passes.cpp` | `constFold()` |
| Load Forwarding | `src/core_ir/passes/passes.cpp` | `localLoadForwarding()` |
| Mem2Reg | `src/core_ir/passes/passes.cpp` | `globalScalarMem2Reg()` |
| CSE | `src/core_ir/passes/passes.cpp` | `basicBlockCSE()`, `dominatorTreeCSE()` |
| LICM | `src/core_ir/passes/passes.cpp` | `loopInvariantCodeMotion()` |
| 内联 | `src/core_ir/passes/passes.cpp` | `inlineSmallFunctions()` |
| DCE | `src/core_ir/passes/passes.cpp` | `dce()` |
| CFG 简化 | `src/core_ir/passes/passes.cpp` | `simplifyCFG()`, `mergeLinearBlocks()` |
| 向量化 | `src/hir/vectorize.cpp` | `applyLoopVectorization()` |

### 9.2 后端代码生成

| 功能 | 文件 | 关键函数 |
|------|------|----------|
| IR→AArch64 | `src/core_ir/backend/ir_to_aarch64.cpp` | `IRToAArch64::generate()` |
| 直接 AST→汇编 | `src/backend/aarch64_codegen.cpp` | `AArch64CodeGen::generate()` |
| 窥孔优化 | `src/rewrite/a64_peephole.cpp` | `applyA64Peephole()` |
| 除法优化 | `src/core_ir/backend/ir_to_aarch64.cpp` | `emitSignedDivByPositiveConst()` |

### 9.3 分析模块

| 分析 | 文件 | 关键函数 |
|------|------|----------|
| 支配树 | `src/analysis/dominators.cpp` | `computeDominators()` |
| 循环分析 | `src/analysis/loop_info.cpp` | `collectNaturalLoops()` |
| 活跃性分析 | `src/analysis/liveness.cpp` | `computeLiveness()` |
| 归纳变量 | `src/analysis/induction_var.cpp` | `analyzeInductionVariables()` |
| CFG | `src/analysis/cfg_utils.cpp` | 各种 CFG 工具函数 |

---

## 十、附录

### A. 性能测试用例完整列表

```
矩阵乘法类:    01_mm1, 01_mm2, 01_mm3, matmul1, matmul2, matmul3, many_mat_cal-1, many_mat_cal-2, many_mat_cal-3
排序类:        03_sort1, 03_sort2, 03_sort3
卷积类:        conv2d-1, conv2d-2, conv2d-3
FFT 类:        fft0, fft1, fft2
转置类:        transpose0, transpose1, transpose2
加密类:        crypto-1, crypto-2, crypto-3
CRC 类:        crc1, crc2, crc3
霍夫曼类:      huffman-01, huffman-02, huffman-03
背包类:        knapsack_naive-1, knapsack_naive-2, knapsack_naive-3
洗牌类:        shuffle0, shuffle1, shuffle2
SL 类:         sl1, sl2, sl3
H 系列:        h-1-01, h-1-02, h-1-03, h-4-01, h-4-02, h-4-03, h-5-01, h-5-02, h-5-03,
               h-8-01, h-8-02, h-8-03, h-9-01, h-9-02, h-9-03, h-10-01, h-10-02, h-10-03
优化调度类:    optimization_scheduling1, optimization_scheduling2, optimization_scheduling3
```

### B. GCC O2/O3 典型优化手段参考

GCC O2 通常包含：
- 常量传播与折叠
- 公共子表达式消除
- 死代码消除
- 循环不变量外提
- 标量替换（Mem2Reg）
- 小函数内联
- 循环展开（小因子）
- 强度削弱
- 分支预测优化（csel）
- 寄存器分配优化

GCC O3 额外包含：
- 激进的内联（更大函数）
- 更大的循环展开因子
- 自动向量化
- 循环分块/平铺
- 更激进的别名分析
- 函数克隆与特化

### C. ARMv8-A 关键指令参考

| 指令类别 | 关键指令 | 优化意义 |
|----------|----------|----------|
| 算术 | `add`, `sub`, `mul`, `madd`, `msub` | 基本运算 |
| FMA | `fmadd`, `fmsub`, `fnmadd`, `fnmsub` | 乘加融合，减少指令 |
| NEON 向量 | `ld1`, `st1`, `add`, `mul`, `fmla` | SIMD 并行 |
| 条件选择 | `csel`, `cset`, `csinc` | 消除分支 |
| 移位 | `lsl`, `lsr`, `asr` | 强度削弱 |
| 位运算 | `and`, `orr`, `eor`, `bic` | 位模式优化 |
| 成对访问 | `ldp`, `stp` | 减少内存指令 |
| 预取 | `prfm` | 缓存优化 |
