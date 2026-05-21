# Phase B4 Lightweight Forwarding Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Reduce remaining O1 stack traffic by adding a conservative block-local value forwarding layer on top of the existing stack-based AArch64 backend.

**Architecture:** Keep the current HIR-to-AArch64 text pipeline and avoid SSA or full register allocation. Instead, add a tiny per-basic-block cache for recently produced scalar virtual-register values and recently loaded frame slots, invalidate it aggressively on writes/calls, and use it only where the backend can prove a direct reload would be redundant.

**Tech Stack:** C++17 compiler implementation, Python 3 unittest regression harness, existing `qemu-aarch64` / `aarch64-linux-gnu-gcc` based functional verification flow.

---

## File Structure

- Modify: `compiler/src/lir/codegen.cpp`
- Modify: `compiler/tests/test_o1_optimizations.py`
- Modify: `reference/PHASE_B_PROGRESS.md`
- Modify: `docs/superpowers/plans/2026-05-13-phase-b4-lightweight-forwarding.md`

### Task 1: Add the B4 Red Test for Producer-to-Ret Forwarding

**Files:**
- Modify: `compiler/tests/test_o1_optimizations.py`
- Test: `compiler/tests/test_o1_optimizations.py`

- [x] **Step 1: Add a failing regression test for direct return forwarding**

Append this test to `O1OptimizationAsmTest`:

```python
    def test_single_use_add_followed_by_ret_skips_temp_spill(self):
        asm = compile_to_asm(
            """
            int main() {
              int i = 0;
              return i + 1;
            }
            """
        )

        self.assertIn(
            "\tadd w8,w8,#1\n"
            "\tmov w0,w8\n",
            asm,
        )
```

- [x] **Step 2: Run the targeted test and verify it fails**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_single_use_add_followed_by_ret_skips_temp_spill'
```

Expected: FAIL because the backend still spills the add result to a temporary slot and reloads it into `w0`.

### Task 2: Implement Producer-to-Ret Forwarding

**Files:**
- Modify: `compiler/src/lir/codegen.cpp`
- Test: `compiler/tests/test_o1_optimizations.py`

- [x] **Step 1: Detect fusible producer/ret chains**

Extend the indexed block walk to detect:

```cpp
                bool fuseValueRet = false;
                if (optimizeMode && nextInstr && i.dest > 0 && producesScalarInReg(i) &&
                    nextInstr->op == Op::Ret && nextInstr->args.size() == 1 &&
                    nextInstr->args[0] == i.dest && useCount[i.dest] == 1) {
                    fuseValueRet = true;
                }
```

- [x] **Step 2: Share the “skip spill” path between store and ret forwarding**

Refactor the local lambdas so scalar producers skip frame spills when `fuseValueStore || fuseValueRet`.

- [x] **Step 3: Let `Ret` consume the live result register directly**

In `case Op::Ret`, detect whether the immediately previous instruction fused into the return and, if so, move the live result directly into the ABI return register:

```cpp
                    if (consumeFusedRet) {
                        if (f.retType.prim == common::PrimType::Float) {
                            o << "\tfmov s0,s8\n";
                        } else {
                            o << "\tmov w0,w8\n";
                        }
                    } else if (!i.args.empty()) {
                        ...
                    }
```

- [x] **Step 4: Re-run the targeted test and verify it passes**

Run:

```bash
rtk proxy bash -lc 'cd compiler && cmake --build build'
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_single_use_add_followed_by_ret_skips_temp_spill'
```

Expected: both commands exit 0.

### Task 3: Add the B4 Red Test for Reusing a Fresh Scalar Load

**Files:**
- Modify: `compiler/tests/test_o1_optimizations.py`
- Test: `compiler/tests/test_o1_optimizations.py`

- [x] **Step 1: Add a failing regression test for basic-block scalar load reuse**

Append this test:

```python
    def test_redundant_local_reload_is_forwarded(self):
        asm = compile_to_asm(
            """
            int main() {
              int i = 3;
              int a = i + 1;
              int b = i + 2;
              return a + b;
            }
            """
        )

        self.assertLessEqual(asm.count("\tldr w8, [x9]\n"), 3)
```

Observed red baseline was 4 repeated `ldr w8, [x9]` loads for the sample above; this check locks in a strict reduction while still leaving room for future tightening.

- [x] **Step 2: Run the targeted test and verify it fails**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_redundant_local_reload_is_forwarded'
```

