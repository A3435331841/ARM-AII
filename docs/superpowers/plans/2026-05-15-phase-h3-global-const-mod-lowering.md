# Phase H3 Global Const Mod Lowering Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Propagate scalar global `const` values into HIR expressions so `% MOD` and `/ MOD` can reuse existing constant-div/rem lowering.

**Architecture:** Keep this as a general HIR builder improvement, not an `fft0`-specific optimization. When an `LValExpr` has no indices and names a known scalar `const int` or `const float`, emit an immediate constant instead of `GlobalAddr + Load`; arrays and mutable globals keep the existing memory path.

**Tech Stack:** C++ HIR builder, existing G3 codegen lowering, Python O1 asm/runtime tests.

---

### Task 1: Lock Global Const Mod Lowering

**Files:**
- Modify: `compiler/tests/test_o1_optimizations.py`

- [x] **Step 1: Add failing asm test**

Add a test using:

```c
const int MOD = 998244353;
int main() {
  int x = getint();
  putint(x % MOD);
  return 0;
}
```

The expected optimized asm has no `sdiv` and contains `smull`.

- [x] **Step 2: Confirm red**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 -m unittest tests.test_o1_optimizations.O1OptimizationAsmTest.test_global_const_divrem_uses_hot_constant_lowering'
```

Observed red cause: `MOD` was loaded through `GlobalAddr + Load`, so codegen saw a variable divisor and emitted `sdiv`.

### Task 2: Implement Scalar Global Const Propagation

**Files:**
- Modify: `compiler/src/hir/hir_builder.cpp`

- [x] **Step 1: Update `LValExpr` expression building**

For no-index `LValExpr`, check `constInts` and `constFloats` before building an address.

- [x] **Step 2: Preserve memory semantics for arrays and mutable globals**

Only scalar const names use the immediate path; indexed expressions and non-const globals keep the old path.

### Task 3: Verify H3 Slice

**Files:**
- Modify: `compiler/tests/test_o1_optimizations.py`
- Modify: `compiler/src/hir/hir_builder.cpp`

- [x] **Step 1: Build compiler**

Run:

```bash
rtk proxy bash -lc 'cd compiler && cmake --build build'
```

- [x] **Step 2: Re-run H3 test**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 -m unittest tests.test_o1_optimizations.O1OptimizationAsmTest.test_global_const_divrem_uses_hot_constant_lowering'
```

Observed: `Ran 1 test ... OK`.

- [x] **Step 3: Run quick `fft0` measurement**

Run quick benchmark with cached baseline to measure whether the generic const propagation reduces `fft0` time.

Observed:

- `rtk proxy bash -lc 'cd compiler && python3 tests/bench_cases.py --repeat 1 --modes ours --compiler-arg -O1 --baseline-dir ../benchmarks/latest --output-dir ../benchmarks/quick ../测试样例/performance/fft0.sy'`
- `fft0` quick ours `15586.607 ms`, cached O2 `5681.054 ms`, cached O3 `5875.132 ms`
- scores `36.448 / 37.693`
- fresh asm check shows `% MOD` paths now use `smull`; remaining `sdiv` comes from dynamic expressions such as `(mod - 1) / d`

### Task 4: Harden Scalar Const Propagation Correctness

**Files:**
- Modify: `compiler/src/hir/hir_builder.cpp`
- Modify: `compiler/src/opt/pass_manager.cpp`
- Modify: `compiler/tests/test_o1_optimizations.py`

- [x] **Step 1: Add parameter shadowing regression**

Added `test_global_const_propagation_respects_parameter_shadowing`:

```c
const int MOD = 7;
int rem(int MOD) { return 100 % MOD; }
```

Expected runtime output is `1`, proving a local parameter named `MOD` is not replaced by the global const.

- [x] **Step 2: Add zero-fill / scalar-arg regression**

Added `test_global_const_array_bound_preserves_scalar_call_arg_after_zero_fill`, based on a graph-coloring shaped local array init plus scalar call argument.

The regression protects against a self-referential Phi surviving after zero-fill loop recognition and producing an undefined virtual register.

- [x] **Step 3: Implement fixes**

`hir_builder.cpp` now only propagates scalar global consts for no-index `LValExpr` when the name is not shadowed by a local/parameter.

`pass_manager.cpp` now simplifies self-referential invariant Phi nodes such as `phi(init, self)` to `init`.

- [x] **Step 4: Verify correctness**

Fresh verification:

