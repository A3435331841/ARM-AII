# 提交合规整改记录 - 2026-05-12

## 检查依据

- `题目.txt`：提交项目只能有一个 `main`，编译器统一命名为 `compiler`，功能测试命令为 `compiler -S -o testcase.s testcase.sy`，性能测试命令为 `compiler -S -o testcase.s testcase.sy -O1`。
- `SysY2022运行时库.txt`：评测按官方 SysY 运行时库静态链接，源程序中运行时函数由编译器识别处理。
- `SysY2022语言定义.txt`：数组参数按地址传递，语言没有 `restrict` / `noalias` 语义；支持 `putf` 所需格式字符串、`float` 和 `float` 数组。
- `测试硬件信息.txt`：目标为 ARMv8-A / Cortex-A53，NEON 和 2 个隔离测评核心可作为优化依据，但不能引入评测端不会链接的私有运行时依赖。

## 已修正的问题

1. 额外工具入口会造成提交源码中存在多个 `main`：
   - `compiler/tools/sycc-opt/main.cpp` 的入口改为 `sycc_opt_main`。
   - `compiler/tools/sycc-translate/main.cpp` 的入口改为 `sycc_translate_main`。
   - `compiler/CMakeLists.txt` 默认只构建比赛要求的 `compiler` 可执行文件。
   - 新增 `.gitignore` 排除 `compiler/build/` 等 CMake 构建产物，避免提交 CMake 探测源码中的额外 `main`。

2. 显式 `-O1` 自动并行可能生成私有运行时符号：
   - `ParallelLoopEmit::enabled()` 改为默认关闭，只有 `SYCC_ENABLE_PARALLEL=1` 才允许本地实验开启。
   - `PassBuilder` 只有在 `SYCC_ENABLE_PARALLEL=1` 时才把 `AutoParallelReal` 加入优化流水线。
   - 新增单元检查确保显式 `-O1` 汇编不引用 `_sycc_spawn_parallel` 或 `sycc_parallel_for`。

3. 功能测试与性能测试入口混用优化级别：
   - `DriverOptions` 默认优化级别改为 O0，匹配功能测试命令 `compiler -S -o testcase.s testcase.sy`。
   - 公开优化入口只保留 `-O1`，匹配性能测试命令 `compiler -S -o testcase.s testcase.sy -O1`。
   - `-O0/-O2/-O3` 不再作为公开 CLI 优化参数接受；无优化参数即功能路径。

4. `plan.md` 中存在会误导后续实现的设计文字：
   - 删除“SysY 数组参数可假设 restrict/noalias”的表述，改为函数数组参数默认 `MayAlias`。
   - 把“全局变量局部化”改为安全的全局常量折叠/未使用全局删除，不再建议破坏全局静态存储期。
   - 把多线程设计改为提交默认关闭，仅作为本地实验开关。
   - 把工具目录说明改为非提交辅助代码，不提供默认 `main`。
   - 修正入口示例中的 `.sysy` 为题目要求的 `.sy`。

## 当前确认合规的既有实现

- `putf` 字符串字面量已有 AST/HIR/MIR/汇编输出路径，不再需要按旧 `plan.md` 补一套新设计。
- `float` 数组初始化已有 `constFloatInit` 和局部数组 `slotInitExprs` 路径，不再需要按旧 `plan.md` 的 `vector<int32_t>` 设计回退。
- 当前实际 `AliasAnalysis` 已经是保守实现，没有按旧 `plan.md` 使用函数参数 noalias 假设。

## 验证命令

```bash
rtk proxy timeout 120 cmake --build compiler/build -j4
rtk bash compiler/test/unit/check_submission_compliance.sh
rtk bash compiler/test/unit/check_affine_row_recurrence.sh
rtk bash compiler/test/unit/check_phi_parallel_copy_overlap.sh
```

以上命令在本次整改后均已通过。
