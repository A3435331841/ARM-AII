# compiler2026-arm 开发执行指南

> 最后更新：2026-05-18
> 目标：从当前状态出发，按明确优先级和验收标准，系统性地提升编译器性能
> 原则：每一步都有可测量的验收指标，做完一步再做下一步，不跳步、不发散
>
> **更新说明（2026-05-18）：** 本文档中的“33 个 pass 实现深度”表和部分根因分析，属于 Phase C / D 之前的历史快照。当前权威状态优先看：
> - `README.md`
> - `DEVELOPMENT_HANDBOOK_v2.md`
> - `workspace_atlas/20_current_project/pass_inventory.md`
> - `workspace_atlas/20_current_project/current_status_summary.md`
>
> 当前与旧表述的主要差异：
> - 默认 `-O1` 已接入 **34** 个 pass
> - `AddressRecurrencePass` 当前为**窄实现 + 真实重写**
> - `RMWPromotionPass` 当前为**窄实现 + 真实重写**
> - `GVNPass` 当前为**保守挂接的 no-op**
> - `GEPOptimizePass` 当前为**安全子集**

---

## 第零章：当前状态精确诊断

### 0.1 已完成的能力

| 类别 | 状态 | 证据 |
|------|------|------|
| 前端（Lexer/Parser/Sema） | ✅ 完整 | functional 100/100, h_functional 40/40 |
| HIR 生成（AST → HIR） | ✅ 完整 | 所有测试用例可编译 |
| 默认 `-O1` pipeline | ✅ 33 pass 已挂接 | `pipeline.cpp` 可验证 |
| 后端 ISel + AsmEmit | ✅ 可用 | 1518 行 isel.cpp，可出正确 AArch64 汇编 |
| Peephole 窥孔优化 | ✅ 可用 | mov 消除、ldp/stp 合并 |
| 六层基础版 demo | ✅ 可运行 | `--six-layer-demo` 已具备 Dependence/IfConversion/SimplifyCFG/JumpThreading，并通过 functional/h_functional |
| 测试 & 验证链 | ✅ 完整 | run_cases.py, bench_cases.py, scoreboard 输出 |
| Pass 注册 & 分析缓存 | ✅ 可用 | AnalysisManager function-scope + invalidate |

### 0.2 当前 33 个 pass 真实实现深度

> **历史快照说明：** 这一节写于默认 `-O1` 仍按 33-pass 口径描述时。当前请以 `pass_inventory.md` 中的 34-pass 主线和每个 pass 的“完整 / 窄实现 / 保守挂接”标记为准。

| Pass | 行数 | 实现深度 | 说明 |
|------|-----:|---------|------|
| Mem2RegPass | 205 | **基本可用** | 单块 Alloca→SSA，缺完整 dom-tree phi 插入 |
| SimplifyPhiPass | ↑ | **完整** | 同源 Phi→Copy |
| DeadPhiElimPass | ↑ | **完整** | 无用 Phi 删除 |
| LowerPhiPass | ↑ | **完整** | Phi→前驱块 Copy |
| EarlyConstFoldPass | 145 | **完整** | 块内 x+0/x*1/x*0 等 |
| EarlyCSEPass | ↑ | **完整** | 块内哈希去重 |
| ConstantFoldPass | 603 | **完整** | 块级常量传播 |
| CopyPropagationPass | ↑ | **完整** | Copy 链折叠 |
| DCEPass | ↑ | **完整** | 定点迭代死代码消除 |
| LoadStoreForwardPass | 78 | **完整** | 块内 store→load 转发 |
| DeadStoreElimPass | ↑ | **完整** | 块内被覆盖 store 删除 |
| GVNPass | 88 | **完整** | dom-tree 值编号去重 |
| PruneUnreachablePass | 82 | **完整** | 不可达块删除+跳转折叠 |
| GEPOptimizePass | ↑603 | **基本可用** | 连续 GEP 合并 |
| SynthConstArrayPass | 89 | **可用** | 常量初始化数组→全局静态 |
| BitIdiomPass | 144 | **可用** | Sub(-1,x)→Not, XOR idiom |
| MulDivOptPass | 59 | **可用** | 常量除法→magic number 标记 |
| RotateIdiomPass | 40 | **可用** | Mul(x,2/4/8)→Shift |
| IRRewritePass | 98 | **完整** | 代数化简 |
| TailCallElimPass | 46 | **基本** | call+ret→标记 |
| TinyHelperInlinePass | 190 | **可用** | 窄范围小函数内联 |
| ReassociatePass | 45 | **骨架** | 仅检测 Add(Add(x,C1),C2)，无真正重关联 |
| SimplifyInstPass | 52 | **骨架** | Sub(x,0)→x, Mul(x,2)→Add |
| GlobalOptPass | 55 | **基本** | 死全局删除 |
| LICMPass | 392(含) | **部分** | 可提纯标量不变量，有迭代限制 |
| LoopSimplifyPass | 51 | **骨架** | 无真正 preheader 构造 |
| IndVarSimplifyPass | 106 | **部分** | 检测归纳变量，未完成强度削减 |
| AddressRecurrencePass | 182 | **框架** | 分析地址模式，未完成重写 |
| LoopIdiomPass | 392(含) | **骨架** | 注册但无实质 idiom 检测 |
| LoopUnrollPass | ↑ | **骨架** | 注册但无展开逻辑 |
| RegAllocPass | 147 | **框架** | 线性扫描分配17寄存器，无 spill |
| CleanupPipelinePass | — | **可用** | 清理用 |
| StatsCollectPass | — | **可用** | 统计收集 |

