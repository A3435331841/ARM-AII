# 性能样例汇编档案与优化推进方案

## 1. 文档目的

本方案用于把“性能样例优化”从零散调试，升级为一套可持续执行、可复盘、可检查、可逐步逼近强编译器水平的工作流。

目标不是一次性“拍脑袋加优化”，而是建立一条长期可执行的闭环：

1. 为每个性能样例沉淀完整的汇编档案
2. 用 `sycc_func`、`sycc O1`、`gcc O2`、`gcc O3` 四份汇编做对照
3. 根据 `functional -> sycc O1 -> gcc O2/O3` 的差异推断该样例真正需要的优化方向
4. 对照我们的技术路线方案，判断这些优化“按理应不应该已经吃到”
5. 如果没有吃到，就深入检查代码，定位是：
   - 优化根本没实现
   - 优化实现了但没接进 pipeline
   - pass 顺序不对
   - 中间 IR 没有形成 pass 需要的 canonical form
   - lowering/后端把前面优化成果破坏了
   - 目标相关实现不完整（AArch64/A53/寄存器分配/调度/寻址模式）
6. 最终把每一个样例、每一个类别逐步推到更高优化水平

这是一个“基于证据推进优化”的方案，不是“凭感觉堆 pass”的方案。

---

## 2. 核心原则

### 2.1 平台实际命令优先

题目规定：

- 功能测试：`compiler -S -o testcase.s testcase.sy`
- 性能测试：`compiler -S -o testcase.s testcase.sy -O1`

因此，性能分析时最重要的一份 `sycc` 汇编，不是 `-O3`，而是**平台真实会调用的 `-O1`**。

当前仓库状态下，公开优化入口只保留 `-O1`，因此：

- `sycc -O1` = 平台相关的最强优化输出
- `sycc -O2` / `sycc -O3` 不支持，不再归档

因此汇编归档只保留：

1. `sycc_func.s`：功能测试路径基线（不传优化参数）
2. `sycc_O1.s`：平台会实际触发的最强优化输出
3. `gcc_O2.s`：现代编译器参考线
4. `gcc_O3.s`：现代编译器更激进参考线

### 2.2 必须分析“平台实际输出路径”

汇编档案必须由**实际评测会走的代码路径**生成，而不是“实验性后端”生成。

当前默认 `-S` 输出路径是默认代码生成路径，不应在生成档案时临时开启额外环境变量，如：

- 不默认开启 `SYCC_USE_LIR`
- 不默认开启仅调试用的特殊 dump/trace 行为
- 不默认开启仅实验性性能优化开关

除非后续明确决定“平台提交版本默认改走另一条后端路径”，否则档案采集必须以当前平台真实路径为准。

### 2.3 一切分析都必须是“通用优化”，不能是样例特判

允许：

- 用公开性能样例离线分析
- 用 gcc O2/O3 汇编学习现代编译器思路
- 根据样例总结出通用优化模式
- 调整通用 pass、通用 lowering、通用目标后端规则

不允许：

- 按样例文件名做特判
- 按源码文本片段做特判
- 针对公开样例硬编码常量结果
- 针对某个 case 专门发射定制汇编
- 读取性能输入后预计算答案
- 在编译器里识别“这是 01_mm1 / fft0 / huffman-02”再走特殊逻辑
- 引入平台链接环境中不存在的额外外部符号

优化必须保持**语义等价、可泛化、可解释**。

### 2.4 分析不是终点，优化必须闭环

本方案不是“做完汇编对比和原因分析就切换下一个样例类”。

**分析之后必须进入优化闭环。**

也就是说，对每一个样例类，工作顺序必须是：

1. 建档
2. 对比
3. 推断优化方向
4. 检查代码与 pass/pipeline/backend 问题
5. 实施优化
6. 重新生成汇编与性能结果
7. 判断该类是否还有明确、低风险、通用的下一步优化
8. 记录继续优化、暂时封板或切换工作类的依据

