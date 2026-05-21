# Phase K Tail Recursion / Bit Cluster Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development when independent implementation agents are explicitly requested; otherwise use superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Close the independent `h-1` recursion gap first, then continue into the `crypto/crc` bit/rotate cluster while preserving the families that already beat O2/O3.

**Architecture:** Phase K works above isolated peepholes. K1 rewrites structurally proven self-tail recursion at HIR level before mem2reg, so recursive parameter updates become loop-carried values that the existing O1 pipeline can simplify. K2 strengthens bit-loop and rotate idioms as a linked value/branch/codegen block, using the champion project's TCO/StrengthReduct/SMT-style lessons and the old project only as read-only design input. K3 audits correctness, anchor performance, and asm evidence before moving back to matrix SCEV/value recurrence work.

**Tech Stack:** C++17 HIR optimizer in `compiler/src/opt/pass_manager.cpp`; AArch64 lowering in `compiler/src/lir/codegen.cpp` only when K2 needs backend support; Python unittest harness in `compiler/tests/test_o1_optimizations.py`; performance driver `compiler/tests/bench_cases.py`; progress docs in `reference/PHASE_I_PROGRESS.md`.

---

## Evidence Baseline

Phase J audit left these facts:

| Family | Current status | Phase K action |
|---|---|---|
| `h-1` | severe deep-recursion gap, family score around 12-13 in the full triplet quick | K1 structural self-tail-recursion elimination |
| `crypto` | still far behind O2/O3 after I1-I4, but not the only global blocker | K2 rotate/bit-loop/value-shape cleanup |
| `crc` | small absolute time but still behind O3 | K2 branch/bit idiom cleanup |
| `huffman` | currently ahead of O2/O3 | K2 must include anchor guard to avoid regressions |
| matrix cluster | Phase J built infrastructure but did not close the gap | resume after K audit with IR/value recurrence canonicalization |

Reference input:

- `reference/analysis/h-1/analysis.md`: all recursive calls in `fun(n, dep)` are tail calls; O2/O3 win from tail recursion elimination, inlining, `%2` bit tests, and strength reduction.
- `T202500000205464-2455/src/pre-opt/TCO.cpp`: core idea is to move parameter setup out of the loop and replace `return self(args)` with stores to parameter slots plus continue.
- `arm_136/arm/src/hir/tail_recursion.cpp`: old project confirms temp variables are required for parallel parameter updates; its own docs say the previous implementation was disabled because store-heavy rewriting needs better lowering.

## Boundaries

- Do not modify `arm_136/` or `T202500000205464-2455/`.
- Do not refresh or dirty `benchmarks/latest`.
- Do not trigger from sample names, function names, variable names, source paths, or input constants.
- A rewrite must be justified by HIR structure: self-call in tail position, matching arity/types, scalar parameters, direct return of the call result, and no non-tail self-call.
- If quick performance is noisy but correctness is stable, investigate linked effects before reverting a general optimization.

## Task K1: Structural Self-Tail-Recursion Elimination

**Files:**
- Modify: `compiler/src/opt/pass_manager.cpp`
- Modify: `compiler/tests/test_o1_optimizations.py`
- Modify: `reference/PHASE_I_PROGRESS.md`
- Modify: this plan file

- [x] **Step 1: Add red tests**

Add three tests:

```python
def test_self_tail_recursion_is_rewritten_to_loop(self):
    # direct asm check: function body should not contain `bl self_name`

def test_self_tail_recursion_preserves_parallel_parameter_updates(self):
    # runtime check: accumulator factorial or sum keeps old-parameter semantics

def test_non_tail_recursive_call_is_not_rewritten(self):
    # negative guard: `return f(n - 1) + 1` still contains the recursive call
```

Observed red state: `test_self_tail_recursion_is_rewritten_to_loop` initially saw `bl sum_down` inside `sum_down`.

- [x] **Step 2: Implement HIR matcher**

