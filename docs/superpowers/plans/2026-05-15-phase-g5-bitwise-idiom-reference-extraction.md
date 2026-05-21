# Phase G5 Bitwise Idiom Reference Extraction Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Adapt the old `arm_136` bitwise-loop optimization idea into the current HIR O1 pipeline without modifying the reference project or relying on function names.

**Architecture:** Add a narrow structural HIR rewrite before tiny-helper inlining. Recognize only the 32-iteration `%2`/`/2` accumulation helpers, rewrite them to HIR `And`/`Or`/`Xor`, and let the existing helper inliner and AArch64 codegen emit native `and/orr/eor`.

**Tech Stack:** C++17 optimizer code in `compiler/src/opt/pass_manager.cpp`, HIR op definitions in `compiler/src/hir/hir.h`, AArch64 codegen in `compiler/src/lir/codegen.cpp`, Python 3 unittest regression harness, Phase G docs under `reference/` and `docs/superpowers/`.

---

## File Structure

- Create: `docs/superpowers/specs/2026-05-15-phase-g5-bitwise-idiom-reference-extraction-design.md`
- Create: `docs/superpowers/plans/2026-05-15-phase-g5-bitwise-idiom-reference-extraction.md`
- Modify: `compiler/src/hir/hir.h`
- Modify: `compiler/src/lir/codegen.cpp`
- Modify: `compiler/src/opt/pass_manager.cpp`
- Modify: `compiler/tests/test_o1_optimizations.py`
- Modify: `reference/PHASE_G_PROGRESS.md`
- Modify: `reference/architecture/ARCHITECTURE.md`
- Refresh: `benchmarks/latest/*`

### Task 1: Add Red Regressions For Loop Bitwise Helpers

**Files:**

- Modify: `compiler/tests/test_o1_optimizations.py`

- [x] **Step 1: Add an asm regression for `_and/_xor/_or` loop helpers**

Compile loop helpers with these shapes:

- `bit_a == 1 && bit_b == 1`
- `bit_a != bit_b`
- `bit_a == 1 || bit_b == 1`

Assert:

- no `bl _and`
- no `bl _xor`
- no `bl _or`
- assembly contains `and`, `eor`, and `orr`

- [x] **Step 2: Add a positive-runtime regression**

Use `a = 6`, `b = 3` and expect:

- `a & b = 2`
- `a ^ b = 5`
- `a | b = 7`

- [x] **Step 3: Add a name-safety boundary regression**

Compile:

```c
int _and(int a, int b) {
  return a + b;
}
```

Assert no native `and` is introduced and runtime output for `4, 7` remains `11`.

### Task 2: Implement The HIR Bitwise Idiom Rewrite

**Files:**

- Modify: `compiler/src/hir/hir.h`
- Modify: `compiler/src/lir/codegen.cpp`
- Modify: `compiler/src/opt/pass_manager.cpp`

- [x] **Step 1: Add HIR `Xor` support**

Extend `hir::Op` with `Xor` beside `And`, `Or`, and `Not`.

- [x] **Step 2: Add AArch64 codegen for HIR bitwise ops**

Emit:

- `And` as `and w8,w8,w9`
- `Or` as `orr w8,w8,w9`
- `Xor` as `eor w8,w8,w9`
- `Not` as `mvn w8,w8`

Also include these ops in scalar-result and load-forwarding checks.

- [x] **Step 3: Add a structural bit-loop matcher**

Match only scalar two-argument helper functions with:

- `len = 32`
- `result = 0`
- `power = 1`
- `% 2` bit extraction from both parameters
- `/ 2` update for both parameters
- conditional `result + power`
- `power * 2`
- `len - 1`
- return of `result`

- [x] **Step 4: Rewrite matched helpers before tiny-helper inlining**

Insert `rewriteBitLoopHelpers(module);` before `inlineTinyHelpers(module);` in `PassManager::runO1`.