如果只是“知道问题在哪”，但还没有验证实现或形成 backlog，不能直接把分析当成优化完成。

---

## 2.5 样例类推进标准

这里的标准用于保持工程闭环，不再要求 score 必须大于 100 才能切换工作类。

### 工作单元定义

后续优化推进的基本工作单元不是“一个单独样例”，也不是“一个大而泛的算法家族”，而是：

**一个样例类 = 3 个同系列性能样例**

例如：

- `01_mm1 / 01_mm2 / 01_mm3`
- `03_sort1 / 03_sort2 / 03_sort3`
- `conv2d-1 / conv2d-2 / conv2d-3`
- `fft0 / fft1 / fft2`
- `crc1 / crc2 / crc3`
- `crypto-1 / crypto-2 / crypto-3`
- `huffman-01 / huffman-02 / huffman-03`
- `matmul1 / matmul2 / matmul3`
- `many_mat_cal-1 / many_mat_cal-2 / many_mat_cal-3`
- `optimization_scheduling1 / optimization_scheduling2 / optimization_scheduling3`
- `shuffle0 / shuffle1 / shuffle2`
- `sl1 / sl2 / sl3`
- `transpose0 / transpose1 / transpose2`

若某个主题下公开样例多于 3 个，则应拆成多个“三样例类”；若命名不整齐，则在 `classes.yaml` 中明确分组。

### 评分标准

平台参考分定义为：

`score = 100 * (gcc_O2_time / sycc_time)`

因此：

- `score = 100`：等于 gcc -O2
- `score > 100`：快于 gcc -O2

### 类阶段完成条件

一个样例类至少满足以下条件，才允许讨论暂时封板或切换到下一个类：

1. 该类 3 个样例都功能正确
2. 该类 3 个样例都完成汇编建档
3. 该类 3 个样例都完成分析报告
4. 该类 3 个样例都完成代码检查矩阵
5. 已明确 `sycc O1` 相对功能路径和 gcc O2/O3 的主要差距
6. 已完成一轮或多轮通用优化验证，或形成明确的后续 backlog
7. score 有记录，可用于比较收益，但不是硬性切类条件

切换工作类时必须写清楚：

- 当前类已经修掉了哪些通用问题
- 还有哪些问题因为风险、工作量或依赖原因暂时进入 backlog
- 切换后不会丢失当前类的复测入口和回归脚本

如果当前类仍有明显、低风险、可泛化的优化点，默认继续当前类；如果只剩高风险或大改动项，可以记录 backlog 后切换。

---

## 3. 合规边界（必须遵守）

### 3.1 允许的离线分析行为

以下行为属于离线工程分析，合理且必要：

- 为公开性能样例保存多版本汇编
- 对比 `sycc_func / sycc_O1 / gcc_O2 / gcc_O3`
- 手工或脚本化标注热点循环、寻址模式、调用模式
- 建立样例类别、优化 gap、代码检查矩阵

### 3.2 不得触碰的违规边界

必须明确写进工作约束，后续每次优化都要回看：

1. **不得做样例识别型优化**
   - 不得按文件名
   - 不得按字符串常量
   - 不得按固定 AST 形状
   - 不得按注释或测试目录位置

2. **不得做输入输出特判**
   - 不得利用公开输入预计算结果
   - 不得把某个 public case 的输出逻辑内嵌进 compiler

3. **不得依赖非官方运行时环境**
   - 编译器生成的汇编应只依赖评测环境实际可用的符号和链接方式
   - 如要引入额外运行时（例如并行 runtime），必须先证明评测链接链路可用，否则不能把它当默认方案

4. **不得让分析档案影响提交编译**
   - 生成的 `.s`、`.c`、分析文本必须放在独立目录
   - 不能被 `compiler/CMakeLists.txt` 的源码 glob 纳入构建
   - 不能干扰评测程序识别唯一主程序

