# Phase I3 Fixed Local Const Tables Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Staticize fixed local integer tables built by deterministic initialization loops so O1 stops paying per-call setup cost for read-only local tables.

**Architecture:** Recognize a narrow alloca-based loop shape before the rest of the O1 loop cleanups: one-dimensional local `int` arrays, a single-latch forward loop driven by one scalar induction slot, deterministic CFG-local stores into the arrays, and read-only array use after the loop. Evaluate the loop offline, synthesize module globals, rewrite the array allocas to `GlobalAddr`, preserve the induction slot's exit value, and bypass the runtime initialization loop.

**Tech Stack:** C++17 HIR optimizer in `compiler/src/opt/pass_manager.cpp`, Python unittest harness in `compiler/tests/test_o1_optimizations.py`, functional runner in `compiler/tests/run_cases.py`, benchmark harness in `compiler/tests/bench_cases.py`.

---

### Task 1: Lock I3 Behavior

**Files:**
- Modify: `compiler/tests/test_o1_optimizations.py`

- [x] **Step 1: Add failing asm-shape test**

Added `test_fixed_local_const_table_loop_is_staticized_to_global_const_array`, checking that a fixed local table loop produces a synthetic `__o1_local_const_table_...` global in emitted asm.

Expected red cause before implementation: no synthetic global appears; the local init loop remains in the function body.

- [x] **Step 2: Add runtime preservation test**

Added `test_fixed_local_const_table_staticization_preserves_runtime`, verifying the transformed table still returns `48\n`.

- [x] **Step 3: Add post-init write guard**

Added `test_fixed_local_const_table_staticization_rejects_post_init_write`, locking that later writes to the array prevent staticization.

### Task 2: Implement Narrow Local-Const-Table Staticization

**Files:**
- Modify: `compiler/src/opt/pass_manager.cpp`

- [x] **Step 1: Match the conservative loop shape**

Implemented a narrow alloca-based matcher:

- single-latch forward loop
- one scalar induction slot with `i = const`, header compare against a constant bound, and `i = i + 1`
- trip count capped to small fixed loops (`<= 256`)

- [x] **Step 2: Evaluate loop stores offline**

Implemented concrete per-iteration CFG evaluation for the supported body subset:

- integer constants and scalar integer ops
- compares and branches on known values
- `Load` from the induction slot only
- `GEP` on candidate local arrays
- `Store` into candidate arrays and the induction slot

- [x] **Step 3: Synthesize globals and bypass the loop**

For fully initialized, read-only candidate arrays:

- synthesize module globals with `__o1_local_const_table_<func>_<n>` names
- rewrite the local `Alloca` to `GlobalAddr`
- preserve the induction slot's post-loop exit value
- redirect the preheader to the loop exit and prune unreachable loop blocks

### Task 3: Verify And Record I3

**Files:**
- Add: `docs/superpowers/specs/2026-05-15-phase-i3-fixed-local-const-tables-design.md`
- Modify: `reference/PHASE_I_PROGRESS.md`
- Modify: `reference/architecture/ARCHITECTURE.md`

- [x] **Step 1: Rebuild compiler**

`compiler/build` had a transient dependency-file write issue, so a fresh configured build in `/tmp/arm_xjx_build` was used and the resulting `compiler` binary was copied back into `compiler/build/compiler`.

Observed: build completed successfully and the updated compiler binary was refreshed.

- [x] **Step 2: Run targeted O1 tests**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 -m unittest tests.test_o1_optimizations.O1OptimizationAsmTest.test_single_block_global_state_helper_call_is_inlined tests.test_o1_optimizations.O1OptimizationAsmTest.test_single_block_global_state_helper_inlining_preserves_runtime tests.test_o1_optimizations.O1OptimizationAsmTest.test_block_local_cse_reuses_duplicate_pure_scalar_expression tests.test_o1_optimizations.O1OptimizationAsmTest.test_block_local_algebraic_identities_remove_neutral_ops tests.test_o1_optimizations.O1OptimizationAsmTest.test_block_local_bitwise_identities_preserve_zero_and_self_semantics tests.test_o1_optimizations.O1OptimizationAsmTest.test_fixed_local_const_table_loop_is_staticized_to_global_const_array tests.test_o1_optimizations.O1OptimizationAsmTest.test_fixed_local_const_table_staticization_preserves_runtime tests.test_o1_optimizations.O1OptimizationAsmTest.test_fixed_local_const_table_staticization_rejects_post_init_write'
```

Observed: `Ran 8 tests in 22.773s ... OK`.

- [x] **Step 3: Functional correctness**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/functional/*.sy --compiler-arg -O1'
rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/h_functional/*.sy --compiler-arg -O1'
```

Observed:

- `functional`: `summary: 100/100 passed`
- `h_functional`: `summary: 40/40 passed`

- [x] **Step 4: Hotspot quick benchmark**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/bench_cases.py --repeat 1 --modes ours --compiler-arg -O1 --baseline-dir ../benchmarks/latest --output-dir ../benchmarks/i3_quick ../测试样例/performance/crypto-1.sy ../测试样例/performance/crc1.sy'
```

Observed:

- `crypto-1`: `416.327 ms`, score vs O2 `30.581`, score vs O3 `35.103`
- `crc1`: `27.269 ms`, score vs O2 `109.001`, score vs O3 `107.859`

Compared with `i2_quick`, `crypto-1` improved from `451.503 ms` to `416.327 ms` (about `35.176 ms` faster).

- [x] **Step 5: Assembly evidence**

`crypto-1` asm now contains synthesized globals:

- `__o1_local_const_table_pseudo_md5_0`
- `__o1_local_const_table_pseudo_md5_1`

and `pseudo_md5` loads them through `adrp/add` instead of rebuilding the tables at runtime.

### Residual Risk

- This first I3 cut only handles one-dimensional `int` arrays, single-latch loops, and read-only post-init tables.
- It removes the setup cost for `k/s`, but it does not yet collapse later `k[i]` / `s[i]` reads into branch-local immediates. That remaining gap points directly at I4.