### 0.3 当前性能差距（基于 2026-05-15 全量跑分）

**严重落后家族（决定最终分数的瓶颈）：**

| 家族 | Ours (ms) | O2 (ms) | 差距倍数 | 根因 |
|------|----------:|--------:|---------:|------|
| sl | 55,585 | 4,189 | **13.3x** | 地址递推 + 栈流量 |
| transpose | 77,241 | 7,845 | **9.8x** | 行基址 + 地址递推 |
| matmul | 180,174(超时) | 44,502 | **>4x** | 地址递推 + RMW |
| 01_mm | 180,201(超时) | 20,224 | **>8.9x** | 地址递推 + RMW |
| h-5 | 129,390 | 26,020 | **5.0x** | 循环热点地址 |
| h-8 | 82,275 | 22,430 | **3.7x** | 循环热点地址 |
| h-1 | 138,644 | 43,548 | **3.2x** | 混合热点 |
| crypto | 1,088 | 250 | **4.3x** | 位运算 + 后端 |

**已经领先或持平的家族（保护不退化）：**

| 家族 | Score vs O2 | 状态 |
|------|------------:|------|
| fft | 344.8% | ✅ 大幅领先 |
| conv2d | 231.6% | ✅ 大幅领先 |
| huffman | 146.4% | ✅ 领先 |
| h-9 | 94.1% | ✅ 持平 |
| crc | 64.8% | ⚠ 略慢但可接受 |

**正确性问题：**
- `optimization_scheduling1/2/3`：我方输出不正确，O2/O3 正确 → **必须修复**

### 0.4 性能差距根因分析

```
当前热点家族性能差距的根本原因链：

a[i*n+j] 地址形状 → 每次循环重新计算 mul+add
                   → 对比 GCC：已重写为 base_ptr += stride 递推
                   → 差距: 每个内层循环迭代多 1-2 条 mul 指令 + 无法用 post-index addressing

sum += a[i][j]    → 每次迭代都做 load → add → store
                   → 对比 GCC：已提升为寄存器累加，最后写回
                   → 差距: 每个迭代多 1 load + 1 store

循环结构           → 未规范化，各 pass 重复匹配 guard/phi/latch
                   → 对比 GCC：规范化后统一处理
                   → 差距: 后续优化无法稳定工作
```

---

## 第一章：执行路线总览

```
阶段 A: 正确性修复 + 安全网           [预计 1-2 天]
阶段 B: 循环规范化                    [预计 2-3 天]
阶段 C: 地址递推重写（最高优先级）      [预计 3-5 天]
阶段 D: RMW 累加器提升               [预计 2-3 天]
阶段 E: 循环变换（展开/融合/idiom）    [预计 3-4 天]
阶段 F: 后端强化                     [预计 3-5 天]
阶段 G: 高级能力（受控引入）           [预计 2-3 天]
```

每个阶段之间设**检查点**：功能测试 100% + 已领先家族不退化。

---

## 第二章：阶段 A — 正确性修复 + 安全网

### A.1 目标

1. 修复 `optimization_scheduling` 正确性问题
2. 建立可靠的回归测试基线
3. 确保后续开发有安全网

### A.2 具体任务

#### A.2.1 修复 optimization_scheduling 输出不正确

```
验收标准：
  python3 tests/run_cases.py ../测试样例/performance/optimization_scheduling*.sy --compiler-arg -O1
  → 3/3 PASS（当前 0/3）
```

**排查步骤：**
1. 用 `-O0` 跑这三个用例，确认 `-O0` 是否正确
2. 如果 `-O0` 正确而 `-O1` 不正确，二分 pass 找出哪个 pass 引入了 miscompilation
3. 在 pipeline.cpp 中逐步注释掉 pass，定位责任 pass
4. 修复该 pass 的 bug

#### A.2.2 建立回归检查脚本

在 `scripts/` 下创建 `regression_check.sh`：