5. **不得把 gcc 汇编直接照搬为 case-specific 模板**
   - 可以学习思路
   - 不可以按样例复制模式到编译器里只服务于该样例

---

## 4. 档案目录设计

### 4.1 顶层目录位置

建议放在仓库根目录下：

`performance_optimization/`

原因：

1. 它是项目级分析资产，不属于 `compiler/` 源码树
2. 不会被 `compiler/CMakeLists.txt` 中 `src/*.cpp` 的递归 glob 误纳入
3. 与 `测试样例/performance` 是一对一映射关系，路径清晰
4. 后续可以整体提交，也可以整体忽略，不影响编译器主体

### 4.2 目录结构

建议采用如下结构：

```text
performance_optimization/
├── plan.md                              # 本方案文档
├── manifest/
│   ├── cases.csv                        # 60 个性能样例清单
│   ├── classes.yaml                     # 样例分类定义
│   ├── toolchain.txt                    # 记录 sycc/gcc/环境版本
│   └── policy.md                        # 合规边界摘要
├── records/
│   ├── 01_mm1/
│   │   ├── source.sy
│   │   ├── source.c
│   │   ├── asm/
│   │   │   ├── sycc_func.s
│   │   │   ├── sycc_O1.s
│   │   │   ├── gcc_O2.s
│   │   │   └── gcc_O3.s
│   │   ├── normalized/
│   │   │   ├── sycc_func.norm.s
│   │   │   ├── sycc_O1.norm.s
│   │   │   ├── gcc_O2.norm.s
│   │   │   └── gcc_O3.norm.s
│   │   ├── analysis/
│   │   │   ├── case_report.md
│   │   │   ├── hot_paths.md
│   │   │   ├── missing_optimizations.md
│   │   │   └── code_checklist.md
│   │   └── meta/
│   │       ├── compile_commands.txt
│   │       ├── timings.txt
│   │       └── notes.txt
│   └── ...
├── summaries/
│   ├── by_case.md
│   ├── by_class.md
│   ├── by_optimization.md
│   ├── pass_gap_matrix.md
│   └── backend_gap_matrix.md
└── scripts/
    ├── gen_perf_asm_corpus.sh
    ├── normalize_asm.py
    ├── summarize_perf_cases.py
    ├── diff_case.sh
    └── check_compliance.py
```

### 4.3 为什么要保留 `source.c`

`gcc O2/O3` 的参考汇编不是直接编 `.sy` 得到的，而是先通过现有 `compiler/test/sy2c.pl` 转换成 C 再编译。

因此每个 case 目录里应保留：

- `source.sy`
- `source.c`

这样后续任何对比都有可复现性。

---

## 5. 汇编采集规范

### 5.1 编译器版本要求

#### `sycc` 汇编

必须使用**干净 Release 编译器**，原因：

1. 需要尽量贴近平台真实行为
2. 诊断/调试构建会改变编译器自身性能
3. 某些超长样例（如 `29_long_line`）在非 Release 构建下会因编译器慢而超时，误导分析

建议固定使用：

```bash
cmake -S compiler -B compiler/build-release -DCMAKE_BUILD_TYPE=Release -DCMAKE_CXX_FLAGS=
cmake --build compiler/build-release --target compiler -j1
```

之后统一使用：

```bash
compiler/build-release/compiler
```

#### gcc 参考汇编

统一使用本地 AArch64 交叉 gcc：

```bash
aarch64-linux-gnu-gcc
```

理由：

1. 当前性能 harness 已经使用它
2. 目标架构一致
3. 参考线可复现

### 5.2 四份汇编的精确生成方式

对每个性能样例 `<case>.sy`：

#### 1. `sycc_functional.s`

```bash
compiler/build-release/compiler -S -o records/<case>/asm/sycc_functional.s 测试样例/performance/<case>.sy
```

意义：
- 提供题目功能测试路径的对照基线
- 用于看我们至少吃到了哪些显然应该吃到的基础优化