In `pass_manager.cpp`, add an internal helper near the tiny-helper and recursive-helper rewrites:

```cpp
struct TailRecSite {
    int block_index;
    size_t call_pos;
};
```

Matcher rules:

- Function return type is non-void and not array.
- Parameter count equals parameter type count.
- Parameters are scalar `int` or `float` only in K1.
- Every self `Call` has matching arity, matching scalar arg types, a positive dest, and is immediately followed by `Ret` returning that dest.
- Any self `Call` outside that exact pattern rejects the whole function.
- At least one valid site is required.

- [x] **Step 3: Implement rewrite**

Rewrite with a split entry:

1. Split the original entry after its consecutive parameter `Alloca` instructions.
2. Original entry keeps the parameter allocas and branches to `entry.tailrec.loop`.
3. `entry.tailrec.loop` receives the original body after parameter allocas.
4. Each tail site becomes:

```cpp
Copy tmp0, arg0
Copy tmp1, arg1
...
Store paramReg0, tmp0
Store paramReg1, tmp1
...
Br entry.tailrec.loop
```

This preserves parallel argument semantics and avoids re-running the ABI parameter stores on each loop iteration.

The implemented K1 block also inlines only helpers that were just rewritten by this structural TRE pass. The inline clone remaps all labels/registers and merges cloned returns through a continuation `Phi`, so multiple base/fallback returns do not create duplicate definitions of the original call result.

- [x] **Step 4: Wire early in O1**

Run the rewrite before tiny-helper inlining and mem2reg:

```cpp
rewriteSelfTailRecursion(module);
inlineSelfTailRecHelperCalls(module, tailRecHelpers);
inlineTinyHelpers(module);
```

After the rewrite, existing `promoteSimpleLoopHeaderPhiAllocas`, phi cleanup, block-local scalar convergence, `%2` branch lowering, and const div/rem lowering should clean up the loop form.

- [x] **Step 5: Verify K1**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 -m unittest tests.test_o1_optimizations.O1OptimizationAsmTest.test_self_tail_recursion_is_rewritten_to_loop tests.test_o1_optimizations.O1OptimizationAsmTest.test_self_tail_recursion_preserves_parallel_parameter_updates tests.test_o1_optimizations.O1OptimizationAsmTest.test_non_tail_recursive_call_is_not_rewritten'
rtk proxy bash -lc 'cmake --build /tmp/arm_xjx_build && cp /tmp/arm_xjx_build/compiler compiler/build/compiler'
rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/functional/*.sy --compiler-arg -O1'
rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/h_functional/*.sy --compiler-arg -O1'
rtk proxy bash -lc 'cd compiler && python3 tests/bench_cases.py --repeat 1 --modes ours o2 o3 --compiler-arg -O1 --output-dir ../benchmarks/k1_tailrec_quick ../测试样例/performance/h-1-01.sy ../测试样例/performance/h-1-02.sy ../测试样例/performance/h-1-03.sy'
```

Observed asm evidence: `h-1-01` final asm has `bl_fun=0`, `tailrec.inline` blocks inside `main`, and `tbnz` for `%2` branch tests.

## Task K2: Bit Loop / Rotate / Branch Idiom Cluster

**Files:**
- Modify: `compiler/src/opt/pass_manager.cpp`
- Possibly modify: `compiler/src/lir/codegen.cpp`
- Modify: `compiler/tests/test_o1_optimizations.py`
- Modify: docs

- [ ] **Step 1: Re-read bit references**

Focus on:

- `reference/analysis/crypto*/analysis.md`
- `reference/analysis/crc*/analysis.md`
- `reference/analysis/huffman*/analysis.md`
- `T202500000205464-2455/src/arm/StrengthReduct.cpp`
- existing `rewriteBitLoopHelpers`, `combineShiftRemAdds`, and `%2` branch lowering in `pass_manager.cpp` / `codegen.cpp`

- [ ] **Step 2: Strengthen structural bit-loop idioms**

Extend existing loop-helper recognition only where the whole loop proves the operation:

- repeated `/2`, `%2`, `*2` bit accumulation for `and/or/xor`;
- reject negative domains unless the loop proves fixed 32-bit unsigned-style iteration;
- reject loops with extra stores, calls, or non-unit bit progression.

- [ ] **Step 3: Add rotate idiom**

Recognize `((x * 2^k) + (x / 2^(32-k)))`-style or existing SysY equivalent only when the bit-width/truncation semantics are proven by the expression shape. Prefer shift/or lowering first; use backend `extr` only if the local emitter can do it safely.

- [ ] **Step 4: Verify anchor cluster**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/bench_cases.py --repeat 1 --modes ours o2 o3 --compiler-arg -O1 --output-dir ../benchmarks/k2_bit_rotate_quick ../测试样例/performance/crypto-1.sy ../测试样例/performance/crc1.sy ../测试样例/performance/huffman-01.sy'
```

