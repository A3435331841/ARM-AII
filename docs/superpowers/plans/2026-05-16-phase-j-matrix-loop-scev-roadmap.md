# Phase J Matrix / Loop SCEV Roadmap Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development when independent implementation agents are explicitly requested; otherwise use superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Turn the current `-O1` optimization work from isolated peepholes into a linked matrix/address/loop optimization program, then continue into recursion and bitwise families without stopping between phases.

**Architecture:** Phase J builds a small loop/SCEV analysis layer on top of the current HIR CFG analysis, then uses it to saturate address recurrences, promote loop-local memory RMW values, recognize loop idioms/fusion opportunities, and close the gap in AArch64 lowering. Phase K handles recursion and bitwise/rotate families after the matrix cluster is materially improved. Phase L adds controlled unroll/vectorize-lite only after loop/address/value forms are canonical enough to make it worthwhile.

**Tech Stack:** C++17 compiler implementation in `compiler/src/opt/pass_manager.cpp` and `compiler/src/lir/codegen.cpp`; Python unittest harness in `compiler/tests/test_o1_optimizations.py`; benchmark driver `compiler/tests/bench_cases.py`; documentation in `reference/PHASE_I_PROGRESS.md` and this plan file.

---

## Evidence Baseline

Current grouped performance evidence shows the dominant drag is the P1 matrix/address/loop cluster, not a single crypto hotspot:

| Family / Case | Current symptom | Primary missing compiler capability |
|---|---|---|
| `01_mm`, `matmul` | huge gap vs O2/O3, inner loops still heavy in address math and memory RMW | SCEV-lite address recurrence, scalar accumulator promotion, `madd`/direct memory lowering |
| `many_mat_cal` | timeout-like behavior, repeated same-shape matrix loops | fill idiom, loop fusion, address recurrence, RMW localization |
| `transpose`, `sl` | extreme address/stride overhead | 2D/3D affine address recurrence and LICM |
| `h-5`, `h-8` | runtime divide remains where unavoidable, but address loops still expensive | address recurrence, LICM, local accumulator cleanup |
| `h-1` | deep tail recursion | structural tail recursion elimination |
| `crypto`, `crc` | bitwise/rotate helpers and fixed trip loops still costly | bit loop idiom rewrite, rotate idiom, controlled unroll |

Reference projects inform the plan as follows:

- `T202500000205464-2455`: main lesson is pipeline linkage: `CanonicalizeLoop -> LICM -> SCEV -> Vectorize -> ARM StrengthReduct/PostIncr/RegAlloc`, not one isolated pass.
- `arm_136`: main reusable ideas are structural `array_recurrence`, local zero/load forwarding, bit loop idiom recognition, and tail recursion rewrite. No sample/function/path-specific logic may be copied.

## Phase Boundaries

- Do not modify `arm_136/` or `T202500000205464-2455/`.
- Do not refresh or dirty `benchmarks/latest` during routine development.
- Do not trigger optimizations from sample names, function names, variable names, source paths, or reference project paths.
- Do not roll back a general optimization only because one quick run is noisy. Investigate correctness and linked effects first.
- Each phase must update this plan and `reference/PHASE_I_PROGRESS.md` or the next phase progress document with real evidence.

## Global Verification Commands

Use these commands as phase gates, all through `rtk`:

```bash
rtk proxy bash -lc 'cd compiler && python3 -m unittest tests.test_o1_optimizations.O1OptimizationAsmTest'
rtk proxy bash -lc 'cmake --build /tmp/arm_xjx_build && cp /tmp/arm_xjx_build/compiler compiler/build/compiler'
rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/functional/*.sy --compiler-arg -O1'
rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/h_functional/*.sy --compiler-arg -O1'
```