#### 2. `sycc_O1.s`

```bash
compiler/build-release/compiler -S -O1 -o records/<case>/asm/sycc_O1.s 测试样例/performance/<case>.sy
```

意义：
- 平台性能测试真实会调用
- `O1` 是唯一公开性能优化线，因此这是**我们真正应优化到的目标产物**

#### 3. `gcc_O2.s`

```bash
perl compiler/test/sy2c.pl 测试样例/performance/<case>.sy > records/<case>/source.c
aarch64-linux-gnu-gcc -S -O2 -I compiler/runtime records/<case>/source.c -o records/<case>/asm/gcc_O2.s
```

意义：
- 现代编译器常规优化线参考

#### 4. `gcc_O3.s`

```bash
aarch64-linux-gnu-gcc -S -O3 -I compiler/runtime records/<case>/source.c -o records/<case>/asm/gcc_O3.s
```

意义：
- 现代编译器更激进优化线参考

### 5.3 同时记录的元信息

每个 case 除汇编外还必须记录：

- 使用的 `sycc` 可执行文件路径
- `sycc` git commit / 本地修改状态
- gcc 版本
- 生成命令
- 生成日期
- 是否默认后端路径
- 是否使用特殊环境变量

最低要求写进：

`records/<case>/meta/compile_commands.txt`

---

## 6. 汇编归一化规范

原始 `.s` 必须原样保留；但为了 diff 和结构分析，还需要保留一套“归一化视图”。

### 6.1 原始汇编不可丢

原因：

- 原始汇编保留完整语义信息
- 便于以后验证“当前 diff 结论是否由归一化脚本引入偏差”

### 6.2 归一化汇编建议做的事情

可对副本做如下清洗：

1. 去掉只与文件名/生成时间有关的注释
2. 统一 label 格式（仅限副本）
3. 对空行、缩进、注释做统一
4. 统计每个函数的：
   - 指令条数
   - load/store 数
   - branch 数
   - call 数
   - 浮点指令数
   - 乘加 / 移位 / 地址计算模式

注意：

- 归一化副本用于分析
- 不允许覆盖原始 `.s`

---

## 7. 每个样例必须形成的分析文档

每个性能样例的 `analysis/case_report.md` 必须包含以下固定章节。

### 7.1 样例概况

- 样例名
- 规模特征
- 算法类型
- 主要数据类型（int / float / mixed）
- 热点是否明显在：
  - 循环
  - 数组访存
  - 函数调用
  - 分支
  - 位运算

### 7.2 `sycc_func` 观察

必须回答：

- 是否存在明显冗余 load/store
- 是否有重复地址计算
- 是否大量临时结果落栈
- 是否循环体膨胀
- 是否有明显未折叠常量
- 是否有明显可消掉的分支

### 7.3 `sycc_O1` 相对 `sycc_func` 已吃到的优化

必须逐条写：

- 吃到了什么
- 汇编证据在哪里
- 对应我们哪类 pass / 哪段代码起作用

不能只写“看起来优化了很多”。

### 7.4 `gcc_O2/O3` 相对 `sycc_O1` 领先在哪里

必须逐条写：

- 领先点
- 汇编层面的直接证据
- 这说明什么类型的优化我们没吃到

例如：

- gcc 把多重索引乘法化成更紧凑的地址模式，而我们仍是链式乘加
- gcc 内层循环更短，说明我们少了 LICM / strength reduction / constant hoist
- gcc 不再调用某个小函数，说明我们缺 inline / IPSCCP / dead arg elimination
- gcc 有更好的浮点寄存器使用或更少 spill，说明后端寄存器分配或调用约定处理不够好

### 7.5 按技术路线“理论上应当吃到的优化”

这一节必须对照我们的技术路线和当前代码现状，列出：

- **理论应当吃到**
- **当前已经吃到**
- **当前没有吃到**

格式必须清晰，例如：