- `rtk proxy bash -lc 'cd compiler && cmake --build build'` -> `[100%] Built target compiler`
- `rtk proxy bash -lc 'cd compiler && python3 -m unittest tests.test_o1_optimizations.O1OptimizationAsmTest.test_global_const_divrem_uses_hot_constant_lowering tests.test_o1_optimizations.O1OptimizationAsmTest.test_global_const_propagation_respects_parameter_shadowing tests.test_o1_optimizations.O1OptimizationAsmTest.test_global_const_array_bound_preserves_scalar_call_arg_after_zero_fill tests.test_o1_optimizations.O1OptimizationAsmTest.test_hot_non_power_of_two_divrem_avoid_sdiv tests.test_o1_optimizations.O1OptimizationAsmTest.test_hot_non_power_of_two_divrem_preserve_signed_semantics'` -> `Ran 5 tests ... OK`
- `rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/functional/*.sy --compiler-arg -O1 --max-failures 10'` -> `summary: 100/100 passed`
- `rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/h_functional/*.sy --compiler-arg -O1 --max-failures 10'` -> `summary: 40/40 passed`

### Task 5: Add Structural Recursive Modmul Fast Path

**Files:**
- Modify: `compiler/src/hir/hir.h`
- Modify: `compiler/src/opt/pass_manager.cpp`
- Modify: `compiler/src/lir/codegen.cpp`
- Modify: `compiler/tests/test_o1_optimizations.py`

- [x] **Step 1: Lock recursive modmul shape**

Added tests for a generic recursive binary-splitting modular multiply helper:

```c
const int MOD = 998244353;
int mulmod(int a, int b) {
  if (b == 0) return 0;
  if (b == 1) return a % MOD;
  int cur = mulmod(a, b / 2);
  cur = (cur + cur) % MOD;
  if (b % 2 == 1) return (cur + a) % MOD;
  return cur;
}
```

The tests check that the optimized asm contains a `.modmulfast` fast path with `smull`, preserves large products, and falls back for negative multiplier inputs.

- [x] **Step 2: Add internal wide multiply-rem op**

Added HIR op `SMul64RemConst`, used only by the optimizer to represent `(int64)a * (int64)b % const_mod` without 32-bit overflow.

- [x] **Step 3: Rewrite only proven recursive helper shapes**

`pass_manager.cpp` now matches the recursive helper structurally after the first mem2reg/cleanup pass, not by function name. Required proof points:

- two scalar int parameters and int return
- `b == 0` returns `0`
- `b == 1` returns `a % const_mod`
- recursive call is `self(a, b / 2)`
- recursive result is doubled modulo the same const modulus
- odd case returns `(doubled + a) % const_mod`
- even case returns doubled result

The rewrite prepends a `b >= 0` fast path and keeps the original recursive body as fallback for negative multiplier semantics.

- [x] **Step 4: Lower fast path in AArch64**

`codegen.cpp` lowers `SMul64RemConst` as:

```asm
smull x8,w8,w9
sdiv  x10,x8,x9
msub  x8,x10,x9,x8
```

This first version prioritizes correctness and removes recursive helper depth; replacing the 64-bit `sdiv` with a 64-bit magic quotient is a follow-up optimization candidate.

- [x] **Step 5: Verify and measure**

Fresh verification:

- `rtk proxy bash -lc 'cd compiler && cmake --build build'` -> `[100%] Built target compiler`
- `rtk proxy bash -lc 'cd compiler && python3 -m unittest tests.test_o1_optimizations.O1OptimizationAsmTest.test_recursive_modmul_helper_call_is_lowered_to_wide_rem tests.test_o1_optimizations.O1OptimizationAsmTest.test_recursive_modmul_helper_preserves_large_product_runtime tests.test_o1_optimizations.O1OptimizationAsmTest.test_recursive_modmul_helper_falls_back_for_negative_multiplier'` -> `Ran 3 tests ... OK`
- H1-H3 targeted O1 slice -> `Ran 8 tests ... OK`
- Tiny-helper / bit-loop related O1 slice -> `Ran 7 tests ... OK`
- `functional/*.sy` -> `summary: 100/100 passed`
- `h_functional/*.sy` -> `summary: 40/40 passed`
- `fft0.sy` correctness -> `summary: 1/1 passed`

Quick cached-baseline measurement:

- `rtk proxy bash -lc 'cd compiler && python3 tests/bench_cases.py --repeat 1 --modes ours --compiler-arg -O1 --baseline-dir ../benchmarks/latest --output-dir ../benchmarks/quick ../测试样例/performance/fft0.sy'`
- `fft0` quick ours `1579.341 ms`, cached O2 `5681.054 ms`, cached O3 `5875.132 ms`
- scores `359.710 / 371.999`
- single-run quick result only; it does not replace the fixed five-run baseline in `benchmarks/latest`.