```bash
#!/bin/bash
set -e

echo "=== Build ==="
cmake --build build --target compiler 2>&1 | tail -3

echo "=== Functional O0 ==="
python3 tests/run_cases.py ../测试样例/functional/functional/*.sy 2>&1 | tail -3

echo "=== Functional O1 ==="
python3 tests/run_cases.py ../测试样例/functional/functional/*.sy --compiler-arg -O1 2>&1 | tail -3

echo "=== H-Functional O1 ==="
python3 tests/run_cases.py ../测试样例/functional/h_functional/*.sy --compiler-arg -O1 2>&1 | tail -3

echo "=== Performance Correctness O1 ==="
python3 tests/run_cases.py ../测试样例/performance/*.sy --compiler-arg -O1 2>&1 | tail -5

echo "=== Anchor Benchmarks (protect leaders) ==="
python3 tests/bench_cases.py ../测试样例/performance/fft*.sy ../测试样例/performance/conv2d*.sy ../测试样例/performance/huffman*.sy --compiler-arg -O1 --repeat 3 --modes ours o2 2>&1 | tail -10
```

```
验收标准：
  - functional: 100/100 O0, 100/100 O1
  - h_functional: 40/40 O1
  - performance 正确性: 全 PASS（包括 optimization_scheduling 修复后）
  - fft/conv2d/huffman 不退化（score vs O2 ≥ 当前值的 90%）
```

### A.3 检查点

```
□ optimization_scheduling 3/3 PASS
□ functional 100/100 (O0 + O1)
□ h_functional 40/40 (O1)
□ regression_check.sh 可一键运行
□ 锚点 benchmark (fft/conv2d/huffman) 无退化
```

---

## 第三章：阶段 B — 循环规范化

### B.1 为什么必须先做这一步

当前所有循环优化（地址递推、RMW、展开、融合、LICM）都在各自重复识别 loop 结构。
没有规范化的 loop 入口，后续每一个 pass 都不稳定。

### B.2 具体任务

#### B.2.1 完善 LoopSimplifyPass（~51 行 → ~200 行）

当前 `src/opt/passes/loop/loop_simplify.cpp` 只有 51 行骨架。需要补充：

**必须实现的能力：**

1. **Preheader 插入**
   - 如果 loop header 有非 back-edge 的前驱 > 1 个，插入 preheader 块
   - 把所有非 back-edge 前驱重定向到 preheader
   - preheader 跳转到 header

2. **单 Latch 规范化**
   - 如果 loop 有多个 latch（回边源），插入公共 latch 块
   - 所有回边重定向到公共 latch

3. **退出块规范化**
   - 确保 loop 退出边指向的块只有 loop 内的前驱

```
验收标准：
  对下列模式的 SysY 程序编译后确认：
  1. 简单 for 循环：header 有且仅有一个 preheader 前驱 + 一个 back-edge 前驱
  2. 嵌套 for 循环：内外层各自有 preheader
  3. while 循环：同上

  测试方法：
  - 添加 --dump-loops 选项，输出每个 loop 的结构信息
  - 用 tests/test_loop_normalize.py 验证
  
  功能验证：
  - functional 100/100 (O0 + O1)
  - h_functional 40/40 (O1)
  - 无退化
```

#### B.2.2 完善 LoopDescriptor / LoopInfo

在 `src/ir/loop_ir.h`（当前 106 行）中确保 CanonicalLoop 具备：

```cpp
struct CanonicalLoop {
    hir::Function* function;
    std::string header_label;       // loop header 块标签
    std::string preheader_label;    // preheader 块标签（B.2.1 保证存在）
    std::string latch_label;        // 唯一 latch 块标签
    std::string exit_label;         // 主退出块标签
    std::vector<std::string> body_labels;  // loop body 所有块

    // trip count 信息
    bool is_counted;                // 是否为计数循环
    int64_t trip_count;             // 静态 trip count（-1 表示动态）
    std::string iv_reg;             // 归纳变量寄存器名
    std::string iv_init_reg;        // 归纳变量初始值
    std::string iv_step_reg;        // 归纳变量步长
    std::string iv_bound_reg;       // 归纳变量上界

    // 嵌套
    std::vector<CanonicalLoop> inner_loops;
};
```

```
验收标准：
  - lower_hir_to_loop 可为所有 counted loop 正确填写上述字段
  - 嵌套循环结构正确反映层次关系
  - test_six_layer_loop_view.py 继续 PASS
  - 新增 test_loop_descriptor.py 覆盖：
    · 简单 for(i=0;i<n;i++) → counted=true, iv_reg 正确
    · 嵌套 for → 内外层各自正确
    · while(cond) → counted=false
```

#### B.2.3 Loop Rotate (while → do-while)

将 `while(cond) { body }` 转换为 `if(cond) { do { body } while(cond) }`。

这对后续循环优化（展开、软件流水、LSR）至关重要。