| 优化手段 | 理论应吃到 | 当前吃到 | 证据 / 问题位置 |
|---|---|---|---|
| Mem2Reg | 是 | 是 | MIR 中局部变量已 SSA 化 |
| LICM | 是 | 部分 | 循环不变量仍留在内层 |
| LSR | 是 | 否 | 地址步长仍在循环中重复乘法 |
| LoopUnroll | 是 | 部分 | 外层未展开，内层仅展开 2 次 |
| LoopVectorize | 是（若 float/int32 可行） | 否 | 汇编无向量指令 |

### 7.6 根因定位

对每个“没吃到”的优化，必须归类到以下某一种：

1. pass 根本不存在
2. pass 存在但没注册进 pipeline
3. pass 注册了但触发条件过严
4. pass 需要的 canonical form 没有提前形成
5. pass 做了，但后续 lowering 把收益抹掉了
6. AArch64 后端没有利用高层信息
7. 默认评测路径没走到该后端
8. 目标相关实现（A53/寄存器分配/调度）不到位

### 7.7 下一步动作

必须具体到：

- 改哪个 pass
- 改哪个 lowering
- 调整什么 pass 顺序
- 改哪个后端文件
- 预期能改善什么汇编特征

---

## 8. 样例分类方案

不能只按文件名逐个散打，必须建立“**三样例类**”，并且以“类”为单位推进优化。

### 8.1 两层分类

为了既满足“每类 3 个样例”的推进要求，又保留更高层的技术共性，分类应分两层：

#### 第一层：工作类（必须是 3 个样例）

这是优化推进、评分记录、是否允许切换下一类的基本单位。

例子：

- `01_mm1 / 01_mm2 / 01_mm3`
- `03_sort1 / 03_sort2 / 03_sort3`
- `conv2d-1 / conv2d-2 / conv2d-3`
- `crc1 / crc2 / crc3`
- `crypto-1 / crypto-2 / crypto-3`
- `fft0 / fft1 / fft2`
- `huffman-01 / huffman-02 / huffman-03`
- `knapsack_naive-1 / knapsack_naive-2 / knapsack_naive-3`
- `many_mat_cal-1 / many_mat_cal-2 / many_mat_cal-3`
- `matmul1 / matmul2 / matmul3`
- `optimization_scheduling1 / optimization_scheduling2 / optimization_scheduling3`
- `shuffle0 / shuffle1 / shuffle2`
- `sl1 / sl2 / sl3`
- `transpose0 / transpose1 / transpose2`

#### 第二层：优化家族

这是用来复用分析方法、抽象优化手段和总结 pass gap 的高层分类。

也就是说：

- “推进”按三样例工作类来推进
- “总结规律”按优化家族来总结

### 8.2 优化家族建议

#### A. 密集线性代数家族

典型工作类：

- `01_mm*`
- `matmul*`
- `conv2d-*`
- `many_mat_cal-*`
- `transpose*`

重点观察：

- 多重循环结构
- 数组步长
- 重复地址计算
- 循环不变量
- 展开与指令调度
- 是否应触发向量化

理论应重点吃到：

- LoopSimplify / LoopRotate
- LICM
- LSR / IndVarSimplify
- LoopUnroll
- PolyhedralTile / interchange
- LoopVectorize / SLPVectorize
- AArch64 addressing mode / mul-add / frame lowering / scheduler

#### B. 排序 / 置换 / 分支家族

典型工作类：

- `03_sort*`
- `shuffle*`

重点观察：

- 分支预测不友好
- 条件跳转密度
- 小循环展开
- 交换逻辑是否冗余落栈

理论应重点吃到：

- SimplifyCFG
- JumpThreading
- GVN
- DCE / ADCE
- ConstantHoist
- Peephole

#### C. 位运算 / 校验 / 压缩家族

典型工作类：

- `crc*`
- `crypto-*`
- `huffman-*`

重点观察：

- 位移、按位与或异或
- 表查找
- 分支与掩码
- 常量传播和强度削减

