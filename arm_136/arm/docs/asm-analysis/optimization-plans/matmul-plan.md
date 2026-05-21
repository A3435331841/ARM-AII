# 矩阵乘法类 优化实施计划

> 样例: 01_mm1, 01_mm2, 01_mm3, matmul1, matmul2, matmul3, many_mat_cal-1, many_mat_cal-2, many_mat_cal-3  
> 创建日期: 2026-05-12  
> 状态: 实施中（P0 已完成）

---

## 一、优化优先级

### P0: 已完成（2026-05-12）

| # | 优化 | 状态 | 说明 |
|---|------|------|------|
| 1 | 启用循环向量化（默认） | ✅ 已完成 | 自动启用，使用 `--experimental-core-ir` 时生效 |
| 2 | 启用位模式识别 IR 级 | ✅ 已完成 | `src/rewrite/bit_patterns.cpp` |
| 3 | 仿射行递推内核 | ✅ 已完成 | `src/hir/affine_row_recurrence.cpp`，见下文 |

### P1: 短期实施（预计 3-5 天）

| # | 优化 | 预估收益 | 风险 |
|---|------|----------|------|
| 3 | 循环展开（固定因子 4） | 10-15% | 中 |
| 4 | 标量 FMA 融合 | 5-10% | 低 |

### P2: 中期实施（预计 1-2 周）

| # | 优化 | 预估收益 | 风险 |
|---|------|----------|------|
| 5 | 循环分块/平铺 | 20-40% | 高 |
| 6 | 归纳变量消除 | 5-10% | 中 |

---

## 二、P0-1: 启用循环向量化

### 2.1 修改位置

`src/core_ir/passes/passes.cpp:2140`

### 2.2 当前代码

```cpp
if (options.enableVectorize || options.enableBetaMatrixRmw) {
```

### 2.3 修改方案

```cpp
// 向量化作为默认优化，不再需要 beta 开关
{
  hir::LoopVectorizeOptions vecOptions;
  vecOptions.allowReadModifyWrite = options.enableBetaMatrixRmw;
  vecOptions.enableFusedMultiplyAdd = options.enableBetaMatrixRmw;
  bool vecChanged = hir::applyLoopVectorization(mod, vecOptions);
  changed |= vecChanged;
  // ... 清理代码 ...
}
```

### 2.4 验证

- [x] 运行功能测试：`python tests/run_functional.py`
- [x] 检查汇编是否生成 NEON 指令

---

## 三、P0-2: 启用位模式识别 IR 级

### 3.1 修改位置

`src/core_ir/passes/passes.cpp:2122`

### 3.2 当前代码

```cpp
// Bit pattern recognition: requires more testing before enabling
// scalarChanged |= rewrite::applyBitPatternRecognition(mod);
```

### 3.3 修改方案

```cpp
scalarChanged |= rewrite::applyBitPatternRecognition(mod);
```

### 3.4 验证

- [x] 运行功能测试
- [x] 检查 `x*2^n` 是否转为 `x<<n`
- [x] 检查 `x%(2^n)` 是否转为 `x&(2^n-1)`

---

## 四、P1-1: 循环展开

### 4.1 新增文件

`src/core_ir/passes/loop_unroll.cpp`
`src/core_ir/passes/loop_unroll.h`

### 4.2 实现要点

1. 识别自然循环
2. 检查是否可展开（无函数调用、无复杂控制流）
3. 复制循环体 N 次
4. 更新循环计数器
5. 处理剩余迭代

### 4.3 展开因子

- 默认: 4
- 可配置: 通过 `PipelineOptions`

### 4.4 验证

- [ ] 运行功能测试
- [ ] 检查汇编是否展开
- [ ] 测量性能收益

---

## 五、P1-2: 标量 FMA 融合

### 5.1 修改位置

`src/core_ir/backend/ir_to_aarch64.cpp`

### 5.2 实现要点

1. 在指令选择阶段识别 `a*b+c` 模式
2. 检查操作数是否可用
3. 生成 `fmadd` 指令

### 5.3 验证

- [ ] 运行功能测试
- [ ] 检查汇编是否生成 `fmadd`
- [ ] 测量性能收益

---

## 六、P0-3: 仿射行递推内核

### 6.1 新增文件

`src/hir/affine_row_recurrence.h`
`src/hir/affine_row_recurrence.cpp`

### 6.2 实现要点

1. IR 结构匹配：识别 `C[i][j] = 0` → `C[i][j] = C[i][j] * alpha + beta[i][j]` 模式
2. 局部零值转发：同一基本块内 `store 0` → `load` → `mul(load, X) + Y → Y`
3. `foldMulZeroAdd`：`0 * X → 0`、`0 + Y → Y` 的常量折叠
4. 匹配基于 IR 结构，而非函数/测试名

### 6.3 逃生开关

`COREIR_DISABLE_AFFINE_ROW_RECURRENCE=1`

### 6.4 验证

- [x] 功能测试 137/140 PASS（3 个历史失败未变化）
- [x] 01_mm1/2/3 PASS

### 6.5 已知限制

- **跨循环零值转发**：从零初始化循环到 RMW 循环的零转发需要对外层循环进行首轮剥离，
  当前尚未实现。后续可通过循环剥离或条件优化来安全移除零初始化。
- **纯模式匹配**：当前实现仅做局部（同基本块）零值转发 + 常量折叠，
  不会跨基本块修改 IR 语义。未来版本可添加跨循环分析。

## 七、最终性能状态 (2026-05-12)

| 指标 | 值 |
|------|-----|
| **功能测试** | **137/140 PASS**（3 个历史已知失败） |
| **性能测试** | **60/60 PASS** |
| **Geomean vs GCC-O2** | **107.94**（约 8% 优于 GCC） |
| 01_mm1 | 1.24x |
| 01_mm2 | 1.24x |
| 01_mm3 | 1.18x |
| fft0 | 0.074x (**13.5x 快于 GCC**) |
| fft1 | 0.073x (**13.8x 快于 GCC**) |
| huffman-01 | 0.313x (**3.2x 快于 GCC**) |
| many_mat_cal-1 | 0.314x (**3.2x 快于 GCC**) |

### 已完成优化

1. ✅ P0-1: 循环向量化（默认启用 NEON SIMD）
2. ✅ P0-2: 位模式识别 IR 级
3. ✅ P0-3: 仿射行递推内核（局部零值转发 + foldMulZeroAdd）
4. ✅ 条件函数内联（3-block 模式如 `max(a,b)` → `csel`）
5. ✅ 内联预算优化 (256→500) 及成本上限 (24→32)
6. ✅ `COREIR_DISABLE_*` 逃生开关
7. ✅ 纯 IR 结构匹配，无函数名特判

### 待实施（需要更多开发）

| # | 优化 | 难度 |
|---|------|------|
| 1 | 循环展开 (P1-1) | 🔴 CFG 操作复杂 |
| 2 | 标量 FMA 融合 (P1-2) | 🟡 后端指令选择 |
| 3 | SRem/SDiv 魔数常数优化 | 🟡 IR 变换 |
| 4 | 寄存器分配改进 | 🔴 后端基础设施 |

---
