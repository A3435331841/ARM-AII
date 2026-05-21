# Phase I1 Global-State Helper Inlining Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Inline conservative single-block scalar global-state helpers so hot loops no longer pay repeated helper call overhead.

**Architecture:** Extend the existing tiny-helper inliner instead of creating a second inliner. The summary accepts `GlobalAddr`, scalar `Load`, scalar `Store`, and pure scalar arithmetic only when all operands are already available; arrays, branches, calls, void returns, parameter-address stores, and unsupported side effects remain rejected.

**Tech Stack:** C++17 HIR optimizer in `compiler/src/opt/pass_manager.cpp`, Python unittest harness in `compiler/tests/test_o1_optimizations.py`, benchmark harness in `compiler/tests/bench_cases.py`.

---

### Task 1: Lock Global-State Helper Behavior

**Files:**
- Modify: `compiler/tests/test_o1_optimizations.py`
- Modify: `compiler/src/opt/pass_manager.cpp`

- [x] **Step 1: Add failing asm test**

Added `test_single_block_global_state_helper_call_is_inlined`, using a helper that updates one scalar global and returns it.

Expected red cause before implementation: caller assembly still contains `bl next_state`.

- [x] **Step 2: Add runtime preservation test**

Added `test_single_block_global_state_helper_inlining_preserves_runtime`, verifying repeated helper calls update the same scalar global state.

Expected output: `28\n267\n` for input `3\n`.

### Task 2: Extend Tiny-Helper Summary Safely

**Files:**
- Modify: `compiler/src/opt/pass_manager.cpp`

- [x] **Step 1: Accept scalar global address setup**

Allow `GlobalAddr` in summaries only when it produces a normal available value with a non-empty global name.

- [x] **Step 2: Accept scalar global load/store**

Allow `Load` from available non-array scalar addresses and `Store` to available non-array scalar addresses. Reject array-typed operations and any store to parameter alloca.

- [x] **Step 3: Keep rejection boundaries**

Continue rejecting helpers with multiple blocks, branches, calls, `SysYCall`, void return, array return, invalid args, or unsupported ops.

### Task 3: Verify And Record I1

**Files:**
- Modify: `reference/PHASE_I_PROGRESS.md`
- Modify: `reference/architecture/ARCHITECTURE.md`

- [x] **Step 1: Build**

Run: `rtk proxy bash -lc 'cd compiler && cmake --build build'`

Observed: `[100%] Built target compiler`.

- [x] **Step 2: Run targeted tests**

Run: `rtk proxy bash -lc 'cd compiler && python3 -m unittest tests.test_o1_optimizations.O1OptimizationAsmTest.test_single_block_global_state_helper_call_is_inlined tests.test_o1_optimizations.O1OptimizationAsmTest.test_single_block_global_state_helper_inlining_preserves_runtime tests.test_o1_optimizations.O1OptimizationAsmTest.test_idx_style_tiny_helper_call_is_inlined tests.test_o1_optimizations.O1OptimizationAsmTest.test_branching_helper_is_not_inlined'`

Observed: `Ran 4 tests ... OK`.

- [x] **Step 3: Verify hotspot effect**

Generated `crypto-1` assembly no longer contains `bl get_random`.

Quick benchmark:

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/bench_cases.py --repeat 1 --modes ours --compiler-arg -O1 --baseline-dir ../benchmarks/latest --output-dir ../benchmarks/i1_quick ../测试样例/performance/crypto-1.sy ../测试样例/performance/crc1.sy'
```

Observed:

- `crypto-1`: `459.395 ms`, score vs O2 `27.714`, score vs O3 `31.812`.
- `crc1`: `33.631 ms`, score vs O2 `88.381`, score vs O3 `87.455`.

Next seed: I2 should clean up duplicated pure scalar expressions exposed by inlining, especially helper-expanded arithmetic in `crypto-1`.
