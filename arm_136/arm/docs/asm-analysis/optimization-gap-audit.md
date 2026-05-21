# 优化差距详细审计报告

> 版本: v1.0  
> 日期: 2026-05-12  
> 目标: 逐行审计当前优化代码，对比 GCC O2/O3，找出具体差距

---

## 一、审计方法

对每个优化 Pass，按以下维度审计：
1. **实现完整性**：是否完整实现了该优化的标准算法
2. **触发条件**：触发条件是否过于保守或过于激进
3. **执行顺序**：在优化管线中的位置是否合理
4. **迭代次数**：迭代次数是否足够收敛
5. **边界情况**：是否处理了关键边界情况
6. **性能影响**：是否有已知的性能回归

---

## 二、AST 级优化审计

### 2.1 重复计算归约提升 (`rewrite/repeated_reduction.cpp`)

**当前实现：**
- 在 `main.cpp:107` 调用 `rewrite::applyRepeatedReductionHoisting(*cu)`
- 在 AST 层面识别重复计算并外提

**审计发现：**
| 项目 | 状态 | 说明 |
|------|------|------|
| 循环不变量识别 | ⚠️ 待检查 | 是否识别所有循环不变量模式 |
| 外提位置 | ⚠️ 待检查 | 是否外提到正确的作用域 |
| 副作用处理 | ⚠️ 待检查 | 是否正确处理有副作用的表达式 |
| 与 LICM 的关系 | ⚠️ 待检查 | AST 级与 IR 级 LICM 是否有重叠或冲突 |

**建议：**
- 检查实现代码，确认是否正确处理嵌套循环
- 确认与 IR 级 LICM 的分工（AST 级处理简单模式，IR 级处理复杂模式）

### 2.2 位模式识别 (`rewrite/bit_patterns.cpp`)

**当前实现：**
- 在 `main.cpp:108` 调用 `rewrite::applyBitPatternRecognition(*cu)`
- 在 `passes.cpp:2122` 有注释掉的 IR 级版本

**审计发现：**
| 项目 | 状态 | 说明 |
|------|------|------|
| 乘法转移位 | ⚠️ 待检查 | `x*2^n → x<<n` |
| 除法转移位 | ⚠️ 待检查 | `x/2^n → x>>n`（有符号需注意） |
| 模转位与 | ⚠️ 待检查 | `x%(2^n) → x&(2^n-1)`（仅无符号） |
| 有符号除法 | ❓ 需确认 | 有符号除法转乘法+移位是否实现 |

**建议：**
- 检查 AST 级实现是否覆盖常见位模式
- 考虑启用 IR 级版本（需测试验证）
- 注意有符号除法的正确性（GCC 使用魔数乘法）

### 2.3 尾递归消除 (`hir/tail_recursion.cpp`)

**当前实现：**
- 在 `main.cpp:109` 调用 `hir::eliminateTailRecursion(*cu)`
- 在 `passes.cpp:2170` 有注释掉的 IR 级版本

**审计发现：**
| 项目 | 状态 | 说明 |
|------|------|------|
| 尾递归识别 | ⚠️ 待检查 | 是否识别所有尾递归模式 |
| 转换为循环 | ⚠️ 待检查 | 转换后的循环是否正确 |
| 寄存器压力 | ⚠️ 需关注 | 注释提到 "register pressure modeling" 问题 |
| 间接尾递归 | ❓ 需确认 | 是否处理间接尾递归 |

**建议：**
- 检查 AST 级实现是否正确
- 分析 IR 级版本禁用的具体原因
- 评估寄存器压力问题的影响范围

---

## 三、CoreIR 优化管线审计

### 3.1 优化管线结构分析

```
runCoreIROptimizations() 执行流程:

Phase 1: 基础清理 (4 轮迭代)
  localLoadForwarding → singleBlockScalarMem2Reg → constFold → 
  applyIRAlgebraicRewrite → basicBlockCSE → mergeLinearBlocks → 
  simplifyCFG → dce

Phase 2: Mem2Reg 后清理 (2 轮迭代，仅当 mem2reg 有变化时)
  localLoadForwarding → constFold → applyIRAlgebraicRewrite → 
  basicBlockCSE → dominatorTreeCSE → mergeLinearBlocks → 
  simplifyCFG → dce

Phase 3: 高级优化 (1 轮)
  inlineSmallFunctions → dominatorTreeCSE → loopInvariantCodeMotion
  // bitPatternRecognition (已禁用)

Phase 3.5: 高级优化后清理 (2 轮迭代，仅当有变化时)
  constFold → applyIRAlgebraicRewrite → basicBlockCSE → 
  dominatorTreeCSE → mergeLinearBlocks → simplifyCFG → dce

Phase 4: 向量化 (条件启用)
  applyLoopVectorization
  → 清理 (1 轮)

Phase 5: HIR 优化 (已禁用)
  // applyArrayAddressRecurrence
  // eliminateTailRecursion

最终: verifyModule()
```

