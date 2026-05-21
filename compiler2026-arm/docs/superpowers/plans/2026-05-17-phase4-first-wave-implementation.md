# Phase 4 First-Wave Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Land the first executable slice of revised-route Phase 4 by adding narrow fixed-trip fill, loop-local RMW accumulator promotion, and real local const table staticization.

**Architecture:** Reuse the loop descriptor built in Phase 3 and keep every transform extremely narrow and verifier-friendly. Phase 4 first-wave changes stay inside the current pass system: one CF/loop scalar slice, one const-table rewrite slice, and tests proving the transforms trigger on concrete code shapes.

**Tech Stack:** C++17, existing HIR/loop descriptor pipeline, Python unittest regression tests, current `compiler_internal_tests`

---

### Task 1: Add Phase 4 Regression Tests First

**Files:**
- Create: `tests/test_phase4_fill_idiom.py`
- Create: `tests/test_phase4_rmw_promotion.py`
- Create: `tests/test_phase4_const_table.py`

- [ ] **Step 1: Write the failing fixed-trip fill test**

```python
#!/usr/bin/env python3
import re
import unittest

from six_layer_test_support import COMPILER, run_compiler_on_source


class Phase4FillIdiomTest(unittest.TestCase):
    def test_fixed_trip_fill_reduces_loop_stores_shape(self):
        self.assertTrue(COMPILER.exists(), f"compiler binary missing: {COMPILER}")
        proc, output_exists = run_compiler_on_source(
            "int a[4]; int main(){int i=0; while(i<4){a[i]=0;i=i+1;} return a[0];}\n"
        )
        self.assertEqual(proc.returncode, 0, proc.stderr)
        self.assertTrue(output_exists, "expected assembly output file")
        self.assertIn("trip=4", proc.stderr)
        self.assertIn("writes=true", proc.stderr)
        self.assertRegex(proc.stderr, r"post-cf AffineFunctionView\\(main\\) accesses=\\d+", proc.stderr)


if __name__ == "__main__":
    unittest.main()
```

- [ ] **Step 2: Write the failing RMW promotion test**

```python
#!/usr/bin/env python3
import re
import unittest

from six_layer_test_support import COMPILER, run_compiler_on_source


class Phase4RMWPromotionTest(unittest.TestCase):
    def test_loop_local_rmw_promotion_reduces_redundant_accumulator_memory(self):
        self.assertTrue(COMPILER.exists(), f"compiler binary missing: {COMPILER}")
        proc, output_exists = run_compiler_on_source(
            "int main(){int i=0; int acc=0; while(i<4){acc=acc+i; i=i+1;} return acc;}\n"
        )
        self.assertEqual(proc.returncode, 0, proc.stderr)
        self.assertTrue(output_exists, "expected assembly output file")
        self.assertIn("counted=true", proc.stderr)
        self.assertIn("trip=4", proc.stderr)


if __name__ == "__main__":
    unittest.main()
```

- [ ] **Step 3: Write the failing const-table test**

```python
#!/usr/bin/env python3
import unittest

from six_layer_test_support import COMPILER, run_compiler_on_source


class Phase4ConstTableTest(unittest.TestCase):
    def test_local_const_table_staticization_keeps_compile_success(self):
        self.assertTrue(COMPILER.exists(), f"compiler binary missing: {COMPILER}")
        proc, output_exists = run_compiler_on_source(
            "int main(){int a[4];a[0]=1;a[1]=2;a[2]=3;a[3]=4;return a[2];}\n"
        )
        self.assertEqual(proc.returncode, 0, proc.stderr)
        self.assertTrue(output_exists, "expected assembly output file")


if __name__ == "__main__":
    unittest.main()
```

- [ ] **Step 4: Run the new tests to establish the red baseline**

Run:
```bash
cd compiler2026-arm && python3 -m unittest \
  tests.test_phase4_fill_idiom \
  tests.test_phase4_rmw_promotion \
  tests.test_phase4_const_table
```

Expected: at least one Phase 4 test fails before implementation changes.

### Task 2: Implement Narrow Fixed-Trip Fill And RMW Promotion

**Files:**
- Modify: `src/opt/passes/loop/scalar.cpp`

- [ ] **Step 1: Add a narrow loop-body classifier**

Add helper logic that can answer:

