# Phase B3 Immediate and Peephole Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Add the next low-risk `-O1` backend improvement by emitting AArch64 immediate arithmetic for simple integer cases and recording the result as Phase B3 progress.

**Architecture:** Keep the current Phase B route unchanged: HIR is still lowered to the existing stack-based AArch64 text backend, and the new optimization stays inside `codegen.cpp` behind `optimizeMode`. Do not introduce SSA, CFG rewrites, or cross-block data flow here; only recognize block-local integer constants already tracked by the backend and convert eligible `add/sub` patterns into immediate-form instructions.

**Tech Stack:** C++17 compiler implementation, Python 3 unittest regression harness, existing `qemu-aarch64` / `aarch64-linux-gnu-gcc` based verification flow.

---

## File Structure

- Modify: `compiler/src/lir/codegen.cpp`
- Modify: `compiler/tests/test_o1_optimizations.py`
- Modify: `reference/PHASE_B_PROGRESS.md`
- Modify: `docs/superpowers/plans/2026-05-13-phase-b3-immediate-peephole.md`

### Task 1: Add the B3 Red Test

**Files:**
- Modify: `compiler/tests/test_o1_optimizations.py`
- Test: `compiler/tests/test_o1_optimizations.py`

- [x] **Step 1: Add a failing assembly regression test for immediate add/sub**

Append this test to `O1OptimizationAsmTest`:

```python
    def test_small_constant_add_sub_use_immediates(self):
        asm = compile_to_asm(
            """
            int main() {
              int x = getint();
              int a = x + 7;
              int b = x - 9;
              putint(a);
              putch(10);
              putint(b);
              return 0;
            }
            """
        )

        self.assertIn("\tadd w8,w8,#7\n", asm)
        self.assertIn("\tsub w8,w8,#9\n", asm)
```

- [x] **Step 2: Run the targeted test and verify it fails before implementation**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_small_constant_add_sub_use_immediates'
```

Expected: FAIL because `codegen.cpp` still emits register-register integer arithmetic for these cases.

### Task 2: Implement Minimal Immediate Arithmetic Peephole

**Files:**
- Modify: `compiler/src/lir/codegen.cpp`
- Test: `compiler/tests/test_o1_optimizations.py`

- [x] **Step 1: Add a helper for AArch64 add/sub immediate range**

Add a tiny helper near the existing local helpers:

```cpp
static bool fitsAddSubImm(int32_t value) {
    return value >= 0 && value <= 4095;
}
```

- [x] **Step 2: Special-case `Add` and `Sub` in `optimizeMode`**

In `CodeGen::generate`, keep the existing default behavior as fallback, but for integer `Add`/`Sub`:

```cpp
                case Op::Add:
                    if (i.args.empty()) {
                        movImm32(o, 8, i.imm);
                        storeW(o,8,A);
                        if (i.dest > 0) intConsts[i.dest] = i.imm;
                    } else if (optimizeMode && i.args.size() == 2) {
                        auto li = intConsts.find(i.args[0]);
                        auto ri = intConsts.find(i.args[1]);
                        if (ri != intConsts.end() && fitsAddSubImm(ri->second)) {
                            loadW(o, 8, O0);
                            o << "\tadd w8,w8,#" << ri->second << "\n";
                            store1();
                        } else if (li != intConsts.end() && fitsAddSubImm(li->second)) {
                            loadW(o, 8, O1);
                            o << "\tadd w8,w8,#" << li->second << "\n";
                            store1();
                        } else {
                            load2();
                            o << "\tadd w8,w8,w9\n";
                            store1();
                        }
                    } else {
                        load2();
                        o << "\tadd w8,w8,w9\n";
                        store1();
                    }
                    break;
```

For `Sub`, only fold the right-hand constant:

```cpp
                case Op::Sub:
                    if (i.args.size()==1) {
                        loadW(o,8,O0);
                        o << "\tneg w8,w8\n";
                        store1();
                    } else if (optimizeMode) {
                        auto ri = intConsts.find(i.args[1]);
                        if (ri != intConsts.end() && fitsAddSubImm(ri->second)) {
                            loadW(o, 8, O0);
                            o << "\tsub w8,w8,#" << ri->second << "\n";
                            store1();
                        } else {
                            load2();
                            o << "\tsub w8,w8,w9\n";
                            store1();
                        }
                    } else {
                        load2();
                        o << "\tsub w8,w8,w9\n";
                        store1();
                    }
                    break;