理论应重点吃到：

- InstCombine
- SCCP / IPSCCP
- GVN
- ConstantHoist
- Strength reduction
- Backend bitwise peephole

#### D. 数值 / 变换 / 浮点家族

典型工作类：

- `fft*`
- `sl*`

重点观察：

- 浮点计算
- 调用展开
- 常量与中间值复用
- 浮点寄存器利用

理论应重点吃到：

- Inline / IPSCCP
- GVN
- LoadStoreElim
- ConstantHoist
- Float lowering correctness
- AArch64 浮点路径优化

#### E. 动态规划 / 状态转移家族

典型工作类：

- `knapsack_naive-*`
- 部分 `h-*` synthetic triple

重点观察：

- 内层状态转移
- 数组访存模式
- 循环展开收益
- 分支简化

理论应重点吃到：

- LICM
- GVN
- LoadStoreElim
- LoopUnroll
- Alias / DependenceAnalysis 支撑

#### F. 调度 / 结构化综合家族

典型工作类：

- `optimization_scheduling*`
- 部分 `h-*` synthetic triple

重点观察：

- 指令级并行度
- 调度顺序
- spill / reload 密度
- 地址模式选择

理论应重点吃到：

- Scheduler
- RegAlloc
- Peephole
- FrameLowering
- A53-specific scheduling

---

## 9. 代码检查矩阵（按优化家族对照代码）

当一个样例显示“某类优化没吃到”，必须按下面矩阵检查。

### 9.1 标量优化类

优先检查：

- `compiler/src/Transforms/Scalar/InstCombine.cpp`
- `compiler/src/Transforms/Scalar/SCCP2.cpp`
- `compiler/src/Transforms/Scalar/GVN.cpp`
- `compiler/src/Transforms/Scalar/DCE.cpp`
- `compiler/src/Transforms/Scalar/DSE.cpp`
- `compiler/src/Transforms/Scalar/JumpThreading.cpp`
- `compiler/src/Transforms/Scalar/ConstantHoist.cpp`
- `compiler/src/Transforms/Scalar/SimplifyCFG.cpp`
- `compiler/src/Transforms/Scalar/LSE.cpp`

要问的问题：

1. pass 在 pipeline 里吗？
2. pass 的触发前提是否满足？
3. 优化后是否被后续 pass 或 lowering 破坏？

### 9.2 循环优化类

优先检查：

- `compiler/src/Transforms/Scalar/LoopSimplify2.cpp`
- `compiler/src/Transforms/Scalar/LoopRotateReal.cpp`
- `compiler/src/Transforms/Loop/LICM.cpp`
- `compiler/src/Transforms/Loop/LoopStrengthReduce.cpp`
- `compiler/src/Transforms/Scalar/LSR2.cpp`
- `compiler/src/Transforms/Loop/LoopUnroll.cpp`
- `compiler/src/Transforms/Scalar/LoopFusion.cpp`
- `compiler/src/Transforms/Polyhedral/*`

要问的问题：

1. 目标循环是否先被 canonicalize？
2. trip count / IV 信息是否成功进入分析？
3. 是否有 dependence / alias 信息阻止优化？
4. polyhedral pass 是否只是“声明存在”但没有真正改 IR？

### 9.3 向量化类

优先检查：

- `compiler/src/Transforms/Vectorize/LoopVectorizeReal.cpp`
- `compiler/src/Transforms/Vectorize/SLPVectorize2.cpp`
- `compiler/src/CodeGen/Vectorize/NEONVectorizer.cpp`
- `compiler/src/Target/AArch64/AArch64ISelPattern.cpp`
- `compiler/src/Target/AArch64/AsmPrinter*.cpp`

要问的问题：

1. MIR 是否已经产生 `VLoad / VAdd / ...` 这类节点？
2. 默认平台路径是否真的会把这些节点转成最终汇编？
3. 是否只在实验性后端有效，默认提交路径吃不到？
4. 是否缺 NEON 寄存器类、向量 calling convention、向量 emit 支持？