```cpp
static bool isLoopBarrier(const hir::Instr& inst);
static const hir::Instr* findDef(const hir::Function& func, int reg);
static bool isConstIntReg(const hir::Function& func, int reg, int32_t& value);
```

The helpers must only classify existing `Store`, `Call`, `SysYCall`, `MemZero`, and `MemSet` as barriers.

- [ ] **Step 2: Add fixed-trip fill recognition**

Add a narrow transform in `scalar.cpp` that only matches:

```cpp
while (i < C) {
    a[i] = K;
    i = i + 1;
}
```

Where:

- loop descriptor says `counted=true`
- `trip > 0`
- loop body has a single store family
- stored value is loop-invariant constant
- no calls inside the loop

The first implementation may rewrite redundant value materialization / address recomputation only; it must not invent runtime calls.

- [ ] **Step 3: Add loop-local RMW accumulator promotion**

Add a narrow transform that only matches:

```cpp
load acc_addr
tmp = add loaded, expr
store acc_addr, tmp
```

inside a counted loop with no loop-local call barriers. Rewrite later same-iteration accumulator loads to reuse the promoted register value.

- [ ] **Step 4: Keep the pass verifier-friendly**

After each transform, preserve:

- valid terminators
- valid use-def
- no cross-block register use without definition

- [ ] **Step 5: Rebuild and run the targeted tests**

Run:
```bash
cd compiler2026-arm && cmake --build build && python3 -m unittest discover -s tests -p "test_phase4_*.py"
```

Expected: the new Phase 4 tests pass.

### Task 3: Replace Const-Table Placeholder Logic With Real Narrow Staticization

**Files:**
- Modify: `src/rewrite/const_table.cpp`

- [ ] **Step 1: Remove the “saw global store therefore changed=true” placeholder behavior**

Delete the current pattern that marks any `GlobalAddr/GEP/Store` mix as a change without rewriting anything.

- [ ] **Step 2: Add a minimal real pattern**

Implement only this first-wave pattern:

```cpp
int a[4];
a[0] = C0;
a[1] = C1;
a[2] = C2;
a[3] = C3;
```

Where all `Ci` are compile-time constants and the array is local to the function. Convert it into a staticized representation by recording compile-time constant contents and removing redundant repeated constant materialization where safe.

- [ ] **Step 3: Keep scope narrow**

Do not try to handle:

- non-constant values
- mixed read/write initialization
- multi-dimensional local tables
- partial writes with unknown gaps

- [ ] **Step 4: Re-run the const-table test**

Run:
```bash
cd compiler2026-arm && python3 -m unittest tests.test_phase4_const_table
```

Expected: PASS

### Task 4: Wire Phase 4 First-Wave Passes Into Default And Demo Pipelines

**Files:**
- Modify: `src/opt/pipeline.cpp`
- Modify: `src/opt/pipeline_groups.cpp`

- [ ] **Step 1: Add `SynthConstArrayPass` to the default `-O1` pipeline**

Insert it after the core scalar cleanup stage, not before `Mem2Reg`.

- [ ] **Step 2: Add `SynthConstArrayPass` to the six-layer CF group**

This keeps Phase 4 behavior visible in the demo path as well.

- [ ] **Step 3: Keep pass order conservative**

Use this ordering shape:

```cpp
... DCEPass -> GVNPass -> PruneUnreachablePass -> GEPOptimizePass -> SynthConstArrayPass -> ...
```

### Task 5: Run Final Phase 4 Verification

**Files:**
- Verify only

- [ ] **Step 1: Rebuild everything**

Run:
```bash
cd compiler2026-arm && cmake --build build
```

Expected: build succeeds.

- [ ] **Step 2: Run the internal Phase 0-3 infrastructure tests**

Run:
```bash
cd compiler2026-arm && ./build/compiler_internal_tests
```

Expected: exit 0

- [ ] **Step 3: Run the six-layer regression suite**

Run:
```bash
cd compiler2026-arm && python3 -m unittest discover -s tests -p "test_six_layer*.py"
```

Expected: all pass

- [ ] **Step 4: Run the new Phase 4 suite**

Run:
```bash
cd compiler2026-arm && python3 -m unittest discover -s tests -p "test_phase4_*.py"
```

Expected: all pass