**审计发现：**

| 问题 | 严重性 | 说明 |
|------|--------|------|
| 缺少 GVN | 中 | GCC 使用 GVN 而非简单 CSE，能发现更多等价表达式 |
| 缺少 SCCP | 中 | 稀疏条件常量传播比简单常量折叠更强 |
| 缺少循环展开 | 高 | GCC O2/O3 都会做循环展开 |
| 缺少循环分块 | 高 | 矩阵乘法等关键用例需要 |
| 缺少归纳变量消除 | 中 | 影响循环地址计算效率 |
| 缺少分支简化 | 中 | 未使用 csel 等条件选择指令 |
| 迭代次数可能不足 | 低 | 基础清理 4 轮，可能不够 |
| 向量化条件过于严格 | 中 | 仅在 beta 模式下启用 |

### 3.2 常量折叠 (`constFold`)

**代码位置：** `passes.cpp:227-242`

**审计：**
```cpp
// 当前实现：遍历所有指令，调用 foldInstruction
bool constFold(Module& mod) {
  bool changed = false;
  for (auto& func : mod.functions()) {
    for (auto& bb : func->blocks()) {
      for (auto& instPtr : bb->instructions()) {
        auto* inst = instPtr.get();
        if (inst->type().isVoid()) continue;
        if (auto* repl = foldInstruction(mod, inst)) {
          inst->replaceAllUsesWith(repl);
          changed = true;
        }
      }
    }
  }
  return changed;
}
```

**问题：**
1. ✅ 正确实现了遍历和替换
2. ⚠️ 缺少常量传播：只折叠常量运算，不传播常量到使用处
3. ⚠️ 缺少跨基本块常量传播

**建议：**
- 考虑实现 SCCP（稀疏条件常量传播）
- 或在 constFold 后增加常量传播 pass

### 3.3 Load Forwarding (`localLoadForwarding`)

**代码位置：** `passes.cpp:244-287`

**审计：**
```cpp
// 当前实现：基本块内的 load/store 转发
// 仅处理标量 alloca（<= 8 字节）
```

**问题：**
1. ✅ 正确处理基本块内 load/store
2. ✅ 正确处理调用导致的失效
3. ⚠️ 仅限基本块内，缺少跨基本块转发
4. ⚠️ 仅限标量，缺少数组元素转发

**建议：**
- 跨基本块转发由 Mem2Reg 处理，当前设计合理
- 数组元素转发较复杂，可后续考虑

### 3.4 Mem2Reg (`globalScalarMem2Reg`)

**代码位置：** `passes.cpp:1014-1095`

**审计：**
```cpp
// 当前实现：
// 1. 收集可提升的标量 alloca
// 2. 批量检查安全性（无未初始化读取）
// 3. 使用支配树+支配边界插入 Phi
// 4. 重命名阶段消除 alloca
```

**问题：**
1. ✅ 实现了标准的 SSA 构建算法
2. ✅ 使用批量位掩码优化安全性检查
3. ✅ 限制最多 64 个 alloca 每函数（性能优化）
4. ⚠️ 仅限标量，不处理数组
5. ⚠️ 未处理 Phi 节点合并（相同值的 Phi 可简化）

**建议：**
- 当前实现已较完善
- 可增加 Phi 简化 pass（合并相同 incoming 的 Phi）

### 3.5 CSE (`basicBlockCSE` + `dominatorTreeCSE`)

**代码位置：** `passes.cpp:360-381`, `passes.cpp:1110-1162`

**审计：**

**basicBlockCSE：**
1. ✅ 正确处理交换律（Add, Mul, ICmp eq/ne）
2. ✅ 使用字符串 key 匹配表达式
3. ⚠️ 字符串 key 构建可能有性能开销
4. ⚠️ 不处理跨基本块