K2 cannot regress `huffman` from its current leading position without a documented correctness or linked-performance reason.

## Task K3: Phase K Audit and Next Phase Seed

**Files:**
- Modify: `reference/PHASE_I_PROGRESS.md`
- Modify: this plan file

- [ ] **Step 1: Full O1 optimization unittest**

```bash
rtk proxy bash -lc 'cd compiler && python3 -m unittest tests.test_o1_optimizations.O1OptimizationAsmTest'
```

- [ ] **Step 2: Functional suites**

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/functional/*.sy --compiler-arg -O1'
rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/h_functional/*.sy --compiler-arg -O1'
```

- [ ] **Step 3: Performance audit**

Run K1/K2 family quick plus anchors:

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/bench_cases.py --repeat 1 --modes ours o2 o3 --compiler-arg -O1 --output-dir ../benchmarks/k3_phase_audit_quick ../测试样例/performance/h-1-01.sy ../测试样例/performance/h-1-02.sy ../测试样例/performance/h-1-03.sy ../测试样例/performance/crypto-1.sy ../测试样例/performance/crc1.sy ../测试样例/performance/huffman-01.sy ../测试样例/performance/conv2d-1.sy ../测试样例/performance/fft0.sy'
```

- [ ] **Step 4: Document next phase**

If K1/K2 are correct but matrix remains dominant, seed Phase L as:

- loop rotation/countdown canonicalization;
- IR value recurrence canonicalization to expose `madd/msub`;
- stack/register traffic reduction around hot scalar loops;
- controlled unroll/vector-lite only after canonicalization.

## Execution Log

- 2026-05-16: Plan created from Phase J audit, `agent/PROJECT_GUIDE.md`, `reference/analysis/h-1/analysis.md`, `arm_136` tail-recursion notes, and `T202500000205464-2455/src/pre-opt/TCO.cpp`. Immediate next step is K1 red tests.
- 2026-05-16: K1 completed. Added structural self-tail-recursion elimination before O1 mem2reg and tiny-helper inlining, then added constrained inlining for helpers that were proven and rewritten by this pass. The first TRE-only version was correct but left `main` calling `fun`; `benchmarks/k1_tailrec_quick` scored only the two non-timeout h-1 cases at about 33 average. The inline version initially produced h-1 mismatches because cloned helper returns wrote the original call result from multiple blocks, violating SSA; fixed by creating unique return temps and a continuation `Phi`. The debugging also exposed a codegen copy-chain bug where aliases were not invalidated when a virtual register was redefined; fixed in `compiler/src/lir/codegen.cpp`. Fresh validation: K1/recursive/copy-chain slice passed (`Ran 8 tests in 17.838s`), public functional passed `100/100`, hidden functional passed `40/40`, small h-1 inputs matched reference values, and `benchmarks/k1_tailrec_inline_fixed_quick` completed all h-1 triplet cases with average score vs O2 `41.509` and vs O3 `41.384`.