```
验收标准：
  - 新文件 src/opt/passes/loop/loop_rotate.cpp
  - 只处理单 exit 的 counted loop
  - 功能测试全过
  - test_loop_rotate.py 验证 header 的条件判断移到 latch
```

### B.3 检查点

```
□ LoopSimplifyPass 可为每个 loop 构造 preheader + 单 latch
□ LoopDescriptor 可输出完整结构信息
□ Loop Rotate 基本可用
□ functional 100/100, h_functional 40/40
□ 六层测试全过
□ fft/conv2d/huffman 无退化
```

---

## 第四章：阶段 C — 地址递推重写（最高优先级）

### C.1 为什么这是最高优先级

根据 benchmark 数据：

- `sl1`: 40s vs O2 的 2.8s → **14x 差距**
- `transpose0`: 19s vs O2 的 1.7s → **11x 差距**  
- `matmul`: 超时 vs O2 的 44s → **>4x 差距**

这些家族的共同瓶颈是 `a[i*n+j]` 类地址每次重新计算。

### C.2 目标状态

将：
```c
for (int i = 0; i < m; i++)
    for (int j = 0; j < n; j++)
        sum += a[i * n + j];
```

的地址计算从：
```asm
// 每次内层迭代
mul  x8, x_i, x_n       // i*n
add  x9, x8, x_j        // i*n+j
lsl  x10, x9, #2         // (i*n+j)*4
ldr  w11, [x_base, x10]  // load
```

重写为：
```asm
// 外层循环计算行基址
mul  x8, x_i, x_n
lsl  x8, x8, #2
add  x_row_base, x_base, x8  // row_base = &a[i*n]

// 内层循环用 post-index 递推
ldr  w11, [x_row_base], #4   // load + row_base += 4
```

### C.3 具体实现步骤

#### C.3.1 SCEV-lite：标量演化分析

在 `src/analysis/` 新增轻量 SCEV：

```
文件：src/analysis/scev_lite.h / scev_lite.cpp

功能：
  对于 loop 内的 Phi+BinOp 链，判定其演化形式：
  - Constant: 值不变
  - AddRec{start, step}: 线性递增/递减（最常见）
  - Unknown: 无法判定

接口：
  SCEVResult analyzeSCEV(const hir::Instruction& phi, const CanonicalLoop& loop);
  
  struct SCEVResult {
      enum Kind { Constant, AddRec, Unknown };
      Kind kind;
      std::string start_reg;   // AddRec 的起始值
      std::string step_reg;    // AddRec 的步长（寄存器名或立即数标记）
      int64_t step_imm;        // 如果步长是常量
      bool step_is_const;
  };
```

```
验收标准：
  - 对 for(i=0;i<n;i++) 中的 i，返回 AddRec{0, 1}
  - 对 a[i*n+j] 中的 i*n+j，返回 AddRec{i*n, 1}（相对内层循环 j）
  - 单测覆盖上述两种模式
```

#### C.3.2 地址递推重写 Pass

重写 `src/opt/passes/loop/address_recurrence.cpp`（当前 182 行框架 → ~400 行实际实现）：

**算法：**

```
对每个内层 counted loop:
  1. 收集所有 GEP 指令
  2. 对每个 GEP 的 index 求 SCEV
  3. 如果 index = AddRec{base, step}:
     a. 在 preheader 中计算 initial_addr = array_base + base * elem_size
     b. 在 latch 中插入 addr += step * elem_size
     c. 将 GEP 替换为直接使用递推地址
  4. 如果 step 是常量且 = 1:
     a. 地址增量 = elem_size（通常 4 bytes for int/float）
     b. 可使用 post-index addressing mode
```

**关键模式匹配：**

```
模式 1: a[i*n+j]（行优先二维访问）
  外层循环 i: row_base = a + i*n*4  (在外层 preheader 计算)
  内层循环 j: addr = row_base + j*4  → addr = row_base; addr += 4

模式 2: a[i]（一维顺序访问）
  addr = a + i*4  → addr = a; addr += 4

模式 3: a[i*stride]（固定步长访问）
  addr = a + i*stride*4  → addr = a; addr += stride*4
```

```
验收标准（必须全部达到）：

  编译级验证：
  - 用 --dump-ir 对比重写前后的 IR
  - 重写后的内层循环不再包含 Mul 指令用于地址计算
  - GEP 被替换为 Phi+Add 递推链

  正确性验证：
  - functional 100/100 (O0 + O1)
  - h_functional 40/40 (O1)
  - performance 正确性全 PASS

  性能验证（核心指标）：
  - sl1: 从 ~40s 降到 <15s（目标 <8s）
  - transpose0: 从 ~19s 降到 <6s（目标 <3s）
  - matmul1: 从超时降到 <60s 内完成（目标 <30s）
  - fft/conv2d/huffman 不退化
```

#### C.3.3 行基址外提（配合 LICM）