Expected: FAIL because the backend re-loads the same local scalar from memory for each use.

### Task 4: Implement Conservative Block-Local Load Forwarding

**Files:**
- Modify: `compiler/src/lir/codegen.cpp`
- Test: `compiler/tests/test_o1_optimizations.py`

- [x] **Step 1: Add a tiny cache for recent scalar loads**

Introduce a per-block cache keyed by frame-slot or virtual-register source, and invalidate it on:
- any `Store`
- any `Call` / `SysYCall`
- any operation that writes through an address whose alias cannot be ruled out

- [x] **Step 2: Reuse fresh scalar values instead of reloading**

Only when the cache can prove the value is still valid, let later scalar consumers reuse the forwarded register value rather than emitting another `ldr`.

- [x] **Step 3: Re-run the targeted test and verify it passes**

Run:

```bash
rtk proxy bash -lc 'cd compiler && cmake --build build'
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_redundant_local_reload_is_forwarded'
```

Expected: both commands exit 0.

### Task 5: Verify and Record Phase B4 Progress

**Files:**
- Modify: `reference/PHASE_B_PROGRESS.md`
- Modify: `docs/superpowers/plans/2026-05-13-phase-b4-lightweight-forwarding.md`
- Test: `compiler/tests/test_o1_optimizations.py`
- Test: `compiler/tests/test_o1_harness.py`

- [x] **Step 1: Update the Phase B progress document**

Add a new B4 entry describing lightweight forwarding / spill avoidance.

- [x] **Step 2: Run focused regression coverage**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_harness.py'
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py'
rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/functional/10_var_defn_func.sy ../测试样例/functional/functional/11_add2.sy ../测试样例/functional/functional/26_while_test1.sy ../测试样例/functional/functional/29_break.sy --compiler-arg -O1 --max-failures 1'
```

Expected: all commands exit 0.

- [x] **Step 3: Mark completed boxes and record observed outputs**

Record the exact command outputs and identify whether B4 should continue toward a tiny block-local register cache or hand off to a future SSA/Mem2Reg stage.

## Progress Log

- 2026-05-13: Added `test_single_use_add_followed_by_ret_skips_temp_spill`; the red run failed because `return i + 1` still spilled the add result to a temporary frame slot and reloaded it into `w0`.
- 2026-05-13: Extended the existing spill-skipping path with `fuseValueRet` and taught `Ret` to consume the live scalar result register directly via `mov w0,w8` / `fmov s0,s8`.
- 2026-05-13: Added `test_redundant_local_reload_is_forwarded`; the red run showed 4 repeated `ldr w8, [x9]` loads in a straight-line local-scalar example.
- 2026-05-13: Added `collectScalarAllocaAddrs`, a conservative scalar-address classifier, and a one-entry block-local scalar forwarding cache in `w12` / `s12`.
- 2026-05-13: Added `Load -> arg0 consumer` forwarding so immediately consumed local scalar loads can skip the temporary frame spill before arithmetic, compare, conversion, or condition evaluation.
- 2026-05-13: Verification results:
  - `rtk proxy bash -lc 'cd compiler && cmake --build build'` -> exit 0
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_single_use_add_followed_by_ret_skips_temp_spill'` -> `Ran 1 test ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_redundant_local_reload_is_forwarded'` -> `Ran 1 test ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_harness.py'` -> `Ran 1 test ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py'` -> `Ran 10 tests ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/functional/10_var_defn_func.sy ../测试样例/functional/functional/11_add2.sy ../测试样例/functional/functional/26_while_test1.sy ../测试样例/functional/functional/29_break.sy --compiler-arg -O1 --max-failures 1'` -> `summary: 4/4 passed`
- 2026-05-13: B4 is now active and has a working conservative forwarding base; the next slice should decide whether to widen the cache beyond one entry or stop here and hand larger stack-traffic work to a future SSA / Mem2Reg stage.

### Task 6: Add the B4 Red Test for Recent VReg Spill Reloads

**Files:**
- Modify: `compiler/tests/test_o1_optimizations.py`
- Test: `compiler/tests/test_o1_optimizations.py`

- [x] **Step 1: Add a failing regression test for cached vreg spill reloads**

Append this test:

```python
    def test_recent_vreg_spill_reloads_are_forwarded(self):
        asm = compile_to_asm(
            """
            int main() {
              int i = 3;
              int a = i + 1;
              int b = i + 2;
              return a + b;
            }
            """
        )

        self.assertNotIn("\tldr w9, [x17]\n", asm)
        self.assertLessEqual(asm.count("\tldr w8, [x17]\n"), 1)
```

- [x] **Step 2: Run the targeted test and verify it fails**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_recent_vreg_spill_reloads_are_forwarded'
```

Expected: FAIL because the backend still reloads spilled temporary virtual-register values from `x17`-addressed frame slots.

### Task 7: Implement a Tiny Two-Entry VReg Result Cache

**Files:**
- Modify: `compiler/src/lir/codegen.cpp`
- Test: `compiler/tests/test_o1_optimizations.py`

- [x] **Step 1: Add a two-entry cache for recent scalar vreg spill slots**

Within each basic block, add small caches for the last two integer and float virtual-register spill offsets, backed by `w14/w15` and `s14/s15`.

- [x] **Step 2: Route scalar stack-slot loads through the cache**

Introduce local helpers for loading scalar virtual-register stack slots:
- on cache hit: `mov w<dst>,w14/w15` or `fmov s<dst>,s14/s15`
- on miss: keep the old `ldr` path

- [x] **Step 3: Populate and invalidate the cache conservatively**

Update the cache whenever a scalar result is actually spilled to its virtual-register slot, and invalidate it on calls or any event that can clobber the cache registers.

- [x] **Step 4: Re-run the targeted test and verify it passes**

Run:

```bash
rtk proxy bash -lc 'cd compiler && cmake --build build'
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_recent_vreg_spill_reloads_are_forwarded'
```

Expected: both commands exit 0.

### Task 8: Verify and Record the Second B4 Slice

**Files:**
- Modify: `reference/PHASE_B_PROGRESS.md`
- Modify: `docs/superpowers/plans/2026-05-13-phase-b4-lightweight-forwarding.md`
- Test: `compiler/tests/test_o1_optimizations.py`
- Test: `compiler/tests/test_o1_harness.py`

- [x] **Step 1: Update the Phase B progress document**

Extend the B4 entry to mention the tiny recent-vreg spill cache.

- [x] **Step 2: Run focused regression coverage**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_harness.py'
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py'
rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/functional/10_var_defn_func.sy ../测试样例/functional/functional/11_add2.sy ../测试样例/functional/functional/26_while_test1.sy ../测试样例/functional/functional/29_break.sy --compiler-arg -O1 --max-failures 1'
```

Expected: all commands exit 0.

- [x] **Step 3: Mark completed boxes and record observed outputs**

Record the exact command outputs and decide whether B4 should continue widening forwarding or stop before the design starts resembling ad-hoc register allocation.

## Task 6-8 Progress Log

- 2026-05-13: Added `test_recent_vreg_spill_reloads_are_forwarded`; the red run failed because the final `a + b` combine still reloaded temporary virtual-register spill slots via `x17`.
- 2026-05-13: Added a two-entry recent-vreg cache for scalar spill slots using `w14/w15` and `s14/s15`, separate from the local-scalar address forwarding cache.
- 2026-05-13: Routed scalar virtual-register stack-slot reloads through the new cache and invalidated the cache after calls; the sample `a + b` case now reaches `count ldr w8, [x17] = 0` and `count ldr w9, [x17] = 0`.
- 2026-05-13: Verification results:
  - `rtk proxy bash -lc 'cd compiler && cmake --build build'` -> exit 0
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_recent_vreg_spill_reloads_are_forwarded'` -> `Ran 1 test ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_harness.py'` -> `Ran 1 test ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py'` -> `Ran 11 tests ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/functional/10_var_defn_func.sy ../测试样例/functional/functional/11_add2.sy ../测试样例/functional/functional/26_while_test1.sy ../测试样例/functional/functional/29_break.sy --compiler-arg -O1 --max-failures 1'` -> `summary: 4/4 passed`
- 2026-05-13: B4 now includes scalar address forwarding, producer→store/ret fusion, and a tiny recent-vreg spill cache; any further widening starts approaching ad-hoc register allocation, so the next decision should be whether to cap B4 here and move toward a more principled SSA/Mem2Reg stage.