### 9.4 IPO / 调用优化类

优先检查：

- `compiler/src/Transforms/IPO/Inliner.cpp`
- `compiler/src/Transforms/IPO/InlinerV2.cpp`
- `compiler/src/Transforms/IPO/Inliner3.cpp`
- `compiler/src/Transforms/IPO/IPSCCP.cpp`
- `compiler/src/Transforms/IPO/DeadArgElimReal.cpp`
- `compiler/src/Transforms/IPO/GlobalOpt2.cpp`

要问的问题：

1. 小函数为什么没被 inline？
2. 常量参数为什么没被传播？
3. 死参数 / 死函数为什么还在？
4. 模块级 pass 是否被正确接进当前实际使用的 pipeline？

### 9.5 默认代码生成路径 / 后端类

优先检查：

- `compiler/src/Common/Driver.cpp`
- `compiler/src/Target/AArch64/AsmPrinter.cpp`
- `compiler/src/Target/AArch64/AsmPrinter_Emit.cpp`
- `compiler/src/Target/AArch64/AsmPrinter_Utils.cpp`
- `compiler/src/CodeGen/SelectionDAG/*`
- `compiler/src/CodeGen/RegAlloc/RegAllocGreedy.cpp`
- `compiler/src/CodeGen/Scheduling/PreRAScheduler.cpp`
- `compiler/src/LIR/LIRAsmPrinter.cpp`

要问的问题：

1. 当前平台真实路径到底走 MIR AsmPrinter 还是 LIR backend？
2. 高层优化收益有没有在这里丢失？
3. 是否缺寻址模式合并、乘加模式、成对访存、寄存器分配、调度？
4. A53 特化逻辑是否只在非默认路径里存在？

---

## 10. 执行顺序（必须按阶段推进）

### 阶段 A：建立静态档案库

交付物：

- `performance_optimization/manifest/cases.csv`
- `performance_optimization/manifest/classes.yaml`
- `performance_optimization/records/<case>/...`

完成标准：

- 60 个性能样例全部有四份汇编
- 每个 case 都有命令记录和工具链记录

### 阶段 B：做第一轮“结构差异分析”

交付物：

- 每个样例一个 `case_report.md`

完成标准：

- 每个样例都写出：
  - `sycc_func -> sycc_O1` 已吃到优化
  - `sycc_O1 -> gcc_O2/O3` 主要 gap

### 阶段 C：建立“优化 gap -> 代码位置”矩阵

交付物：

- `summaries/pass_gap_matrix.md`
- `summaries/backend_gap_matrix.md`

完成标准：

- 每个 gap 至少落到：
  - pass 缺失
  - pass 未接线
  - pass 顺序问题
  - IR 形态问题
  - lowering 问题
  - 后端问题

### 阶段 D：按类别推进优化

这里必须强调：

- 推进单位是“一个三样例工作类”
- 切换条件是“当前工作类已经形成验证结论和 backlog 后，才允许进入下一个工作类”

建议顺序：

1. 先在收益最大的家族中选择一个三样例工作类
   - 例如 `01_mm1/2/3`
2. 完成该类的建档、分析、代码检查、优化、复测
3. 只有当这三个样例都有验证结论和后续 backlog 时，才进入下一个工作类
4. 同一家族内部按三样例工作类依次推进
5. 一个家族形成稳定方法论后，再切到下一个家族

推荐优先级：

1. `01_mm*`
2. `matmul*`
3. `conv2d-*`
4. `03_sort*`
5. `crc*`
6. `crypto-*`
7. `fft*`
8. `optimization_scheduling*`

原因：

- 前几类最容易体现循环、寻址、展开、调度和向量化收益
- 也最容易从 gcc O2/O3 汇编里直接观察到我们的结构性差距

### 阶段 E：每次优化后的硬性回归