Matrix-cluster quick benchmark template:

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/bench_cases.py --repeat 1 --modes ours o2 o3 --compiler-arg -O1 --output-dir ../benchmarks/<phase_dir> ../测试样例/performance/01_mm1.sy ../测试样例/performance/matmul1.sy ../测试样例/performance/many_mat_cal-1.sy ../测试样例/performance/transpose0.sy ../测试样例/performance/sl1.sy ../测试样例/performance/h-5-01.sy'
```

Regression anchor quick benchmark template:

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/bench_cases.py --repeat 1 --modes ours --compiler-arg -O1 --baseline-dir ../benchmarks/latest --output-dir ../benchmarks/<phase_dir> ../测试样例/performance/crypto-1.sy ../测试样例/performance/crc1.sy ../测试样例/performance/conv2d-1.sy ../测试样例/performance/fft0.sy'
```

---

## Task J0: Close Current I4 Div/Bit Work

**Files:**
- Modify: `reference/PHASE_I_PROGRESS.md`
- Modify: `docs/superpowers/plans/2026-05-15-phase-i4-const-divrem-and-bit-test.md`
- Test: `compiler/tests/test_o1_optimizations.py`

- [x] **Step 1: Verify current div/rem and `%2` bit-test targeted tests**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 -m unittest tests.test_o1_optimizations.O1OptimizationAsmTest.test_mod_two_compare_branch_uses_bit_test tests.test_o1_optimizations.O1OptimizationAsmTest.test_general_non_power_of_two_divrem_avoid_sdiv tests.test_o1_optimizations.O1OptimizationAsmTest.test_general_non_power_of_two_divrem_preserve_signed_semantics'
```

Expected: `Ran 3 tests ... OK`.

- [x] **Step 2: Rebuild from writable build tree**

Run:

```bash
rtk proxy bash -lc 'cmake --build /tmp/arm_xjx_build && cp /tmp/arm_xjx_build/compiler compiler/build/compiler'
```

Expected: compiler builds and the copied harness binary is current.

- [x] **Step 3: Run fresh functional suites**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/functional/*.sy --compiler-arg -O1'
rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/h_functional/*.sy --compiler-arg -O1'
```

Expected: `100/100 passed` and `40/40 passed`.

