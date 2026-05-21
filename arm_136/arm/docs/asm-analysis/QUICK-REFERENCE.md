# 汇编对比分析与优化方案 - 快速参考

> 版本: v1.0  
> 日期: 2026-05-12

---

## 一、文档索引

| 文档 | 路径 | 说明 |
|------|------|------|
| 总方案 | `docs/asm-analysis/README.md` | 完整方案、目录结构、方法论 |
| 差距审计 | `docs/asm-analysis/optimization-gap-audit.md` | 逐行代码审计、差距清单 |
| 收集脚本 | `tests/collect_all_asm.sh` | 自动化收集 O0/O1/O2/O3 汇编 |
| 优化计划模板 | `docs/asm-analysis/optimization-plans/TEMPLATE.md` | 每类优化计划模板 |
| 矩阵乘法报告 | `docs/asm-analysis/diff-reports/matmul/README.md` | 示例差异报告 |
| 矩阵乘法计划 | `docs/asm-analysis/optimization-plans/matmul-plan.md` | 示例优化计划 |

---

## 二、目录结构

```
docs/asm-analysis/
├── README.md                          ← 总方案
├── optimization-gap-audit.md          ← 差距审计
├── o0-baseline/                       ← O0 汇编（待收集）
├── o1-ours/                           ← O1 汇编（待收集）
├── o2-gcc/                            ← O2 汇编（待收集）
├── o3-gcc/                            ← O3 汇编（待收集）
├── diff-reports/                      ← 差异报告（按类别）
│   ├── matmul/
│   ├── sort/
│   ├── conv2d/
│   ├── fft/
│   ├── transpose/
│   ├── crypto/
│   ├── crc/
│   ├── huffman/
│   ├── knapsack/
│   ├── shuffle/
│   ├── sl/
│   ├── h-series/
│   ├── many-mat-cal/
│   └── optimization-scheduling/
└── optimization-plans/                ← 优化计划
    ├── TEMPLATE.md
    └── matmul-plan.md
```

---

## 三、关键发现

### 3.1 已启用但需验证的优化

| 优化 | 位置 | 状态 |
|------|------|------|
| 循环向量化 | `passes.cpp:2140` | ⚠️ 条件启用 |
| 位模式识别 (IR) | `passes.cpp:2122` | ❌ 已禁用 |
| 数组递推优化 | `passes.cpp:2169` | ❌ 已禁用 |
| 尾递归消除 (IR) | `passes.cpp:2170` | ❌ 已禁用 |

### 3.2 缺失的关键优化

| 优化 | 优先级 | 预估收益 |
|------|--------|----------|
| 循环展开 | 高 | 10-20% |
| 循环分块 | 高 | 20-40% |
| 标量 FMA | 中 | 5-10% |
| 归纳变量消除 | 中 | 5-10% |

### 3.3 合规性红线

- ❌ 禁止基于文件名/函数名特判
- ❌ 禁止硬编码答案
- ❌ 禁止获取评测机信息
- ✅ 必须基于代码模式/结构

---

## 四、执行步骤

```
Phase 1: 汇编收集 (1-2 天)
  → 运行 tests/collect_all_asm.sh
  → 验证所有汇编可链接执行

Phase 2: 差异分析 (2-3 天)
  → 按类别分析 O0/O1/O2/O3 差异
  → 生成 diff-reports/ 报告

Phase 3: 代码审计 (2-3 天)
  → 对照差距清单审计代码
  → 生成 optimization-plans/ 计划

Phase 4: 优化实施 (5-7 天)
  → 按优先级实施优化
  → 持续验证功能和性能

Phase 5: 迭代调优 (持续)
  → 根据测试结果调整
  → 持续缩小与 O2/O3 差距
```

---

## 五、快速命令

```bash
# 收集所有汇编
bash tests/collect_all_asm.sh

# 查看指令统计
cat docs/asm-analysis/instruction-stats.csv

# 对比两个汇编文件
diff -u docs/asm-analysis/o1-ours/matmul1.s docs/asm-analysis/o2-gcc/matmul1.s | head -100

# 统计关键指令
grep -cE '^\s+(ldr|str)\b' docs/asm-analysis/o1-ours/matmul1.s  # 内存访问
grep -cE '^\s+(mul|madd)\b' docs/asm-analysis/o1-ours/matmul1.s  # 乘法
grep -cE '^\s+(fmadd|fmsub)\b' docs/asm-analysis/o2-gcc/matmul1.s  # FMA
```