完善 `LICMPass` 使其能将行基址计算外提：

```
对 a[i*n+j]:
  外层循环 body 中的 row_base = base + i*n*sizeof(int)
  这个 row_base 相对内层循环是不变量
  LICM 需要把它提到内层循环的 preheader
```

```
验收标准：
  - 在 --dump-ir 中确认行基址计算出现在内层循环 preheader 而非 body
  - 不引入新的正确性问题
```

### C.4 分步实现计划

```
Step 1: SCEV-lite 框架 + 单测
  → verify: 简单 AddRec 检测正确
  
Step 2: AddressRecurrencePass 处理模式 2（一维顺序）
  → verify: 一维数组遍历 asm 中无 GEP mul
  → verify: functional 全过

Step 3: AddressRecurrencePass 处理模式 1（a[i*n+j]）
  → verify: 内层循环 asm 中无 mul 地址计算
  → verify: functional + h_functional 全过

Step 4: 性能基准测试
  → verify: sl/transpose/matmul 有显著改善
  → verify: fft/conv2d/huffman 不退化

Step 5: 处理模式 3（固定步长）
  → verify: 覆盖更多 benchmark 模式
```

### C.5 检查点

```
□ SCEV-lite 可正确分析线性归纳变量
□ 一维顺序访问 a[i] → 递推重写
□ 二维访问 a[i*n+j] → 行基址外提 + 内层递推
□ sl1 < 15s（当前 ~40s）
□ transpose0 < 6s（当前 ~19s）
□ matmul 可在 60s 内完成（当前超时）
□ functional 100/100, h_functional 40/40
□ fft/conv2d/huffman 不退化
```

---

## 第五章：阶段 D — RMW 累加器提升

### D.1 问题描述

```c
int sum = 0;
for (int i = 0; i < n; i++)
    sum += a[i];   // 每次迭代: load sum, add, store sum
```

当前编译出的 IR 中，`sum` 作为 alloca 变量每次迭代都经历 load→add→store。
GCC 会将其提升为寄存器变量，最后写回。

### D.2 目标

将 loop 内对同一内存位置的 read-modify-write 模式提升为 Phi+寄存器操作：

```
Before:
  loop:
    %tmp = Load %sum_addr
    %new = Add %tmp, %val
    Store %sum_addr, %new
    
After:
  preheader:
    %init = Load %sum_addr
  loop:
    %acc = Phi [%init, preheader], [%new, latch]
    %new = Add %acc, %val
  exit:
    Store %sum_addr, %new
```

### D.3 具体实现

#### D.3.1 RMW 模式检测

```
文件：在现有 pass 中扩展或新建 src/opt/passes/loop/rmw_promotion.cpp

算法：
  对每个 loop：
  1. 找到所有 Store 指令
  2. 对每个 Store，检查其值是否来自对同一地址的 Load + 运算
  3. 确认 loop 内没有其他路径对该地址有别名写入（SysY 简化：局部标量一定无别名）
  4. 如果满足，执行提升
```

#### D.3.2 安全性检查

```
SysY 特化简化：
  - 局部 int/float 标量：一定可以提升（无指针别名风险）
  - 数组元素 a[i]：只有当 loop 内仅一处写入且 index 与循环变量一致时可提升
  - 全局变量：只有不被 Call 指令可能修改时可提升
```

```
验收标准：

  IR 级验证：
  - --dump-ir 确认 loop body 中 RMW 模式被替换为 Phi
  - Store 被移到 loop exit

  正确性验证：
  - functional 100/100 (O0 + O1)
  - h_functional 40/40 (O1)

  性能验证：
  - matmul 家族进一步改善（地址递推 + RMW 叠加效果）
  - h-5 家族有改善
  - 已领先家族不退化
```

### D.4 检查点

```
□ 局部标量 RMW → 寄存器 Phi 提升完成
□ 数组累加 sum += a[i] 模式提升完成
□ matmul 家族在阶段 C 基础上进一步改善
□ functional 100/100, h_functional 40/40
□ fft/conv2d/huffman 不退化
```

---

## 第六章：阶段 E — 循环变换

### E.1 循环展开（LoopUnrollPass）

当前 `LoopUnrollPass` 是骨架，需要实际实现。

#### E.1.1 实现范围

```
只做固定因子展开，不做运行时展开：

条件：
  - counted loop，trip_count 已知或可用 SCEV-lite 表达
  - loop body 指令数 < 64
  - 展开因子：
    · trip_count 已知且 ≤ 16: 完全展开
    · trip_count 已知且 ≤ 64: 展开 4 倍 + 余数循环
    · trip_count 未知: 展开 4 倍 + 余数循环

实现：
  - 复制 loop body N-1 次
  - 更新 phi 引用
  - 添加余数循环处理（如果 trip_count 不被展开因子整除）
```