- [x] **Step 4: Run P1 quick with current code**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/bench_cases.py --repeat 1 --modes ours o2 o3 --compiler-arg -O1 --output-dir ../benchmarks/j0_divbit_audit ../测试样例/performance/01_mm1.sy ../测试样例/performance/matmul1.sy ../测试样例/performance/many_mat_cal-1.sy ../测试样例/performance/transpose0.sy ../测试样例/performance/sl1.sy ../测试样例/performance/h-5-01.sy'
```

Expected: scoreboard generated in `benchmarks/j0_divbit_audit/`.

- [x] **Step 5: Update documentation**

Record real commands, results, and conclusion in:

- `reference/PHASE_I_PROGRESS.md`
- `docs/superpowers/plans/2026-05-15-phase-i4-const-divrem-and-bit-test.md`
- this plan's execution log

## Task J1: LoopDescriptor and SCEV-lite Analysis Foundation

**Files:**
- Modify: `compiler/src/opt/pass_manager.cpp`
- Modify: `compiler/tests/test_o1_optimizations.py`
- Modify: `reference/PHASE_I_PROGRESS.md`
- Modify: this plan file

- [x] **Step 1: Add failing analysis/behavior tests**

Add tests that require current optimization infrastructure to distinguish:

- reachable vs unreachable CFG edges in loop analysis
- single-latch canonical loops vs multi-latch loops
- positive constant step induction
- affine index `base + coeff * iv + invariant + const`
- rejection when loop contains calls or unknown stores

Initial tests should fail because no reusable SCEV-lite descriptor exists or existing reductions do not expose the required behavior.

- [x] **Step 2: Implement local analysis structs**

In `pass_manager.cpp`, add internal-only helpers near existing CFG/loop helpers:

- `LoopDescriptor`
- `AffineExprLite`
- `MemoryEffectSummary`
- `collectCanonicalLoops`
- `tryBuildAffineExprLite`
- `isLoopInvariantValueLite`

Keep them private to the file for now. Do not split files until the interface stabilizes.

- [x] **Step 3: Integrate with existing passes without changing behavior**

Wire J1 helpers into existing `reduceLinearLoopGeps` as optional analysis input, but keep old behavior active. This should make tests inspectable without broad behavior change.

- [x] **Step 4: Verify**

Run targeted tests, full O1 optimization unittest class, build, and functional suites.

## Task J2: Affine Address Recurrence Saturation

**Files:**
- Modify: `compiler/src/opt/pass_manager.cpp`
- Modify: `compiler/tests/test_o1_optimizations.py`
- Possibly modify: `compiler/src/lir/codegen.cpp` only if new HIR shapes expose missed lowering

- [x] **Step 1: Add failing tests for 2D and 3D address loops**

Test shapes:

- `A[i * stride + j]` inside inner `j` loop
- `A[i * plane + j * row + k]` inside inner `k` loop
- invariant runtime stride but constant element size
- negative guard: unknown store/call in loop rejects transformation

- [x] **Step 2: Extend `reduceOneLinearLoopGep` and `reduceOneMemoryLinearLoopGep`**

Use `LoopDescriptor` and `AffineExprLite` to create preheader row base and loop-carried address phi where safe.

- [x] **Step 3: Saturate boundedly**

Keep the existing bounded driver idea: cap passes per function and recompute CFG/dominance between rewrites.

- [x] **Step 4: Verify asm and quick performance**

Expected asm evidence: fewer inner-loop `mul`/`lsl`/GEP spills in `01_mm1`, `transpose0`, `sl1`, `h-5-01`.

## Task J3: Loop-local RMW Accumulator and Zero-forwarding

**Files:**
- Modify: `compiler/src/opt/pass_manager.cpp`
- Modify: `compiler/tests/test_o1_optimizations.py`

- [x] **Step 1: Add failing tests for exact-address RMW**

Test shapes:

- `acc = load(addr); acc = acc + x; store(addr, acc)` in a loop
- same exact affine address across loop body
- dominating zero store before loop converts first load to zero
- rejection when another store may alias the same base
- rejection when loop contains call/syscall

- [x] **Step 2: Implement `promoteLoopLocalRmwAccumulators`**

For single-latch canonical loops with no calls and no aliasing stores, rewrite exact-address memory recurrence into scalar phi/update/store-after-loop.

- [x] **Step 3: Integrate with existing cleanup**

Run before/after:

- `simplifyBlockLocalScalarComputations`
- `splitBlockLocalRmwGepAddresses`
- `eliminateDeadScalarComputations`

- [x] **Step 4: Verify with matrix quick**

Expected performance target: material improvement on `01_mm1`, `matmul1`, and possibly `many_mat_cal-1` timeout behavior.

## Task J4: Fill Idioms and Strict Loop Fusion

**Files:**
- Modify: `compiler/src/opt/pass_manager.cpp`
- Modify: `compiler/tests/test_o1_optimizations.py`
- Modify: `compiler/src/hir/hir.h` only if the existing `MemSet` op needs shape correction
- Modify: `compiler/src/lir/codegen.cpp` only for `MemSet` lowering or memory-barrier bookkeeping

- [x] **Step 1: Add failing nested dynamic fill tests**

Test shapes:

- source-level nested row fill with runtime bound:

```c
int a[8][8];
int main() {
  int T = getint();
  int i = 0;
  while (i < T) {
    if (i >= T / 2) {
      int j = 0;
      while (j < T) {
        a[i][j] = -1;
        j = j + 1;
      }
    }
    i = i + 1;
  }
  putint(a[T / 2][0]);
  putch(32);
  putint(a[T - 1][T - 1]);
  putch(10);
  return 0;
}
```

Expected initial red: asm lacks `bl memset`.

- HIR harness with the post-mem2reg shape observed in `many_mat_cal`: layered row `GEP(base, i * row_stride)` followed by final `GEP(row_base, j_phi_or_j_load)` and `Store(..., -1)`.
- negative source test: non-byte-repeat fill such as `16909060` must not lower to `memset`.

- [x] **Step 2: Implement dynamic byte-pattern fill recognition**

Generalize the current dynamic zero-fill recognizers:

- accept final contiguous `GEP` after address-prefix instructions rather than requiring the final `GEP` to be the only `GEP`;
- accept loop induction either as SSA phi value or as a load from the loop-local index slot;
- accept repeated-byte int fills (`0`, `-1`, `0x01010101`, etc.);
- emit `MemZero` for byte `0`, otherwise `MemSet(base, byte_count, fill_byte)`;
- clone only pre-final-address prefix instructions into the generated memory block and remap cloned registers;
- reject calls/syscalls, extra stores, non-contiguous final indexing, non-unit step, unknown fill values, and nonzero init index.

- [x] **Step 3: Add failing strict loop-fusion tests**

Test shapes:

- consecutive same-bound canonical loops writing disjoint arrays:

```c
while (i < n) { A[i] = B[i] + 1; i = i + 1; }
while (j < n) { C[j] = D[j] - 1; j = j + 1; }
```

Expected after fusion: one loop header/body pair for the two bodies, not two separate same-bound loops.

- consecutive same-bound loops where second reads the first loop's just-written array must not fuse unless every read is same-iteration and can be proven safe.
- mismatched bounds, mismatched step, body calls/syscalls, and extra unknown stores must reject.

- [x] **Step 4: Implement strict fusion**

Use the J1/J2 canonical loop descriptors instead of ad hoc labels:

- only adjacent preheader/header/body/exit simple loops;
- same runtime bound or same immediate bound, same zero init, same positive unit step;
- single latch, no early exits, no calls/syscalls;
- first loop exit must branch directly to second loop preheader/header with no side effects between;
- memory independence is required for first version: disjoint exact bases or write-only different final addresses; no fusion if second loop may read a first-loop write.

- [x] **Step 5: Verify many-matrix family**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 -m unittest tests.test_o1_optimizations.O1OptimizationAsmTest.test_nested_dynamic_byte_pattern_fill_loop_becomes_memset tests.test_o1_optimizations.O1OptimizationAsmTest.test_nested_dynamic_byte_pattern_fill_memset_preserves_runtime tests.test_o1_optimizations.O1OptimizationAsmTest.test_non_byte_pattern_fill_loop_is_not_rewritten_to_memset'
rtk proxy bash -lc 'cmake --build /tmp/arm_xjx_build && cp /tmp/arm_xjx_build/compiler compiler/build/compiler'
rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/functional/*.sy --compiler-arg -O1'
rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/h_functional/*.sy --compiler-arg -O1'
rtk proxy bash -lc 'cd compiler && python3 tests/bench_cases.py --repeat 1 --modes ours o2 o3 --compiler-arg -O1 --output-dir ../benchmarks/j4_fill_fusion_quick ../测试样例/performance/01_mm1.sy ../测试样例/performance/matmul1.sy ../测试样例/performance/many_mat_cal-1.sy ../测试样例/performance/transpose0.sy ../测试样例/performance/sl1.sy ../测试样例/performance/h-5-01.sy'
```