**dominatorTreeCSE：**
1. ✅ 沿支配树传播表达式信息
2. ✅ 限制函数大小（≤3000 指令）
3. ⚠️ 不是真正的 GVN，不能发现值等价

**建议：**
- 考虑实现 GVN（全局值编号）替代 CSE
- GVN 能发现更多等价表达式（如 `a+b` 和 `b+a`）

### 3.6 循环不变量外提 (`loopInvariantCodeMotion`)

**代码位置：** `passes.cpp:1359-1395`

**审计：**
```cpp
// 当前实现：
// 1. 收集自然循环
// 2. 按大小排序（小循环先处理）
// 3. 对每个循环，迭代识别不变量并外提
// 4. 需要专用 preheader
```

**问题：**
1. ✅ 正确实现了 LICM 基本算法
2. ✅ 迭代识别（新外提的不变量可能使其他指令成为不变量）
3. ⚠️ 仅限有专用 preheader 的循环
4. ⚠️ 未处理循环不变条件（可将条件判断外提）
5. ⚠️ 未处理内存别名问题（保守假设所有内存访问可能别名）

**建议：**
- 增加循环不变条件外提
- 考虑实现简单的别名分析
- 对没有 preheader 的循环，尝试创建 preheader

### 3.7 小函数内联 (`inlineSmallFunctions`)

**代码位置：** `passes.cpp:1563-1626`

**审计：**
```cpp
// 当前实现：
// 1. 计算内联成本（指令数）
// 2. 成本阈值 256
// 3. 单基本块函数才内联
// 4. 处理 trivial select helper 函数
```

**问题：**
1. ✅ 有成本模型
2. ✅ 处理 select 函数模式
3. ⚠️ 仅限单基本块函数（过于保守）
4. ⚠️ 不处理递归函数
5. ⚠️ 成本模型简单（仅指令计数）

**建议：**
- 放宽单基本块限制，允许多基本块小函数内联
- 改进成本模型（考虑调用频率、代码膨胀等）
- 考虑 always_inline 属性

### 3.8 循环向量化 (`applyLoopVectorization`)

**代码位置：** `src/hir/vectorize.cpp`

**审计：**
```cpp
// 当前实现：
// 1. 寻找归纳变量 Phi
// 2. 要求 step=1
// 3. 寻找退出条件（i < bound）
// 4. 收集可向量化的 load/store
// 5. 创建向量循环+剩余循环
// 6. 支持 FMA 融合
```

**问题：**
1. ✅ 实现了基本的循环向量化框架
2. ✅ 处理剩余循环（remainder loop）
3. ✅ 支持 FMA 融合
4. ⚠️ 仅支持 step=1 的归纳变量
5. ⚠️ 仅支持 `i < bound` 退出条件
6. ⚠️ 仅 4 宽向量（NEON v4i32/v4f32）
7. ⚠️ 保守的别名检查（read-modify-write 需 beta 模式）
8. ⚠️ 条件启用（需 `enableVectorize` 或 `enableBetaMatrixRmw`）

**建议：**
- 启用向量化作为默认优化（而非 beta）
- 支持更多归纳变量模式（step≠1）
- 支持更多退出条件
- 改进别名分析

---

## 四、后端代码生成审计

### 4.1 IR→AArch64 (`ir_to_aarch64.cpp`)

**代码位置：** `src/core_ir/backend/ir_to_aarch64.cpp`

**审计发现：**

| 功能 | 状态 | 说明 |
|------|------|------|
| 立即数加载 | ✅ | `loadImm()` 使用 movz/movk |
| 加法常量 | ✅ | `emitAddConst()` 处理小常量 |
| 乘法常量 | ✅ | `emitMulByConst()` 处理 2 的幂等 |
| 除法常量 | ✅ | `emitSignedDivByPositiveConst()` |
| GEP 优化 | ✅ | 合并地址计算 |
| 寄存器分配 | ✅ | 基于活跃性分析 |
| 浮点融合 | ✅ | 条件启用 |
| FFT 优化 | ✅ | 条件启用 |
| 转置优化 | ✅ | 条件启用 |
| 模式识别 | ✅ | 矩阵乘法、幂运算等 |

**潜在问题：**
1. ⚠️ 未使用 `ldp/stp` 成对加载/存储
2. ⚠️ 未使用 `csel` 条件选择指令
3. ⚠️ 未使用 `fmadd/fmsub` FMA 指令（非向量化场景）
4. ⚠️ 未插入预取指令
5. ⚠️ 寄存器溢出策略可能不够优