```
验收标准：
  - 简单 for(i=0;i<4;i++) a[i]=0 → 完全展开为 4 条 store
  - for(i=0;i<n;i++) sum+=a[i] 展开 4 倍 → body 中有 4 组 load+add
  - functional 100/100
  - crypto 家族有改善（密集循环受益于展开）
```

### E.2 循环融合（LoopFusionPass）

#### E.2.1 实现范围（严格同边界融合）

```
只处理最简单的情况：
  for(i=0;i<n;i++) a[i] = 0;
  for(i=0;i<n;i++) b[i] = 0;
  → 合并为：
  for(i=0;i<n;i++) { a[i] = 0; b[i] = 0; }

条件：
  - 两个循环紧邻（中间无其他有副作用指令）
  - 同一个归纳变量范围 [0, n)
  - 无跨循环数据依赖
```

```
验收标准：
  - 初始化模式被融合（减少循环开销）
  - functional 全过
  - 相关 benchmark 无退化
```

### E.3 循环 Idiom 识别（LoopIdiomPass）

#### E.3.1 零填充 → MemZero/MemSet

```
模式：
  for(i=0;i<n;i++) a[i] = 0;
  → 替换为 MemZero(a, n*4)

  for(i=0;i<n;i++) a[i] = C;  (C 是常量)
  → 替换为 MemSet(a, C, n*4)

ISel 配合：
  MemZero → stp xzr, xzr, [addr], #16 循环
  或对 small n → 直接展开 stp
```

#### E.3.2 内存拷贝

```
模式：
  for(i=0;i<n;i++) a[i] = b[i];
  → 替换为 MemCopy(a, b, n*4)

ISel 配合：
  MemCopy → ldp/stp 循环
```

```
验收标准：
  - test_phase4_fill_idiom.py PASS
  - test_phase4_zero_fill_memzero.py PASS
  - 大数组初始化用例有显著改善
  - functional 全过
```

### E.4 检查点

```
□ LoopUnrollPass 可展开固定小 trip-count 循环
□ LoopUnrollPass 可 4 倍展开 + 余数处理
□ LoopFusionPass 可融合紧邻同边界循环
□ LoopIdiomPass 可识别零填充 → MemZero
□ functional 100/100, h_functional 40/40
□ 性能测试确认改善
□ fft/conv2d/huffman 不退化
```

---

## 第七章：阶段 F — 后端强化

### F.1 寄存器分配完善

当前 `RegAllocPass`（147 行）是框架，缺少 spill 逻辑。

#### F.1.1 实现目标

```
线性扫描寄存器分配：
  - 17 个可用寄存器：x9-x15 (caller-saved), x19-x28 (callee-saved)
  - 活跃区间计算（基于 block 顺序的线性扫描）
  - Spill 策略：当寄存器不够时，spill 到栈
  - Spill slot 分配：在 prologue 中预留栈空间
  - Reload：在需要时从栈重新加载

验收标准：
  - 大函数（>20 个活跃变量）编译不崩溃
  - spill 代码正确（store/load 对称）
  - functional 100/100
  - 无因 spill 引入的性能退化超过 5%
```

### F.2 Post-RA 指令调度（A53 感知）

```
A53 关键延迟：
  - ALU → ALU: 1 cycle
  - MUL → use: 3 cycles
  - LDR → use: 3-4 cycles（L1 hit）
  - Branch mispredict: ~8 cycles

调度策略：
  1. 在 MUL 之后插入 2 条无关 ALU 指令（填充延迟槽）
  2. 在 LDR 之后尽量安排 2-3 条无关指令
  3. 不跨基本块调度（简单实现）

验收标准：
  - crypto 家族有改善（MUL 密集）
  - h-1 家族有改善（混合密集）
  - 不引入正确性问题
```

### F.3 寻址模式优化

#### F.3.1 Post-index Addressing

```
配合阶段 C 的地址递推：
  ldr w0, [x1]
  add x1, x1, #4
  → ldr w0, [x1], #4

检测条件：
  - ldr/str 后紧跟 add，且 add 的 base 与 ldr/str 相同
  - add 的增量是 ±1..255 范围内

验收标准：
  - 地址递推循环中的 ldr+add 合并为 post-index
  - sl/transpose 家族进一步改善
```

#### F.3.2 MADD/MSUB 生成增强

```
当前 isel.cpp 已有 madd/msub 支持，需确认覆盖率：
  a + b*c → madd
  a - b*c → msub

检查并补全：
  - 确认所有 Add(x, Mul(y,z)) 模式被 ISel 匹配
  - 确认交换律（Add(Mul(y,z), x)）也被匹配
```

### F.4 LDP/STP 合并增强

