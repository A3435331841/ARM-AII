# Phase C4 Broader Phi-Aware Mem2Reg Coverage Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Expand beyond the current narrow merge-point scalar promotion and start handling broader Phi-aware Mem2Reg cases without falling back to stack traffic.

**Architecture:** Build on C2/C3’s first-class `Phi` representation, idom/frontier analysis, dead-phi cleanup, and copy-chain simplification. Phase C4 should widen promotion conservatively: support more than the current “single store per predecessor / one merge block” shape, while keeping loop-carried cases and escaping addresses out of scope until a fuller SSA rename / phi-placement pass is ready.

**Tech Stack:** C++17 compiler implementation, Python 3 unittest regression harness, HIR/SSA utilities in `compiler/src/opt/pass_manager.cpp`, backend-lowering boundary in `compiler/src/lir/codegen.cpp`.

---

## File Structure

- Modify: `compiler/src/opt/pass_manager.h`
- Modify: `compiler/src/opt/pass_manager.cpp`
- Modify: `compiler/src/lir/codegen.cpp`
- Modify: `compiler/tests/test_o1_optimizations.py`
- Modify: `reference/PHASE_C_PROGRESS.md`
- Modify: `docs/superpowers/plans/2026-05-13-phase-c4-broader-phi-coverage.md`

### Task 1: Add the C4 Red Test for Multi-Merge Phi Reuse

**Files:**
- Modify: `compiler/tests/test_o1_optimizations.py`
- Test: `compiler/tests/test_o1_optimizations.py`

- [x] **Step 1: Add a failing regression test**

Create a case where a promoted scalar local survives one merge and is then used through another merge or branch fan-out, so the current narrow C2 logic still falls back to stack traffic.

Recommended first target:

```c
int main() {
  int x;
  if (getint())
    x = 1;
  else
    x = 2;
  if (getint())
    x = x + 10;
  putint(x);
  putch(10);
  return 0;
}
```

Expected observable behavior:
- inputs `1,1` -> `11`
- inputs `0,1` -> `12`
- inputs `1,0` -> `1`
- inputs `0,0` -> `2`

Current behavior observed during exploration:
- inputs `1,1` -> `1`
- inputs `0,1` -> `2`

This establishes that the current Mem2Reg coverage handles the first merge but does not yet create the second merge-point value after the in-branch reassignment.

- [x] **Step 2: Run the targeted test and verify it fails**

The targeted runtime regression failed exactly as expected, confirming the second merge still read the pre-update value.

### Task 2: Generalize Phi-Aware Value Propagation

**Files:**
- Modify: `compiler/src/opt/pass_manager.cpp`
- Test: `compiler/tests/test_o1_optimizations.py`

- [x] **Step 1: Broaden candidate filtering beyond the narrowest merge shape**

Allow a promoted candidate to survive across a small family of merge/fan-out patterns while preserving the current loop guard.

- [x] **Step 2: Re-run the targeted test and verify it passes**

Run the targeted test and make sure the new shape is handled without regressing the existing C2 coverage.

### Task 3: Verify and Record C4 Progress

**Files:**
- Modify: `reference/PHASE_C_PROGRESS.md`
- Modify: `docs/superpowers/plans/2026-05-13-phase-c4-broader-phi-coverage.md`
- Test: `compiler/tests/test_o1_optimizations.py`
- Test: `compiler/tests/test_o1_harness.py`

- [x] **Step 1: Update the Phase C progress document**

Add a new C4 entry describing the broader Phi-aware Mem2Reg coverage.

- [x] **Step 2: Run focused regression coverage**

Run:

```bash
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_harness.py'
rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py'
rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/functional/10_var_defn_func.sy ../测试样例/functional/functional/21_if_test2.sy ../测试样例/functional/functional/22_if_test3.sy ../测试样例/functional/functional/26_while_test1.sy --compiler-arg -O1 --max-failures 1'
```

Expected: all commands exit 0.

- [x] **Step 3: Mark completed boxes and record observed outputs**

Record the exact command outputs and identify whether the next step should remain in C4 or move to a more global SSA rename / optimization phase.

## Progress Log

- 2026-05-13: Added the first real C4 target case, where `x` is merged once, updated on one branch, then read after a second merge; the red run returned `1/2` instead of `11/12`.
- 2026-05-13: Added a new conservative `promoteAcyclicScalarAllocas` path in `compiler/src/opt/pass_manager.cpp` for loop-free functions, using predecessor out-values and on-demand `Phi` creation instead of the earlier one-off special cases.
- 2026-05-13: This new acyclic pass is now able to carry updated values through a second merge without reloading `x` from memory, while still bailing out on backedge-containing functions so loops remain on the older safe path.
- 2026-05-13: Fresh verification results:
  - `rtk proxy bash -lc 'cd compiler && cmake --build build'` -> exit 0
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_harness.py'` -> `Ran 1 test ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/test_o1_optimizations.py'` -> `Ran 34 tests ... OK`
  - `rtk proxy bash -lc 'cd compiler && python3 tests/run_cases.py ../测试样例/functional/functional/10_var_defn_func.sy ../测试样例/functional/functional/21_if_test2.sy ../测试样例/functional/functional/22_if_test3.sy ../测试样例/functional/functional/26_while_test1.sy --compiler-arg -O1 --max-failures 1'` -> `summary: 4/4 passed`
- 2026-05-13: The next C4 slice should widen this acyclic promotion beyond the current demonstrated multi-merge/update shape, while keeping the loop guard in place until a more complete SSA rename path is ready.
- 2026-05-13: Follow-up parity/documentation work for the same C4 slice is tracked in `docs/superpowers/plans/2026-05-13-phase-c4-preview-parity.md`, so preview/testing and `PHASE_C_PROGRESS.md` describe the same real capability level.