```

- [x] **Step 3: Re-run the targeted test and verify it passes**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_small_constant_add_sub_use_immediates'
```

Expected: PASS.

### Task 3: Verify and Record Phase B3 Progress

**Files:**
- Modify: `reference/PHASE_B_PROGRESS.md`
- Modify: `docs/superpowers/plans/2026-05-13-phase-b3-immediate-peephole.md`
- Test: `compiler/tests/test_o1_optimizations.py`
- Test: `compiler/tests/test_o1_harness.py`

- [x] **Step 1: Update the Phase B progress document**

Add a completed B3 item to `reference/PHASE_B_PROGRESS.md` describing immediate add/sub emission for small constants in the existing AArch64 backend.

- [x] **Step 2: Run the focused regression commands**

Run:

```bash
rtk proxy bash -lc 'cd compiler && cmake --build build'
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_harness.py'
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py'
rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/functional/11_add2.sy ../测试样例/functional/functional/13_sub2.sy --compiler-arg -O1 --max-failures 1'
```

Expected: all commands exit 0.

- [x] **Step 3: Mark completed boxes and record observed results in this document**

Record the concrete commands run, their result, and any scope left for the next B3 slice.

## Progress Log

- 2026-05-13: Plan created for the first Phase B3 slice, focused on immediate arithmetic emission inside the existing `-O1` backend.
- 2026-05-13: Added `test_small_constant_add_sub_use_immediates`; the initial red run failed because the backend still emitted `add w8,w8,w9` / `sub w8,w8,w9`.
- 2026-05-13: Implemented AArch64 immediate-form emission for block-local small integer constants in `compiler/src/lir/codegen.cpp`.
- 2026-05-13: Full `test_o1_optimizations.py` exposed a latent failure in `test_immediate_increment_does_not_materialize_one`; root cause was that immediate-specialized users still left behind the constant-def materialization (`movz` + stack store) for the consumed virtual register.
- 2026-05-13: Added a block-local pre-scan (`collectImmediateOnlyIntConsts`) to suppress integer constant definitions that are only consumed by immediate-form `add/sub` or power-of-two `div/rem` lowering.
- 2026-05-13: Verification results:
  - `rtk proxy bash -lc 'cd compiler && cmake --build build'` -> exit 0
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_harness.py'` -> `Ran 1 test ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py'` -> `Ran 5 tests ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/functional/11_add2.sy ../测试样例/functional/functional/13_sub2.sy --compiler-arg -O1 --max-failures 1'` -> `summary: 2/2 passed`
- 2026-05-13: Next B3 slice should continue along the same backend-only path, prioritizing compare-immediate lowering and additional dead constant/load-store cleanup before introducing SSA work.

### Task 4: Add the B3 Compare-Immediate Red Test

**Files:**
- Modify: `compiler/tests/test_o1_optimizations.py`
- Test: `compiler/tests/test_o1_optimizations.py`

- [x] **Step 1: Add a failing regression test for integer compare immediates**

Append this test to `O1OptimizationAsmTest`:

```python
    def test_small_constant_compare_uses_cmp_immediate(self):
        asm = compile_to_asm(
            """
            int main() {
              int i = 0;
              while (i < 10) {
                i = i + 1;
              }
              return i;
            }
            """
        )

        self.assertIn("\tcmp w8,#10\n", asm)
        self.assertNotIn("\tmovz w8, #10\n", asm)
```

- [x] **Step 2: Run the targeted test and verify it fails**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_small_constant_compare_uses_cmp_immediate'
```

Expected: FAIL because the backend still materializes `10` into a virtual register and compares with `cmp w8,w9`.

### Task 5: Implement Compare-Immediate Lowering

**Files:**
- Modify: `compiler/src/lir/codegen.cpp`
- Test: `compiler/tests/test_o1_optimizations.py`

- [x] **Step 1: Add a helper for AArch64 cmp immediate range**

Add a tiny helper near the existing local helpers:

```cpp
static bool fitsCmpImm(int32_t value) {
    return value >= 0 && value <= 4095;
}
```

- [x] **Step 2: Extend the block-local skipped-constant pre-scan**

In `collectImmediateOnlyIntConsts`, recognize the right-hand constant input of integer compare ops when it fits the cmp-immediate form:

```cpp
            } else if ((instr.op == Op::IEq || instr.op == Op::INe ||
                        instr.op == Op::ILt || instr.op == Op::ILe ||
                        instr.op == Op::IGt || instr.op == Op::IGe) &&
                       ri != seenConsts.end() && fitsCmpImm(ri->second)) {
                immediateUseCount[instr.args[1]]++;
            }