```
当前 peephole.cpp 已有 ldp/stp 合并，需增强：

  1. 跨越中间无关指令的合并（当前只看相邻）
  2. 支持不同 offset 但连续的 load/store
  3. 支持 stp xzr, xzr 用于 zero-fill

验收标准：
  - asm 快照中 ldp/stp 出现频率提升
  - 不引入正确性问题
```

### F.5 Block Layout（热路径排列）

```
策略：
  - loop header 紧跟 preheader（减少 taken branch）
  - loop body 线性排列
  - exit block 排在 loop 之后
  - cold path（error handling）排在函数末尾

实现：
  在 AsmEmitter 中根据 loop 结构重排 block 输出顺序

验收标准：
  - 循环体内的 branch 方向与 A53 静态预测一致
    （backward branch = taken → loop back-edge 向后跳）
  - 不引入正确性问题
```

### F.6 检查点

```
□ RegAlloc 支持 spill/reload
□ Post-RA 调度（至少 MUL/LDR 延迟感知）
□ Post-index addressing 合并
□ MADD/MSUB 覆盖率提升
□ LDP/STP 合并增强
□ Block layout 热路径优化
□ functional 100/100, h_functional 40/40
□ crypto 有改善
□ fft/conv2d/huffman 不退化
```

---

## 第八章：阶段 G — 高级能力（受控引入）

### G.1 引入前提

- 阶段 A-F 全部完成
- functional + h_functional 全过
- 热点家族已经显著改善
- 领先家族无退化

### G.2 可选能力列表

#### G.2.1 NEON 向量化（窄范围）

```
只处理最简单的模式：
  for(i=0;i<n;i++) a[i] = b[i] + c[i];  // int32 or float32
  → 4-wide NEON: ld1 + ld1 + add + st1

条件：
  - 顺序访问（stride=1）
  - int32 或 float32
  - 无跨迭代依赖
  - alignment 已知或可插入对齐处理

不做：
  - reduction 向量化
  - 条件向量化
  - 非连续访问
```

#### G.2.2 完善 Strength Reduction (LSR)

```
将循环内的乘法替换为加法：
  a[i*4] → base; base += 16  (已由阶段 C 部分覆盖)
  i*k → acc; acc += k         (更通用的强度削减)
```

#### G.2.3 软件预取 (prfm)

```
A53 无硬件预取，需要软件插入：
  在 loop body 中，对即将访问的 cacheline 提前 prfm
  
策略：
  - 预取距离: 4-8 次迭代（A53 L1D 命中 3-4 cycle）
  - 只对顺序/stride-1 访问模式插入
  - prfm pldl1keep, [addr + offset]

验收标准：
  - transpose/matmul 进一步改善（cache miss 减少）
```

#### G.2.4 SCCP（稀疏条件常量传播）

```
更强的常量传播：
  - 跨块传播常量
  - 消除死分支
  - 简化条件表达式

效果：
  - 减少代码体积
  - 为后续 pass 创造机会
```

### G.3 检查点

```
□ 每项能力引入前确认 benchmark 有收益
□ 每项能力引入后确认无退化
□ functional 100/100, h_functional 40/40
```

---

## 第九章：验证制度与执行纪律

### 9.1 每次提交前必做

```bash
# 1. 编译
cmake --build build --target compiler

# 2. 功能测试
python3 tests/run_cases.py ../测试样例/functional/functional/*.sy --compiler-arg -O0
python3 tests/run_cases.py ../测试样例/functional/functional/*.sy --compiler-arg -O1
python3 tests/run_cases.py ../测试样例/functional/h_functional/*.sy --compiler-arg -O1

# 3. 性能用例正确性
python3 tests/run_cases.py ../测试样例/performance/*.sy --compiler-arg -O1
```

### 9.2 每个阶段完成后必做

```bash
# 4. 锚点 benchmark（保护领先家族）
python3 tests/bench_cases.py ../测试样例/performance/fft*.sy \
  ../测试样例/performance/conv2d*.sy ../测试样例/performance/huffman*.sy \
  --compiler-arg -O1 --repeat 3 --modes ours o2

# 5. 热点 benchmark（验证改善）
python3 tests/bench_cases.py ../测试样例/performance/sl*.sy \
  ../测试样例/performance/transpose*.sy ../测试样例/performance/matmul*.sy \
  --compiler-arg -O1 --repeat 3 --modes ours o2 o3

# 6. 全量 benchmark（阶段性检查）
python3 tests/bench_cases.py ../测试样例/performance/*.sy \
  --compiler-arg -O1 --repeat 3 --modes ours o2 o3 \
  --output-dir benchmarks/stage_X_result
```

### 9.3 性能记录格式

每个阶段完成后，在 `benchmarks/` 下创建结果目录，保留：
- `scoreboard.md` — 人可读成绩单
- `summary.json` — 机器可读详细数据
- `asm/ours/` — 我方汇编快照
- `asm/o2/` — GCC -O2 汇编快照

### 9.4 决策日志