每一轮修改后必须重新验证：

1. Release 编译器是否能构建
2. 140 个功能测试是否全过
3. 60 个性能样例是否至少不回退 correctness
4. 当前工作类的 3 个样例汇编差距是否实际缩小
5. 当前工作类的 3 个样例 score 是否已记录，且没有非预期大幅回退

只有第 1~5 条全部满足，当前工作类才允许记录为本轮可封板。

---

## 11. 每一轮优化的检查清单

每做一轮优化，必须逐项勾选：

1. 这次改动服务的是哪一个三样例工作类？
2. 它对应哪一类理论应吃到的优化？
3. 证据是什么？
4. 改动是通用的吗？有没有样例特判倾向？
5. pass 是否接在真实平台路径上？
6. 显式 `-O1` 下是否真的生效？
7. 汇编是否真的改善，而不是只改了 IR 文本？
8. 140 个功能测试是否仍然全过？
9. 是否引入了新的外部符号或链接依赖？
10. 是否会明显增加编译器自身编译时间，造成评测总时长风险？
11. 当前三样例工作类的 score 是否已记录并与上一轮对比？
12. 如果要切换工作类，当前类的剩余问题是否已进入 backlog？

---

## 12. 与当前技术路线的对齐关系

这套方案与我们当前技术路线是完全对齐的：

### 12.1 HIR 层

目标：

- 结构化控制流
- 数组语义保留
- Affine / Polyhedral 机会

这要求我们在汇编分析时重点关注：

- 循环是否已经被 canonicalize
- 高层数组访问信息是否一路传到 MIR / backend

### 12.2 MIR 层

目标：

- 绝大多数通用优化应在这里发生

这要求我们把 `sycc_func -> sycc_O1` 的差异，主要解释为：

- SSA 化
- 常量传播
- GVN
- LICM
- DCE
- LSR
- loop transforms
- vectorization

### 12.3 后端层

目标：

- 把 MIR 的收益尽量保留下来，并进一步利用 AArch64/A53 特性

这要求我们重点观察：

- 地址模式
- 成对访存
- 浮点寄存器使用
- spill / reload
- branch layout
- 指令调度

---

## 13. 这份方案的最终交付标准

当这项工作进入稳定阶段时，仓库里应该能看到：

1. 一套完整的性能样例汇编档案目录
2. 每个 case 的分析报告
3. 每个类别的优化 gap 总结
4. 一张从“缺失优化”到“具体代码文件”的检查矩阵
5. 一套明确的整改 backlog：
   - 哪些 pass 该补
   - 哪些 pass 该重排
   - 哪些 lowering 该修
   - 哪些后端实现该补全
6. 每做一轮优化后，都能通过这套档案证明：
   - 我们的汇编确实变好了
   - 而且没有违规
7. 每一个三样例工作类都必须有一个明确的阶段结论：
   - `继续优化`：仍有明确、低风险、可泛化的优化点
   - `暂时封板`：剩余问题已进入 backlog，本轮可以切换工作类

---

## 14. 下一步建议（从本方案落地开始）

按执行优先级，建议下一步直接做：

1. 在 `performance_optimization/manifest/` 下建立 `cases.csv` 和 `classes.yaml`
2. 写 `gen_perf_asm_corpus.sh`，一次性生成 60 个样例的四份汇编
3. 固定使用 `compiler/build-release/compiler` 作为 `sycc_func/O1` 生成器
4. 先完成 60 个 case 的档案沉淀，不急着立刻改优化
5. 优先分析矩阵 / 卷积 / 排序这几类收益最大的样例
6. 形成第一版 `pass_gap_matrix.md` 后，再开始修改 pass 和 backend
7. 从第一个三样例工作类开始，执行“分析 -> 优化 -> 复测 -> 记录 score 与 backlog -> 决定继续或切换”的闭环

这一步做完之后，性能优化工作才算真正从“凭感觉调参”进入“按证据推进工程优化”。