Expected target: `many_mat_cal-1` should stop timing out or materially reduce runtime. If it still times out, inspect asm to confirm whether row `memset` is present; continue to fusion/backend closure rather than reverting a correct general fill idiom.

## Task J5: Backend Addressing and Instruction Selection Closure

**Files:**
- Modify: `compiler/src/lir/codegen.cpp`
- Modify: `compiler/tests/test_o1_optimizations.py`

- [x] **Step 1: Add failing asm tests**

Test for:

- direct load/store with immediate offset
- direct load/store with scaled register offset
- `mul + add` to `madd`
- `mul + sub` to `msub`
- no reload from virtual stack slot when a fused load already has the value live

- [x] **Step 2: Extend direct memory lowering**

Keep semantics identical to current GEP lowering:

- preserve current 32-bit index extension behavior;
- use immediate offset only when the byte offset is in AArch64 addressing range and aligned;
- use scaled register offset only when it exactly matches the old `index * 4` int-element address;
- keep fallback lowering for all uncertain cases.

- [x] **Step 3: Extend `madd/msub` fusion**

Make it work across existing fused-load and const-multiply paths:

- fuse `Add(Mul(a,b), c)` and `Sub(c, Mul(a,b))` when both multiplicands are live in registers or cheaply loadable;
- prefer `madd/msub` only when it removes an actual `mul` plus add/sub chain;
- reject overflow-sensitive rewrites beyond normal two's-complement instruction equivalence.

