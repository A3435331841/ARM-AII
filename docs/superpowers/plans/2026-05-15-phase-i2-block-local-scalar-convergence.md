# Phase I2 Block-Local Scalar Convergence Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Converge redundant pure scalar expressions exposed by helper inlining without adding sample-specific rewrites.

**Architecture:** Add a conservative block-local scalar cleanup near the end of O1. It rewrites neutral algebraic identities, reuses identical pure scalar expressions within the same basic block, then relies on copy-chain and dead-scalar cleanup to remove the redundant instructions. It does not move computations across branches, memory operations, or calls.

**Tech Stack:** C++17 HIR optimizer in `compiler/src/opt/pass_manager.cpp`, Python unittest harness in `compiler/tests/test_o1_optimizations.py`, functional runner in `compiler/tests/run_cases.py`, benchmark harness in `compiler/tests/bench_cases.py`.

---

### Task 1: Lock Missing Scalar Convergence Behavior

**Files:**
- Modify: `compiler/tests/test_o1_optimizations.py`

- [x] **Step 1: Add duplicate pure-expression red test**

Added `test_block_local_cse_reuses_duplicate_pure_scalar_expression`, building HIR with two identical `Mul(a,b)` instructions in one block.

Expected red cause before implementation: two `Mul` ops remain and the later `Add` still uses two different regs.

- [x] **Step 2: Add neutral algebraic identity red test**

Added `test_block_local_algebraic_identities_remove_neutral_ops`, building HIR for `((x + 0) * 1) - 0`.

Expected red cause before implementation: final `Ret` does not directly use the original parameter reg.

- [x] **Step 3: Add bitwise semantic guard**

Added `test_block_local_bitwise_identities_preserve_zero_and_self_semantics` after review found an incorrect tentative identity. This locks `x & 0 -> 0`, `x | 0 -> x`, and `x ^ 0 -> x`.

### Task 2: Implement Conservative Block-Local Cleanup

**Files:**
- Modify: `compiler/src/opt/pass_manager.cpp`

- [x] **Step 1: Add pure scalar op filter**

Implemented `isBlockLocalCSEScalarOp(...)` for side-effect-free integer scalar ops only.

- [x] **Step 2: Add expression keying**

Implemented same-block value numbering with type, op, immediate, and argument list in the key. Only commutative integer ops normalize argument order.

- [x] **Step 3: Add neutral identities**

Implemented conservative identities:

- `x + 0 -> x`, `0 + x -> x`
- `x - 0 -> x`, `x - x -> 0`
- `x * 1 -> x`, `1 * x -> x`, `x * 0 -> 0`, `0 * x -> 0`
- `x / 1 -> x`, `x % 1 -> 0`
- `x & 0 -> 0`, `x & x -> x`
- `x | 0 -> x`, `x | x -> x`
- `x ^ 0 -> x`, `x ^ x -> 0`

- [x] **Step 4: Avoid compile-time blowup**

Initial implementation incorrectly queried `getConstIntImm(...)` from this block-local pass, causing `86_long_code2.sy -O1` to take about `249.96 s` in a pre-fix process. The fix limits identity checks to constants already known in the current block-local scan; after rebuild, `86_long_code2.sy -O1` compiled in `0.52 s`.

### Task 3: Verify And Record I2

**Files:**
- Modify: `reference/PHASE_I_PROGRESS.md`
- Modify: `reference/architecture/ARCHITECTURE.md`

- [x] **Step 1: Run targeted I2 tests**

Run: `rtk proxy bash -lc 'cd compiler && python3 -m unittest tests.test_o1_optimizations.O1OptimizationAsmTest.test_block_local_cse_reuses_duplicate_pure_scalar_expression tests.test_o1_optimizations.O1OptimizationAsmTest.test_block_local_algebraic_identities_remove_neutral_ops tests.test_o1_optimizations.O1OptimizationAsmTest.test_block_local_bitwise_identities_preserve_zero_and_self_semantics'`

Observed: `Ran 3 tests in 19.621s ... OK`.

- [x] **Step 2: Build and related regressions**

Run: `rtk proxy bash -lc 'cd compiler && cmake --build build'`

Observed: `[100%] Built target compiler`.

Related O1 slice: `Ran 11 tests in 1.416s ... OK`.

- [x] **Step 3: Functional correctness**

Run: `rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/functional/*.sy --compiler-arg -O1'`

Observed: `summary: 100/100 passed`.

Run: `rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/h_functional/*.sy --compiler-arg -O1'`

Observed: `summary: 40/40 passed`.

- [x] **Step 4: Quick hotspot score**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/bench_cases.py --repeat 1 --modes ours --compiler-arg -O1 --baseline-dir ../benchmarks/latest --output-dir ../benchmarks/i2_quick ../测试样例/performance/crypto-1.sy ../测试样例/performance/crc1.sy'
```

Observed:

- `crypto-1`: `451.503 ms`, score vs O2 `28.199`, score vs O3 `32.368`.
- `crc1`: `31.095 ms`, score vs O2 `95.592`, score vs O3 `94.590`.

Next seed: I3 should target `crypto-1` fixed local constant arrays or fixed-trip loop structure; I2 only gives a small but safe cleanup after inlining.