### Task 3: Verify And Benchmark G5

**Files:**

- Refresh: `benchmarks/latest/*`
- Modify: `reference/PHASE_G_PROGRESS.md`
- Modify: `reference/architecture/ARCHITECTURE.md`

- [x] **Step 1: Rebuild the compiler**

Run:

```bash
rtk proxy bash -lc 'cd compiler && cmake --build build'
```

Observed: `[100%] Built target compiler`.

- [x] **Step 2: Run focused G5 tests**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 -m unittest tests.test_o1_optimizations.O1OptimizationAsmTest.test_bit_loop_helpers_emit_native_bitwise_ops tests.test_o1_optimizations.O1OptimizationAsmTest.test_bit_loop_helper_rewrite_preserves_positive_runtime tests.test_o1_optimizations.O1OptimizationAsmTest.test_non_bit_loop_helper_is_not_rewritten_as_bitwise'
```

Observed: `Ran 3 tests ... OK`.

- [x] **Step 3: Run the G1-G5 focused O1 slice**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 -m unittest tests.test_o1_optimizations.O1OptimizationAsmTest.test_mul_add_is_emitted_as_madd tests.test_o1_optimizations.O1OptimizationAsmTest.test_mul_sub_is_emitted_as_msub tests.test_o1_optimizations.O1OptimizationAsmTest.test_mul_accumulate_fusion_preserves_runtime tests.test_o1_optimizations.O1OptimizationAsmTest.test_benchmark_reference_cpp_resolution tests.test_o1_optimizations.O1OptimizationAsmTest.test_benchmark_score_can_exceed_hundred tests.test_o1_optimizations.O1OptimizationAsmTest.test_benchmark_summary_ranks_hotspots tests.test_o1_optimizations.O1OptimizationAsmTest.test_hot_non_power_of_two_divrem_avoid_sdiv tests.test_o1_optimizations.O1OptimizationAsmTest.test_hot_non_power_of_two_divrem_preserve_signed_semantics tests.test_o1_optimizations.O1OptimizationAsmTest.test_idx_style_tiny_helper_call_is_inlined tests.test_o1_optimizations.O1OptimizationAsmTest.test_tiny_helper_inlining_preserves_runtime tests.test_o1_optimizations.O1OptimizationAsmTest.test_branching_helper_is_not_inlined tests.test_o1_optimizations.O1OptimizationAsmTest.test_bit_loop_helpers_emit_native_bitwise_ops tests.test_o1_optimizations.O1OptimizationAsmTest.test_bit_loop_helper_rewrite_preserves_positive_runtime tests.test_o1_optimizations.O1OptimizationAsmTest.test_non_bit_loop_helper_is_not_rewritten_as_bitwise'
```

Observed: `Ran 14 tests ... OK`.

- [x] **Step 4: Run functional regressions**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/functional/*.sy --compiler-arg -O1 --max-failures 25'
rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/h_functional/*.sy --compiler-arg -O1 --max-failures 25'
```

Observed:

- `summary: 100/100 passed`
- `summary: 40/40 passed`

- [x] **Step 5: Refresh root benchmark artifacts**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/bench_cases.py --repeat 5 --modes ours o2 o3 --compiler-arg -O1 --emit-asm-artifacts --output-dir ../benchmarks/latest ../测试样例/performance/conv2d-1.sy ../测试样例/performance/fft0.sy ../测试样例/performance/crypto-1.sy ../测试样例/performance/crc1.sy'
```

Observed: refreshed `benchmarks/latest` scoreboard and asm artifacts.

- [x] **Step 6: Record G5 status and next handoff**

Record:

- `G5` completed scope and safety boundary
- `crc1` improvement from about `394 ms` to about `36 ms`
- average score vs O2/O3 improvement from about `30/29` to about `47/47`
- next highest-value work is no longer bitwise loop helpers; it is `fft0` recursive helpers / remaining `conv2d` and `crypto` low-level hotspots