每个阶段的关键决策记录到 `workspace_atlas/30_execution_log/` 目录：

```
格式：YYYY-MM-DD-stage-X-decision.md

内容：
  - 做了什么
  - 为什么这么做
  - 效果（附 benchmark 数据）
  - 遇到的问题和解决方式
  - 下一步计划调整（如果有）
```

---

## 第十章：最终目标分数估算

### 10.1 保守估算（只完成阶段 A-D）

| 家族 | 当前 Score vs O2 | 预期 Score |
|------|------------------:|----------:|
| sl | 7.5% | **40-60%** |
| transpose | 10.2% | **35-50%** |
| matmul | timeout | **30-50%** |
| 01_mm | timeout | **25-40%** |
| h-5 | 20.1% | **40-60%** |
| h-8 | 27.3% | **45-65%** |
| fft | 344.8% | **≥300%**（保持） |
| conv2d | 231.6% | **≥200%**（保持） |
| huffman | 146.4% | **≥140%**（保持） |

### 10.2 乐观估算（完成阶段 A-F）

| 家族 | 预期 Score vs O2 |
|------|------------------:|
| sl | **60-80%** |
| transpose | **50-70%** |
| matmul | **50-70%** |
| h-5 | **60-80%** |
| crypto | **40-60%** |
| 整体平均 | **60-80%** |

### 10.3 关键里程碑

```
里程碑 1（阶段 C 完成）: 没有 benchmark 超时
里程碑 2（阶段 D 完成）: 平均 score vs O2 ≥ 40%
里程碑 3（阶段 F 完成）: 平均 score vs O2 ≥ 60%
里程碑 4（阶段 G 选择性完成）: 平均 score vs O2 ≥ 70%
```

---

## 附录 A：文件修改索引

| 阶段 | 新建/修改文件 | 大致行数 |
|------|-------------|---------|
| A | `scripts/regression_check.sh` | ~30 |
| A | 修复相关 pass bug | ~20-50 |
| B | `src/opt/passes/loop/loop_simplify.cpp` 重写 | ~200 |
| B | `src/ir/loop_ir.h` 扩充 | ~50 |
| B | `src/opt/passes/loop/loop_rotate.cpp` 新建 | ~150 |
| C | `src/analysis/scev_lite.h/cpp` 新建 | ~250 |
| C | `src/opt/passes/loop/address_recurrence.cpp` 重写 | ~400 |
| C | `src/opt/passes/loop/loop_opt.cpp` LICM 增强 | ~100 |
| D | `src/opt/passes/loop/rmw_promotion.cpp` 新建 | ~200 |
| E | `src/opt/passes/loop/loop_opt.cpp` 展开实现 | ~300 |
| E | `src/opt/passes/loop/loop_fusion.cpp` 新建 | ~150 |
| E | `src/opt/passes/loop/loop_opt.cpp` idiom 实现 | ~200 |
| F | `src/opt/passes/loop/reg_alloc.cpp` spill 实现 | ~200 |
| F | `src/backend/hardware/scheduler.cpp` 新建 | ~200 |
| F | `src/backend/peephole.cpp` 增强 | ~100 |
| F | `src/backend/hardware/block_place.cpp` 新建 | ~100 |

## 附录 B：禁止事项清单

1. **禁止**根据函数名/变量名/文件名/benchmark 名做优化
2. **禁止**在没跑完功能测试的情况下做性能优化
3. **禁止**跳过阶段（特别是不能跳过阶段 B 直接做阶段 C）
4. **禁止**一次性修改多个 pass 而不做中间验证
5. **禁止**为了"看起来更好"而重构不相关代码
6. **禁止**引入编译器自身对外部配置文件/额外参数的依赖
7. **禁止**让 `-O1` 默认路径依赖实验性 flag

## 附录 C：常用命令速查

```bash
# 编译
cmake -B build -DCMAKE_BUILD_TYPE=Release && cmake --build build

# 功能测试
python3 tests/run_cases.py ../测试样例/functional/functional/*.sy --compiler-arg -O1

# 单个用例调试
./build/compiler -S -o /tmp/test.s path/to/test.sy -O1 --dump-ir

# 热点 benchmark
python3 tests/bench_cases.py ../测试样例/performance/sl*.sy --compiler-arg -O1 --repeat 3 --modes ours o2

# 全量 benchmark
python3 tests/bench_cases.py ../测试样例/performance/*.sy --compiler-arg -O1 --repeat 3 --modes ours o2 o3 --output-dir benchmarks/latest

# 六层 demo
./build/compiler -S -o /tmp/test.s path/to/test.sy -O1 --six-layer-demo --verbose

# 汇编对比
diff <(./build/compiler -S -o /dev/stdout test.sy -O1) <(aarch64-linux-gnu-gcc -O2 -S -o /dev/stdout test.c)
```
