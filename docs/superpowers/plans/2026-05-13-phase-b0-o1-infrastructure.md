# Phase B-0 O1 Infrastructure Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Establish a safe `-O1` infrastructure path before implementing real scalar optimization passes.

**Architecture:** Keep the existing Phase A O0 pipeline unchanged for default compilation. Add an explicit no-op optimization pass manager that is invoked only when `-O1` is present, then add test and benchmark harness support so every future pass can be validated against functional correctness and measured against performance baselines.

**Tech Stack:** C++17 compiler implementation, Python 3 test harness, `aarch64-linux-gnu-gcc`, `qemu-aarch64`, existing SysY public test cases.

---

### Task 1: Document Phase A Completion

**Files:**
- Modify: `reference/PHASE_A_SUMMARY.md`

- [ ] **Step 1: Update the Phase A summary with current facts**

Replace the outdated summary with the current pipeline, verified SysY2022 semantics, O0 codegen strategy, known limitations, and Phase B entry strategy.

- [ ] **Step 2: Verify the document has no stale claims**

Run:

```bash
rtk sed -n '1,220p' reference/PHASE_A_SUMMARY.md
```

Expected: the document says `functional` is `100/100`, `h_functional` is `40/40`, and Phase B starts with `-O1` infrastructure rather than full optimization.

### Task 2: Add `-O1` Regression Harness Support

**Files:**
- Modify: `compiler/tests/run_cases.py`
- Test: `compiler/tests/test_o1_harness.py`

- [ ] **Step 1: Write a failing test for passing compiler arguments**

Create `compiler/tests/test_o1_harness.py`:

```python
#!/usr/bin/env python3
import subprocess
import tempfile
import unittest
from pathlib import Path


ROOT = Path(__file__).resolve().parents[2]
RUN_CASES = ROOT / "compiler" / "tests" / "run_cases.py"
CASE = ROOT / "测试样例" / "functional" / "functional" / "00_main.sy"


class RunCasesO1HarnessTest(unittest.TestCase):
    def test_can_pass_o1_to_compiler(self):
        proc = subprocess.run(
            [
                "python3",
                str(RUN_CASES),
                str(CASE),
                "--compiler-arg",
                "-O1",
                "--max-failures",
                "1",
            ],
            stdout=subprocess.PIPE,
            stderr=subprocess.PIPE,
            text=True,
            timeout=30,
        )
        self.assertEqual(proc.returncode, 0, proc.stdout + proc.stderr)
        self.assertIn("summary: 1/1 passed", proc.stdout)


if __name__ == "__main__":
    unittest.main()
```

- [ ] **Step 2: Run the test and verify it fails before implementation**

Run:

```bash
rtk python3 tests/test_o1_harness.py
```

Expected: FAIL because `run_cases.py` does not accept `--compiler-arg`.

- [ ] **Step 3: Add `--compiler-arg` support to the harness**

In `compiler/tests/run_cases.py`, add an optional repeated argument:

```python
parser.add_argument("--compiler-arg", action="append", default=[])
```

Thread it into `check_case`:

```python
def check_case(case: Path, tmp: Path, runtime_obj: Path, compiler_args):
    ...
    proc = run([str(COMPILER), "-S", "-o", str(asm), str(case), *compiler_args])
```

Update the call site:

```python
ok, stage, msg = check_case(case.resolve(), tmp, runtime_obj, args.compiler_arg)
```

- [ ] **Step 4: Run the test and verify it passes**

Run:

```bash
rtk python3 tests/test_o1_harness.py
```

Expected: PASS.

### Task 3: Add a No-Op O1 Pass Manager

**Files:**
- Create: `compiler/src/opt/pass_manager.h`
- Create: `compiler/src/opt/pass_manager.cpp`
- Modify: `compiler/src/main.cpp`

- [ ] **Step 1: Add the pass manager interface**

Create `compiler/src/opt/pass_manager.h`:

```cpp
#pragma once
#include "../hir/hir.h"

namespace opt {

class PassManager {
public:
    void runO1(hir::Module& module);
};

} // namespace opt
```

- [ ] **Step 2: Add the no-op implementation**

Create `compiler/src/opt/pass_manager.cpp`:

```cpp
#include "pass_manager.h"

namespace opt {

void PassManager::runO1(hir::Module& module) {
    (void)module;
}

} // namespace opt
```

- [ ] **Step 3: Wire `-O1` to the pass manager**

Modify `compiler/src/main.cpp`:

```cpp
#include "opt/pass_manager.h"
```

After HIR construction:

```cpp
if (opt) {
    opt::PassManager pm;
    pm.runO1(hirMod);
}
```

- [ ] **Step 4: Build the compiler**

Run:

```bash
rtk cmake --build build
```

Expected: build exits 0.

### Task 4: Add Performance Baseline Script

**Files:**
- Create: `compiler/tests/bench_cases.py`

- [ ] **Step 1: Create a minimal benchmark script**

Create `compiler/tests/bench_cases.py` that compiles each case, links it with the runtime stub, runs it under qemu, and prints CSV rows:

```text
case,mode,compile_ms,link_ms,run_ms,returncode,ok
```

The script must accept:

```bash
python3 tests/bench_cases.py CASE.sy [CASE.sy ...] [--compiler-arg -O1]
```

- [ ] **Step 2: Smoke test one performance case**

Run a fast correctness smoke first:

```bash
rtk python3 tests/bench_cases.py ../测试样例/functional/functional/00_main.sy --compiler-arg -O1
```

Expected: CSV header plus one row with `ok=True`.

Then verify a known slow performance case records timeout instead of crashing:

```bash
rtk python3 tests/bench_cases.py ../测试样例/performance/01_mm1.sy --compiler-arg -O1 --timeout 1 --allow-failures
```

Expected: CSV header plus one row with `returncode` equal to `124` and `ok=False`.

### Task 5: Final Phase B-0 Verification

**Files:**
- No additional edits.

- [ ] **Step 1: Build**

Run:

```bash
rtk cmake --build build
```

Expected: build exits 0.

- [ ] **Step 2: Run the harness unit test**

Run:

```bash
rtk python3 tests/test_o1_harness.py
```

Expected: PASS.

- [ ] **Step 3: Run O0 functional regression**

Run:

```bash
rtk python3 tests/run_cases.py ../测试样例/functional/functional/*.sy --max-failures 1
rtk python3 tests/run_cases.py ../测试样例/functional/h_functional/*.sy --max-failures 1
```

Expected: `100/100 passed` and `40/40 passed`.

- [ ] **Step 4: Run O1 smoke regression**

Run:

```bash
rtk python3 tests/run_cases.py ../测试样例/functional/functional/95_float.sy ../测试样例/functional/h_functional/35_math.sy --compiler-arg -O1 --max-failures 1
```

Expected: `2/2 passed`.
