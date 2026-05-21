# Phase H4 Helper Fastpaths Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Add structural helper fast paths for the remaining `crypto` and `conv2d` hotspots without using case names, function names, or old-project-specific triggers.

**Architecture:** H4 recognizes two small semantic families after the existing first O1 cleanup pipeline has exposed scalar structure. Shift/remainder expressions of the form `x * 2^k + x % 2^k` are canonicalized into a single semantics-preserving internal op that keeps signed remainder behavior for negative values. State-step helpers of the form `n = state % count; while (i < n) { state = (state + step) % mod; i++; } state %= mod; return state;` get a guarded closed-form fast path and fall back to the original loop otherwise.

**Tech Stack:** C++17 HIR optimizer in `compiler/src/opt/pass_manager.cpp`, AArch64 lowering in `compiler/src/lir/codegen.cpp`, Python unittest harness in `compiler/tests/test_o1_optimizations.py`, benchmark harness in `compiler/tests/bench_cases.py`.

---

### Task 1: Rotate Helper Fast Path

**Files:**
- Modify: `compiler/tests/test_o1_optimizations.py`
- Modify: `compiler/src/hir/hir.h`
- Modify: `compiler/src/opt/pass_manager.cpp`
- Modify: `compiler/src/lir/codegen.cpp`

- [x] **Step 1: Write failing tests**

Add tests proving that any one-arg helper matching `x * 2^k + x % 2^k` emits a rotate-like fast path for non-negative values and preserves negative SysY `%` behavior through fallback.

- [x] **Step 2: Run red tests**

Run: `rtk proxy bash -lc 'cd compiler && python3 -m unittest tests.test_o1_optimizations.O1OptimizationAsmTest.test_shift_rem_rotate_helper_gets_fast_path tests.test_o1_optimizations.O1OptimizationAsmTest.test_shift_rem_rotate_helper_preserves_negative_runtime'`

Expected: first test fails before implementation because no rotate fast-path label/op exists.

- [x] **Step 3: Implement minimal rotate op and matcher**

Implemented as expression-level `ShiftRemAdd`, structurally matching `Mul(stable scalar, 2^k) + SRem(same stable scalar, 2^k)` after O1 cleanup.

- [x] **Step 4: Lower rotate op**

Lowered to signed-remainder-preserving AArch64 arithmetic that removes the original `mul` and `% 2^k` sequence while preserving negative SysY/C behavior.

- [x] **Step 5: Run green tests**

Green evidence: `Ran 2 tests ... OK`.

### Task 2: State-Step Loop Closed Form

**Files:**
- Modify: `compiler/tests/test_o1_optimizations.py`
- Modify: `compiler/src/hir/hir.h`
- Modify: `compiler/src/opt/pass_manager.cpp`
- Modify: `compiler/src/lir/codegen.cpp`

- [x] **Step 1: Write failing tests**

Add tests proving that a one-arg/global-state helper matching the state-step loop shape emits a closed-form fast path and preserves negative-loop fallback behavior.

- [x] **Step 2: Run red tests**

Run: `rtk proxy bash -lc 'cd compiler && python3 -m unittest tests.test_o1_optimizations.O1OptimizationAsmTest.test_state_step_mod_loop_gets_closed_form_fast_path tests.test_o1_optimizations.O1OptimizationAsmTest.test_state_step_mod_loop_preserves_negative_runtime'`

Expected: first test fails before implementation because the helper still contains the counted loop only.

- [x] **Step 3: Implement internal state-step matcher**

Implemented a CFG/arithmetic matcher for the SSA-exposed state-step loop. The rewrite prepends `.statestepfast` guarded by `0 <= state < mod`, while the original loop remains as fallback.

- [x] **Step 4: Lower state-step fast path**

The fast path is emitted in ordinary HIR as `((state + step * (state % count)) % mod)`, so existing constant remainder lowering handles `% count` and `% mod`.

- [x] **Step 5: Run green tests**

Green evidence: state-step tests including the extra-side-effect negative case `Ran 3 tests ... OK`; H1-H4 targeted unit slice `Ran 15 tests ... OK`.

### Task 3: Verification And Documentation

**Files:**
- Modify: `reference/PHASE_H_PROGRESS.md`
- Modify: `reference/architecture/ARCHITECTURE.md`

- [x] **Step 1: Build**

Run: `rtk proxy bash -lc 'cd compiler && cmake --build build'`

- [x] **Step 2: Functional correctness**

Run: `rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/functional/*.sy'`

Run: `rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/h_functional/*.sy'`

- [x] **Step 3: Performance quick score**

Run: `rtk proxy bash -lc 'cd compiler && python3 tests/bench_cases.py --repeat 1 --modes ours --compiler-arg -O1 --baseline-dir ../benchmarks/latest --output-dir ../benchmarks/quick ../测试样例/performance/conv2d-1.sy ../测试样例/performance/fft0.sy ../测试样例/performance/crypto-1.sy ../测试样例/performance/crc1.sy'`

- [x] **Step 4: Update docs**

Record H4 actual implementation, verification evidence, current quick score, and the next H5 audit seed in `reference/PHASE_H_PROGRESS.md`; update architecture current-boundary notes.

Final H4 quick score: average `score vs O2 = 167.943`, average `score vs O3 = 168.164`. Remaining hotspots are `crypto-1` and `crc1`.