- [x] **Step 4: Verify anchors**

Run matrix quick and regression anchors. Do not regress `conv2d`, `fft`, or `huffman`; keep any mixed quick results unless correctness fails and inspect linked effects before deciding.

## Task J6: Phase J Audit

**Files:**
- Modify: `reference/PHASE_I_PROGRESS.md` or create `reference/PHASE_J_PROGRESS.md` if Phase I is closed
- Modify: this plan file

- [x] **Step 1: Run full O1 optimization tests**

```bash
rtk proxy bash -lc 'cd compiler && python3 -m unittest tests.test_o1_optimizations.O1OptimizationAsmTest'
```

- [x] **Step 2: Run functional and h_functional suites**

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/functional/*.sy --compiler-arg -O1'
rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/h_functional/*.sy --compiler-arg -O1'
```

- [x] **Step 3: Run P1 matrix quick triplet**

Use `--modes ours o2 o3`; write to a new `benchmarks/j6_phase_audit_matrix` directory, not `benchmarks/latest`.

- [x] **Step 4: Run anchor regression quick**

Run `crypto-1`, `crc1`, `conv2d-1`, `fft0`, and one `huffman` case. Use cached baseline when enough, but run triplet if the comparison table needs fresh O2/O3 columns.

- [x] **Step 5: Inspect representative asm**

Check:

- `many_mat_cal-1`: row fill emits `bl memset`; hot loops have fewer final-index stores.
- `01_mm1` / `matmul1`: inner loop address math and RMW memory traffic.
- `transpose0` / `sl1`: inner-loop stride addressing.
- anchors: no new `sdiv`, no loss of known direct-memory lowering.

- [x] **Step 6: Document next phase seed**

Close Phase J in the progress doc and seed Phase K. Do not ask whether to continue; proceed into K1 unless a real blocker remains.

## Task K1: Tail Recursion Elimination

**Files:**
- Modify: `compiler/src/opt/pass_manager.cpp`
- Modify: `compiler/tests/test_o1_optimizations.py`

- [ ] Implement structural self-tail-call rewrite: update parameter slots/SSA temps, jump to function entry loop, preserve return semantics.
- [ ] Target `h-1` family without matching names.
- [ ] Verify recursive negative cases are rejected.

## Task K2: Bit Loop and Rotate Cluster

**Files:**
- Modify: `compiler/src/opt/pass_manager.cpp`
- Modify: `compiler/src/lir/codegen.cpp`
- Modify: `compiler/tests/test_o1_optimizations.py`

- [ ] Strengthen `_and/_or/_xor` style bit-loop recognition structurally.
- [ ] Recognize rotate idiom `x * 2^k + x % 2^k` and lower to efficient shift/or or `extr` where supported.
- [ ] Run `crypto/crc/huffman` focused quick and ensure huffman remains strong.

## Task L1: Controlled Unroll / Vectorize-lite

**Files:**
- Modify: `compiler/src/opt/pass_manager.cpp`
- Possibly modify: `compiler/src/lir/codegen.cpp`
- Modify: `compiler/tests/test_o1_optimizations.py`

- [ ] Add fixed-trip small-loop unroll for loops with no calls and safe memory effects.
- [ ] Add a narrow NEON/vector-lite path only for contiguous i32 loops with clear non-aliasing.
- [ ] Validate on matrix elementwise loops after J phases have canonicalized addresses.

## Execution Log

- 2026-05-16: Plan created. Next immediate action is Task J0 fresh verification and documentation closeout.
- 2026-05-16: Task J0 completed. Targeted div/rem/bit tests passed (`Ran 3 tests in 1.212s`), writable build passed, public functional passed `100/100`, hidden functional passed `40/40`. `benchmarks/j0_divbit_audit` was generated; the bench command returned non-zero because `many_mat_cal-1` timed out under ours at 60007.120 ms while O2/O3 completed at 36966.486/37918.662 ms. This confirms the next work should stay on the linked matrix/address/value/fusion plan rather than isolated div/rem work.
- 2026-05-16: Task J1 completed. Added `LoopSCEVPreview` / `AffineExprPreview` test structs and `previewLoopSCEVForTesting`, backed by internal `LoopDescriptor`, `AffineExprLite`, `collectCanonicalLoops`, side-effect summary, and parameter-aware invariant detection. Fresh validation: the two new J1 tests passed, CFG/linear-GEP related slice passed (`Ran 7 tests in 64.147s`), writable build passed, public functional passed `100/100`, hidden functional passed `40/40`.
- 2026-05-16: Task J2 completed for the current address-recurrence slice. Added runtime-stride and 3D affine GEP tests. Extended affine analysis to treat loop-invariant products as invariant terms, added function-parameter base support in `reduceOneLinearLoopGep`, and kept old matcher fallback when the SCEV descriptor is not available. Validation: J1/J2 related slice passed (`Ran 8 tests in 58.004s`), writable build passed, public functional passed `100/100`, hidden functional passed `40/40`. `benchmarks/j2_runtime_stride_quick`: `01_mm1` 40829.223 ms, `transpose0` 10547.566 ms, `sl1` 26797.077 ms, `h-5-01` 33018.316 ms.
- 2026-05-16: Task J3 completed for the current loop-local RMW slice. Fixed loop-header scalar-promotion alias propagation so body next-index expressions no longer reference deleted header load regs, added `promoteLoopLocalRmwAccumulators`, and covered both body-local GEP and LICM-preheader address forms. Added exact-address RMW promotion, preheader store/zero-forwarding, and extra-store negative guard tests. Validation: J1/J2/J3 related slice passed (`Ran 11 tests in 82.384s`), writable build passed, public functional passed `100/100`, hidden functional passed `40/40`. `benchmarks/j3_rmw_accum_quick`: `01_mm1` 44961.481 ms vs O2/O3 11170.481/9006.381, `matmul1` 49706.207 vs 33471.515/13526.357, `many_mat_cal-1` still ours timeout at 60063.049 while O2/O3 completed, `transpose0` 10726.400, `sl1` 26843.358, `h-5-01` 32660.889. J3 is correctness-stable but not sufficient alone; J4 fill/fusion remains necessary.
- 2026-05-16: Task J4 completed for the current fill/fusion slice. Generalized dynamic row fill from zero-only to repeated-byte fills and added `MemSet` coverage for nested row shapes such as `row_base = GEP(base, i * stride); GEP(row_base, j) = -1`. Added strict adjacent same-bound loop fusion for zero-init, unit-step, same dynamic bound, single-block bodies with disjoint memory roots; negative guards cover mismatched bounds and cross-loop memory dependencies. Validation: J4 targeted fill/fusion slice passed (`Ran 11 tests in 43.956s`), extra dependency guard slice passed (`Ran 3 tests in 34.557s`), writable build passed, public functional passed `100/100`, hidden functional passed `40/40`. `many_mat_cal-1` asm now has two `bl memset` calls. `benchmarks/j4_fill_fusion_quick` returned non-zero because `many_mat_cal-1` remains an ours timeout, but O2/O3 completed; scoreboard: `01_mm1` 51783.078 vs O2/O3 7463.165/6873.916, `matmul1` 58372.304 vs 16482.440/16050.976, `many_mat_cal-1` 60062.934 timeout vs 33193.950/37225.422, `transpose0` 12734.397 vs 1492.081/1027.057, `sl1` 31767.834 vs 4433.877/2664.969, `h-5-01` 38436.213 vs 12604.472/14101.013. Conclusion: fill/fusion is correct and hits real matrix code, but P1 remains dominated by inner-loop addressing, register/stack traffic, and multiply-add lowering. Proceed directly to J5.
- 2026-05-16: Task J5 completed for the current backend closure slice. Added AArch64 immediate-offset lowering for constant-index single-use `GEP -> Load/Store`, while keeping runtime index on `[x9,w10,uxtw #2]`. Fixed an assembler regression found by public functional: memory `ldr/str [base,#imm]` scaled offsets can encode up to `4095*4`, but non-fused address materialization `add x8,x9,#imm` cannot; the final code uses immediate offset for direct memory ops and falls back to scaled-register address generation when `add` cannot encode the byte offset. Added tests for constant-index load/store immediate offset, large const row fallback, fused-load `madd/msub`, and runtime semantics. Validation: backend slice passed (`Ran 17 tests in 1.484s`), constant-index/fallback slice passed (`Ran 6 tests in 0.717s`), writable build passed, public functional recovered to `100/100`, hidden functional passed `40/40`. `benchmarks/j5_backend_closure_quick` returned non-zero because `many_mat_cal-1` remains timeout; scoreboard: `01_mm1` 46079.627 vs O2/O3 6963.003/6721.366, `matmul1` 48558.381 vs 15434.606/15978.479, `many_mat_cal-1` 60062.360 timeout vs 37538.706/42122.313, `transpose0` 14706.233 vs 1690.816/1157.866, `sl1` 37802.771 vs 3130.163/2766.874, `h-5-01` 39385.795 vs 13552.801/14079.174. Representative asm: `many_mat_cal-1` still has two `bl memset`; `01_mm1` still has no `madd`, so the next large gain needs IR/value recurrence canonicalization rather than another isolated codegen peephole.
- 2026-05-16: Task J6 audit completed. Full O1 optimization unittest initially found two interaction issues: stale `GlobalAddr` hoist test assumptions after zero-fill deletion, and `%2 == 1` bit-test lowering violating signed remainder semantics for negative odd values. Fixed by updating the hoist test to accept stronger `MemZero` replacement and by restricting bit-test lowering to `%2` comparisons against zero only; added `test_mod_two_compare_one_preserves_signed_remainder_semantics`. Fresh audit: full O1 class passed (`Ran 185 tests in 647.397s ... OK`), public functional passed `100/100`, hidden functional passed `40/40`. `benchmarks/j6_anchor_regression_quick`: `conv2d-1` 251.740 vs O2/O3 645.041/705.819, `fft0` 1465.311 vs 4739.564/4930.803, `huffman-01` 27454.860 vs 37746.221/36781.323, so existing strong anchors remain ahead. `crypto-1` remains 404.914 vs 89.533/99.997 and `crc1` 41.167 vs 25.240/19.475. Phase J conclusion: P1 matrix infrastructure is correct and broader, but not enough for quantity-level closure; next phase proceeds to K1 tail/deep recursion because `h-1` is an independent severe family, then K2 bit/rotate for `crypto/crc`.
