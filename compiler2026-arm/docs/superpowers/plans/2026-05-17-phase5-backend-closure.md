# Phase 5 Backend Closure Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Close the first practical slice of Phase 5 by landing verifiable backend improvements for `madd/msub`, pair load-store combining, and narrow if-conversion.

**Architecture:** Keep all work inside the existing `isel.cpp` and `peephole.cpp` backend path. Prefer minimal instruction-selection and asm-peephole changes that can be proven by targeted tests instead of attempting a backend rewrite.

**Tech Stack:** C++17, existing HIR->AArch64 text codegen, peephole optimizer, Python unittest asm regressions

---

### Task 1: Add Phase 5 Backend Regression Tests First

**Files:**
- Create: `tests/test_phase5_backend_madd.py`
- Create: `tests/test_phase5_backend_pairs.py`
- Create: `tests/test_phase5_backend_ifconv.py`

- [ ] **Step 1: Write the failing `madd/msub` test**

```python
#!/usr/bin/env python3
import subprocess
import tempfile
import unittest
from pathlib import Path

from six_layer_test_support import COMPILER


def compile_to_asm(source_text: str) -> str:
    with tempfile.TemporaryDirectory() as td:
        tmp = Path(td)
        src = tmp / "case.sy"
        out = tmp / "case.s"
        src.write_text(source_text, encoding="utf-8")
        proc = subprocess.run(
            [str(COMPILER), "-S", "-o", str(out), str(src), "-O1"],
            stdout=subprocess.PIPE,
            stderr=subprocess.PIPE,
            text=True,
        )
        if proc.returncode != 0:
            raise AssertionError(proc.stderr)
        return out.read_text(encoding="utf-8")


class Phase5BackendMaddTest(unittest.TestCase):
    def test_mul_add_is_emitted_as_madd(self):
        asm = compile_to_asm(
            "int main(){int a=getint(); int b=getint(); int c=getint(); putint(a*b+c); return 0;}\n"
        )
        self.assertIn("\tmadd ", asm)


if __name__ == "__main__":
    unittest.main()
```

- [ ] **Step 2: Write the failing `ldp/stp` test**

```python
#!/usr/bin/env python3
import subprocess
import tempfile
import unittest
from pathlib import Path

from six_layer_test_support import COMPILER


def compile_to_asm(source_text: str) -> str:
    with tempfile.TemporaryDirectory() as td:
        tmp = Path(td)
        src = tmp / "case.sy"
        out = tmp / "case.s"
        src.write_text(source_text, encoding="utf-8")
        proc = subprocess.run(
            [str(COMPILER), "-S", "-o", str(out), str(src), "-O1"],
            stdout=subprocess.PIPE,
            stderr=subprocess.PIPE,
            text=True,
        )
        if proc.returncode != 0:
            raise AssertionError(proc.stderr)
        return out.read_text(encoding="utf-8")


class Phase5BackendPairsTest(unittest.TestCase):
    def test_adjacent_stack_load_store_are_combined(self):
        asm = compile_to_asm(
            "int main(){int a=getint(); int b=getint(); putint(a); putint(b); return 0;}\n"
        )
        self.assertTrue("\tldp " in asm or "\tstp " in asm)


if __name__ == "__main__":
    unittest.main()
```

- [ ] **Step 3: Write the failing if-conversion test**

```python
#!/usr/bin/env python3
import subprocess
import tempfile
import unittest
from pathlib import Path

from six_layer_test_support import COMPILER


def compile_to_asm(source_text: str) -> str:
    with tempfile.TemporaryDirectory() as td:
        tmp = Path(td)
        src = tmp / "case.sy"
        out = tmp / "case.s"
        src.write_text(source_text, encoding="utf-8")
        proc = subprocess.run(
            [str(COMPILER), "-S", "-o", str(out), str(src), "-O1"],
            stdout=subprocess.PIPE,
            stderr=subprocess.PIPE,
            text=True,
        )
        if proc.returncode != 0:
            raise AssertionError(proc.stderr)
        return out.read_text(encoding="utf-8")


class Phase5BackendIfConvTest(unittest.TestCase):
    def test_rem_two_branch_uses_tbz_or_tbnz(self):
        asm = compile_to_asm(
            "int main(){int x=getint(); if(x%2==0){putint(1);}else{putint(0);} return 0;}\n"
        )
        self.assertTrue("\ttbz " in asm or "\ttbnz " in asm)


if __name__ == "__main__":
    unittest.main()
```

- [ ] **Step 4: Run the red baseline**

Run:
```bash
cd compiler2026-arm && python3 -m unittest discover -s tests -p "test_phase5_backend_*.py"
```

Expected: at least one backend test fails before implementation changes.

### Task 2: Land `madd/msub` Integer Fusion

**Files:**
- Modify: `src/backend/isel.cpp`

- [ ] **Step 1: Find the existing integer `Mul -> Add/Sub` lowering point**

Trace the current code path that lowers:

```cpp
tmp = a * b
res = tmp + c
```

or

```cpp
tmp = a * b
res = c - tmp
```

- [ ] **Step 2: Emit `madd/msub` for the narrow adjacent form**

Implement only the adjacent single-use form. Do not add generalized DAG combining.

- [ ] **Step 3: Re-run the `madd/msub` test**

Run:
```bash
cd compiler2026-arm && python3 -m unittest discover -s tests -p "test_phase5_backend_madd.py"
```

Expected: PASS

### Task 3: Strengthen Pair Load-Store Combining

**Files:**
- Modify: `src/backend/peephole.cpp`

- [ ] **Step 1: Keep the current pair-combine rules narrow**

Only combine adjacent stack accesses when:

- same base
- consecutive offsets
- same direction (`ldr/ldr` or `str/str`)

- [ ] **Step 2: Re-run the pair-combine test**

Run:
```bash
cd compiler2026-arm && python3 -m unittest discover -s tests -p "test_phase5_backend_pairs.py"
```

Expected: PASS

### Task 4: Tighten Narrow If-Conversion / Branch Reduction

**Files:**
- Modify: `src/backend/isel.cpp`

- [ ] **Step 1: Keep `%2` compare-to-zero branch lowering narrow**

Only cover:

- `x % 2 == 0`
- `x % 2 != 0`

when the IR shape already matches the existing compare-chain pattern.

- [ ] **Step 2: Emit `tbz/tbnz` when legal**

- [ ] **Step 3: Re-run the branch test**

Run:
```bash
cd compiler2026-arm && python3 -m unittest discover -s tests -p "test_phase5_backend_ifconv.py"
```

Expected: PASS

### Task 5: Final Verification

**Files:**
- Verify only

- [ ] **Step 1: Rebuild**

Run:
```bash
cd compiler2026-arm && cmake --build build
```

- [ ] **Step 2: Run Phase 0-4 regression**

Run:
```bash
cd compiler2026-arm && ./build/compiler_internal_tests && python3 -m unittest discover -s tests -p "test_six_layer*.py" && python3 -m unittest discover -s tests -p "test_phase4_*.py"
```

- [ ] **Step 3: Run Phase 5 backend tests**

Run:
```bash
cd compiler2026-arm && python3 -m unittest discover -s tests -p "test_phase5_backend_*.py"
```