### 4.2 窥孔优化 (`a64_peephole.cpp`)

**代码位置：** `src/rewrite/a64_peephole.cpp`

**审计发现：**
- 在 O1 时应用于最终汇编
- 处理冗余指令消除、指令合并等

**建议：**
- 检查是否覆盖常见窥孔优化模式
- 考虑在 IR 级做更多优化（汇编级优化空间有限）

---

## 五、与 GCC O2/O3 的差距总结

### 5.1 高优先级差距（预计收益 >10%）

| # | 差距 | 影响范围 | 实施难度 | 预估收益 |
|---|------|----------|----------|----------|
| 1 | 循环展开 | 所有循环密集型用例 | 中 | 10-20% |
| 2 | 循环分块/平铺 | 矩阵乘法、卷积 | 高 | 20-40% |
| 3 | 标量 FMA 融合 | 浮点密集型用例 | 中 | 10-15% |
| 4 | 条件选择指令 | 分支密集型用例 | 中 | 5-15% |
| 5 | 归纳变量消除 | 所有数组访问循环 | 中 | 5-10% |

### 5.2 中优先级差距（预计收益 5-10%）

| # | 差距 | 影响范围 | 实施难度 | 预估收益 |
|---|------|----------|----------|----------|
| 6 | GVN 替代 CSE | 所有用例 | 高 | 5-10% |
| 7 | SCCP | 常量传播相关用例 | 中 | 3-8% |
| 8 | 更好的内联启发式 | 函数调用密集用例 | 中 | 3-8% |
| 9 | 循环不变条件外提 | 条件判断多的循环 | 低 | 3-5% |
| 10 | 更好的寄存器分配 | 所有用例 | 高 | 3-8% |

### 5.3 低优先级差距（预计收益 <5%）

| # | 差距 | 影响范围 | 实施难度 | 预估收益 |
|---|------|----------|----------|----------|
| 11 | 成对加载/存储 | 内存密集型用例 | 中 | 2-5% |
| 12 | 预取指令 | 大数组访问用例 | 低 | 1-3% |
| 13 | 跳转表优化 | switch 密集用例 | 低 | 1-3% |
| 14 | 函数克隆 | 特化场景 | 高 | 1-3% |

---

## 六、代码问题清单

### 6.1 需要修复的问题

| # | 问题 | 位置 | 严重性 |
|---|------|------|--------|
| 1 | 位模式识别 IR 级版本被禁用 | `passes.cpp:2122` | 中 |
| 2 | 数组递推优化被禁用 | `passes.cpp:2169` | 高 |
| 3 | 尾递归消除 IR 级版本被禁用 | `passes.cpp:2170` | 中 |
| 4 | 向量化仅在 beta 模式启用 | `passes.cpp:2140` | 高 |

### 6.2 需要改进的问题

| # | 问题 | 位置 | 严重性 |
|---|------|------|--------|
| 5 | 内联仅限单基本块函数 | `passes.cpp:1471` | 中 |
| 6 | CSE 不是真正的 GVN | `passes.cpp:360` | 中 |
| 7 | LICM 需要专用 preheader | `passes.cpp:1303` | 中 |
| 8 | 常量折叠缺少传播 | `passes.cpp:227` | 中 |
| 9 | 未使用 FMA 指令（非向量） | `ir_to_aarch64.cpp` | 中 |
| 10 | 未使用条件选择指令 | `ir_to_aarch64.cpp` | 中 |

### 6.3 需要新增的优化

| # | 优化 | 优先级 |
|---|------|--------|
| 11 | 循环展开 | 高 |
| 12 | 循环分块/平铺 | 高 |
| 13 | 归纳变量消除 | 中 |
| 14 | SCCP | 中 |
| 15 | GVN | 中 |
| 16 | 更好的寄存器分配 | 中 |
| 17 | 成对加载/存储 | 低 |
| 18 | 预取指令 | 低 |

---

## 七、下一步行动

1. **Phase 1**: 收集 O0/O1/O2/O3 汇编，建立基线
2. **Phase 2**: 按类别分析汇编差异，验证上述审计发现
3. **Phase 3**: 针对高优先级差距，制定详细实施计划
4. **Phase 4**: 按优先级实施优化，持续验证