```

- [x] **Step 3: Lower integer compares to `cmp ... #imm` when possible**

Replace the current integer compare cases with a shared helper that keeps the old fallback:

```cpp
                auto emitIntCmp = [&](const char* cond) {
                    if (optimizeMode && i.args.size() == 2) {
                        auto ri = intConsts.find(i.args[1]);
                        if (ri != intConsts.end() && fitsCmpImm(ri->second)) {
                            loadW(o, 8, O0);
                            o << "\tcmp w8,#" << ri->second << "\n\tcset w8," << cond << "\n";
                            store1();
                            return;
                        }
                    }
                    load2();
                    o << "\tcmp w8,w9\n\tcset w8," << cond << "\n";
                    store1();
                };
```

Then use it for:

```cpp
                case Op::IEq: emitIntCmp("eq"); break;
                case Op::INe: emitIntCmp("ne"); break;
                case Op::ILt: emitIntCmp("lt"); break;
                case Op::ILe: emitIntCmp("le"); break;
                case Op::IGt: emitIntCmp("gt"); break;
                case Op::IGe: emitIntCmp("ge"); break;
```

- [x] **Step 4: Re-run the targeted test and verify it passes**

Run:

```bash
rtk proxy bash -lc 'cd compiler && cmake --build build'
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_small_constant_compare_uses_cmp_immediate'
```

Expected: both commands exit 0.

### Task 6: Verify and Record the Second B3 Slice

**Files:**
- Modify: `reference/PHASE_B_PROGRESS.md`
- Modify: `docs/superpowers/plans/2026-05-13-phase-b3-immediate-peephole.md`
- Test: `compiler/tests/test_o1_optimizations.py`
- Test: `compiler/tests/test_o1_harness.py`

- [x] **Step 1: Update the Phase B progress document**

Add the compare-immediate result to the B3 section in `reference/PHASE_B_PROGRESS.md`.

- [x] **Step 2: Run focused regression coverage**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_harness.py'
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py'
rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/functional/21_if_test2.sy ../测试样例/functional/functional/26_while_test1.sy --compiler-arg -O1 --max-failures 1'
```

Expected: all commands exit 0.

- [x] **Step 3: Mark completed boxes and record the observed outputs**

Record the exact verification results and note the next B3 target after compare-immediate lowering.

## Task 4-6 Progress Log

- 2026-05-13: Added `test_small_constant_compare_uses_cmp_immediate`; the red run failed because the backend still emitted `movz w8, #10`, stored it to the frame, and then compared with `cmp w8,w9`.
- 2026-05-13: Added `fitsCmpImm`, extended `collectImmediateOnlyIntConsts`, and introduced `emitIntCmp` so integer compares can use `cmp w8,#imm` when the right-hand side is a tracked small constant.
- 2026-05-13: Targeted verification:
  - `rtk proxy bash -lc 'cd compiler && cmake --build build'` -> exit 0
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_small_constant_compare_uses_cmp_immediate'` -> `Ran 1 test ... OK`
- 2026-05-13: Focused regression verification:
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_harness.py'` -> `Ran 1 test ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py'` -> `Ran 6 tests ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/functional/21_if_test2.sy ../测试样例/functional/functional/26_while_test1.sy --compiler-arg -O1 --max-failures 1'` -> `summary: 2/2 passed`
- 2026-05-13: Next B3 slice should target redundant load/store cleanup around these immediate-lowered expressions before splitting out a dedicated B4 lightweight register-cache plan.

### Task 7: Add the Compare-Branch Fusion Red Test

**Files:**
- Modify: `compiler/tests/test_o1_optimizations.py`
- Test: `compiler/tests/test_o1_optimizations.py`

- [x] **Step 1: Add a failing regression test for compare-to-branch fusion**

Append this test to `O1OptimizationAsmTest`:

```python
    def test_compare_result_branch_is_fused(self):
        asm = compile_to_asm(
            """
            int main() {
              int i = 0;
              while (i < 10) {
                i = i + 1;
              }
              return i;
            }
            """
        )

        self.assertIn("\tb.ge .Lmain_while.end2\n", asm)
        self.assertNotIn("\tcset w8,lt\n", asm)
```

- [x] **Step 2: Run the targeted test and verify it fails**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_compare_result_branch_is_fused'
```

Expected: FAIL because the backend still materializes compare results with `cset` and then branches on the temporary boolean.

### Task 8: Implement Integer Compare/Branch Fusion

**Files:**
- Modify: `compiler/src/lir/codegen.cpp`
- Test: `compiler/tests/test_o1_optimizations.py`

- [x] **Step 1: Add helpers for block use-count and inverted integer branch conditions**

Add small helpers near the existing local helpers:

```cpp
static std::unordered_map<int, int> collectUseCount(const BasicBlock& block) {
    std::unordered_map<int, int> useCount;
    for (const auto& instr : block.instrs) {
        for (int arg : instr.args) useCount[arg]++;
    }
    return useCount;
}

static const char* invertIntCond(Op op) {
    switch (op) {
    case Op::IEq: return "ne";
    case Op::INe: return "eq";
    case Op::ILt: return "ge";
    case Op::ILe: return "gt";
    case Op::IGt: return "le";
    case Op::IGe: return "lt";
    default: return nullptr;
    }
}
```

- [x] **Step 2: Switch block emission to indexed iteration and detect fusible compare users**

Inside each basic block, collect `useCount` once and iterate with an index so you can inspect the next instruction:

```cpp
            auto useCount = collectUseCount(bb);
            for (size_t idx = 0; idx < bb.instrs.size(); ++idx) {
                auto& i = bb.instrs[idx];
                const Instr* nextInstr = idx + 1 < bb.instrs.size() ? &bb.instrs[idx + 1] : nullptr;
                bool fuseCompareBranch = false;
                if (optimizeMode && nextInstr && i.dest > 0 &&
                    (i.op == Op::IEq || i.op == Op::INe || i.op == Op::ILt ||
                     i.op == Op::ILe || i.op == Op::IGt || i.op == Op::IGe) &&
                    nextInstr->op == Op::CondBr && nextInstr->args.size() == 1 &&
                    nextInstr->args[0] == i.dest && useCount[i.dest] == 1) {
                    fuseCompareBranch = true;
                }
```

- [x] **Step 3: Emit compare flags without `cset/store`, then let `CondBr` branch directly**

For fusible integer compares, emit only the compare flags:

```cpp
                auto emitRawIntCmp = [&]() {
                    auto ri = intConsts.find(i.args[1]);
                    if (optimizeMode && ri != intConsts.end() && fitsCmpImm(ri->second)) {
                        loadW(o, 8, O0);
                        o << "\tcmp w8,#" << ri->second << "\n";
                    } else {
                        load2();
                        o << "\tcmp w8,w9\n";
                    }
                };
```

Then in the integer compare cases:

```cpp
                case Op::ILt:
                    if (fuseCompareBranch) {
                        emitRawIntCmp();
                    } else {
                        emitIntCmp("lt");
                    }
                    break;
```

Apply the same pattern to the other integer compare ops.

In `case Op::CondBr`, before the existing zero-compare fallback, detect the fused predecessor:

```cpp
                    if (optimizeMode && idx > 0) {
                        auto& prev = bb.instrs[idx - 1];
                        const char* inv = invertIntCond(prev.op);
                        if (inv && prev.dest > 0 && i.args.size() == 1 &&
                            i.args[0] == prev.dest && useCount[prev.dest] == 1) {
                            o << "\tb." << inv << " " << labelFor(f.name, i.strVal) << "\n";
                            o << "\tb " << labelFor(f.name, i.label) << "\n";
                            break;
                        }
                    }
```

- [x] **Step 4: Re-run the targeted test and verify it passes**

Run:

```bash
rtk proxy bash -lc 'cd compiler && cmake --build build'
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_compare_result_branch_is_fused'
```

Expected: both commands exit 0.

### Task 9: Verify and Record the Third B3 Slice

**Files:**
- Modify: `reference/PHASE_B_PROGRESS.md`
- Modify: `docs/superpowers/plans/2026-05-13-phase-b3-immediate-peephole.md`
- Test: `compiler/tests/test_o1_optimizations.py`
- Test: `compiler/tests/test_o1_harness.py`

- [x] **Step 1: Update the Phase B progress document**

Extend the B3 result summary to mention direct integer compare/branch fusion.

- [x] **Step 2: Run focused regression coverage**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_harness.py'
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py'
rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/functional/21_if_test2.sy ../测试样例/functional/functional/26_while_test1.sy ../测试样例/functional/functional/29_break.sy --compiler-arg -O1 --max-failures 1'
```

Expected: all commands exit 0.

- [x] **Step 3: Mark completed boxes and record the observed outputs**

Record the exact verification results and the next B3 cleanup target after branch fusion.

## Task 7-9 Progress Log

- 2026-05-13: Added `test_compare_result_branch_is_fused`; the red run failed because the backend still emitted `cset w8,lt`, stored the boolean, then reloaded it for `CondBr`.
- 2026-05-13: Added `collectUseCount` and `invertIntCond`, switched block emission to indexed iteration, and taught integer compare ops to emit raw flags when their result is consumed only by the next `CondBr`.
- 2026-05-13: Updated `CondBr` lowering so the fused integer-compare path branches directly with the inverted false-edge condition and falls back to the previous zero-compare path otherwise.
- 2026-05-13: Targeted verification:
  - `rtk proxy bash -lc 'cd compiler && cmake --build build'` -> exit 0
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_compare_result_branch_is_fused'` -> `Ran 1 test ... OK`
- 2026-05-13: Focused regression verification:
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_harness.py'` -> `Ran 1 test ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py'` -> `Ran 7 tests ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/functional/21_if_test2.sy ../测试样例/functional/functional/26_while_test1.sy ../测试样例/functional/functional/29_break.sy --compiler-arg -O1 --max-failures 1'` -> `summary: 3/3 passed`
- 2026-05-13: Next B3 slice should focus on reducing redundant stack traffic around local temporaries; once that backend-local cleanup stabilizes, Phase B3 can be closed and the next stage can split toward a lightweight register-cache / forwarding plan.

### Task 10: Add the Producer-to-Store Fusion Red Test

**Files:**
- Modify: `compiler/tests/test_o1_optimizations.py`
- Test: `compiler/tests/test_o1_optimizations.py`

- [x] **Step 1: Add a failing regression test for single-use add followed by store**

Append this test to `O1OptimizationAsmTest`:

```python
    def test_single_use_add_followed_by_store_skips_temp_spill(self):
        asm = compile_to_asm(
            """
            int main() {
              int i = 0;
              i = i + 1;
              return i;
            }
            """
        )

        self.assertIn(
            "\tadd w8,w8,#1\n"
            "\tsub x17, x29, #8\n"
            "\tldr x9, [x17]\n"
            "\tstr w8, [x9]\n",
            asm,
        )
```

- [x] **Step 2: Run the targeted test and verify it fails**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_single_use_add_followed_by_store_skips_temp_spill'
```

Expected: FAIL because the backend still spills the add result to a temporary frame slot before reloading it for `Store`.

### Task 11: Implement Producer-to-Store Fusion

**Files:**
- Modify: `compiler/src/lir/codegen.cpp`
- Test: `compiler/tests/test_o1_optimizations.py`

- [x] **Step 1: Add a helper that recognizes scalar producers usable by a following `Store`**

Add a small helper near the other backend helpers:

```cpp
static bool producesScalarInReg(const Instr& instr) {
    if (instr.type.isArray()) return false;
    switch (instr.op) {
    case Op::Add: case Op::Sub: case Op::Mul: case Op::SDiv: case Op::SRem:
    case Op::FAdd: case Op::FSub: case Op::FMul: case Op::FDiv:
    case Op::IEq: case Op::INe: case Op::ILt: case Op::ILe: case Op::IGt: case Op::IGe:
    case Op::FEq: case Op::FNe: case Op::FLt: case Op::FLe: case Op::FGt: case Op::FGe:
    case Op::Load: case Op::SIToFP: case Op::FPToSI:
        return true;
    default:
        return false;
    }
}
```

- [x] **Step 2: Detect fusible producer/store pairs in the block loop**

Inside the indexed block walk, compute a `fuseValueStore` flag for the current producer:

```cpp
                bool fuseValueStore = false;
                if (optimizeMode && nextInstr && i.dest > 0 && producesScalarInReg(i) &&
                    nextInstr->op == Op::Store && nextInstr->args.size() == 2 &&
                    nextInstr->args[1] == i.dest && useCount[i.dest] == 1) {
                    fuseValueStore = true;
                }
```

Also add small wrappers:

```cpp
                auto maybeStore1 = [&]() { if (!fuseValueStore) store1(); };
                auto maybeStore1f = [&]() { if (!fuseValueStore) store1f(); };
```

- [x] **Step 3: Skip temporary spills for fusible producers and let `Store` consume the live register**

Replace `store1()` / `store1f()` in the supported scalar producer cases with `maybeStore1()` / `maybeStore1f()`.

In `case Op::Store`, detect whether the immediately previous instruction fused into this store:

```cpp
                    bool consumeFusedValue = false;
                    const Instr* prevInstr = idx > 0 ? &bb.instrs[idx - 1] : nullptr;
                    if (optimizeMode && prevInstr && prevInstr->dest > 0 &&
                        producesScalarInReg(*prevInstr) && i.args.size() == 2 &&
                        i.args[1] == prevInstr->dest && useCount[prevInstr->dest] == 1) {
                        consumeFusedValue = true;
                    }
```

Then keep the address load, but skip the value reload when fused:

```cpp
                    load(o, 9, O0);
                    if (i.type.prim == common::PrimType::Float) {
                        if (!consumeFusedValue) loadF(o, 8, O1);
                        o << "\tstr s8, [x9]\n";
                    } else {
                        if (!consumeFusedValue) loadW(o, 8, O1);
                        o << "\tstr w8, [x9]\n";
                    }
```

- [x] **Step 4: Re-run the targeted test and verify it passes**

Run:

```bash
rtk proxy bash -lc 'cd compiler && cmake --build build'
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_single_use_add_followed_by_store_skips_temp_spill'
```

Expected: both commands exit 0.

### Task 12: Verify and Record the Fourth B3 Slice

**Files:**
- Modify: `reference/PHASE_B_PROGRESS.md`
- Modify: `docs/superpowers/plans/2026-05-13-phase-b3-immediate-peephole.md`
- Test: `compiler/tests/test_o1_optimizations.py`
- Test: `compiler/tests/test_o1_harness.py`

- [x] **Step 1: Update the Phase B progress document**

Extend the B3 result summary to mention reduced temporary spills for direct producer-to-store chains.

- [x] **Step 2: Run focused regression coverage**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_harness.py'
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py'
rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/functional/10_var_defn_func.sy ../测试样例/functional/functional/26_while_test1.sy ../测试样例/functional/functional/29_break.sy --compiler-arg -O1 --max-failures 1'
```

Expected: all commands exit 0.

- [x] **Step 3: Mark completed boxes and record the observed outputs**

Record the exact verification results and decide whether B3 is ready to close after this slice.

## Task 10-12 Progress Log

- 2026-05-13: Added `test_single_use_add_followed_by_store_skips_temp_spill`; the red run failed because the backend still spilled the `add` result to a temporary frame slot and reloaded it for `Store`.
- 2026-05-13: Added `producesScalarInReg`, `fuseValueStore`, and `consumeFusedValue` so single-use scalar producers can skip the temporary stack spill when their only consumer is the immediately following `Store`.
- 2026-05-13: Extended the same fusion path across integer/float arithmetic, scalar `Load`, and scalar conversion ops, while keeping the old spill path as the fallback for non-fusible cases.
- 2026-05-13: Targeted verification:
  - `rtk proxy bash -lc 'cd compiler && cmake --build build'` -> exit 0
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py O1OptimizationAsmTest.test_single_use_add_followed_by_store_skips_temp_spill'` -> `Ran 1 test ... OK`
- 2026-05-13: Focused regression verification:
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_harness.py'` -> `Ran 1 test ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py'` -> `Ran 8 tests ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/functional/10_var_defn_func.sy ../测试样例/functional/functional/26_while_test1.sy ../测试样例/functional/functional/29_break.sy --compiler-arg -O1 --max-failures 1'` -> `summary: 3/3 passed`
- 2026-05-13: B3 now covers immediate arithmetic, compare-immediate lowering, compare/branch fusion, and immediate producer-to-store spill cleanup; the remaining work is no longer “single-rule peephole”, so the next stage should split into a dedicated B4 lightweight forwarding plan.
