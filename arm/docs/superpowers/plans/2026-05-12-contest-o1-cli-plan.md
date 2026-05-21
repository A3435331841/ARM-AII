# Contest O1 CLI Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Align the contest compiler entry with `题目.txt`: no `-O1` means functional-safe O0, explicit `-O1` means the only optimized contest pipeline.

**Architecture:** Keep `Driver` and `PassBuilder` pipeline behavior small: `optLevel=0` runs the existing minimal O0 pipeline, `optLevel=1` runs `addBestPipeline()`. The CLI accepts `-O1` as the only public optimization flag and keeps IR/stat/debug flags.

**Tech Stack:** C++17 compiler driver, bash unit scripts, Markdown docs.

---

### Task 1: Lock CLI Behavior With Tests

**Files:**
- Modify: `compiler/test/unit/check_optimization_effectiveness.sh`
- Modify: `compiler/test/unit/check_compiler_audit_flags.sh`

- [ ] **Step 1: Update the optimization effectiveness test**

Replace explicit `-O0` baseline calls with the functional command shape without `-O1`:

```bash
"$BIN" -S -o "$WORK/scalar.func.s" "$WORK/scalar.sy" >/dev/null
"$BIN" -S -O1 -o "$WORK/scalar.O1.s" "$WORK/scalar.sy" >/dev/null
if cmp -s "$WORK/scalar.func.s" "$WORK/scalar.O1.s"; then
    echo "expected explicit -O1 to change scalar assembly versus functional path" >&2
    exit 1
fi
```

Also rename `mm1.O0.s` to `mm1.func.s` and update the diagnostic text to say “functional path”.

- [ ] **Step 2: Add unsupported optimization flag checks**

Append checks that `-O0`, `-O2`, and `-O3` fail. The functional path is selected by omitting optimization flags:

```bash
for opt in -O0 -O2 -O3; do
    if "$BIN" -S "$opt" -o "$WORK/bad.s" "$WORK/scalar.sy" >/dev/null 2>"$WORK/bad.err"; then
        echo "expected $opt to be rejected; only -O1 is supported for optimization" >&2
        exit 1
    fi
    if ! grep -q 'only -O1 is supported' "$WORK/bad.err"; then
        echo "expected $opt rejection to mention -O1" >&2
        cat "$WORK/bad.err" >&2
        exit 1
    fi
done
```

- [ ] **Step 3: Run the test to verify RED**

Run: `rtk bash compiler/test/unit/check_optimization_effectiveness.sh`

Expected: FAIL before implementation because the current default is already optimized and unsupported optimization flags are accepted.

### Task 2: Implement CLI And Default Opt Level

**Files:**
- Modify: `compiler/include/Common/Driver.h`
- Modify: `compiler/src/main.cpp`

- [ ] **Step 1: Change default driver option**

Set:

```cpp
int optLevel = 0;
```

- [ ] **Step 2: Update compiler usage**

Show only `-O1` as the public optimization flag:

```cpp
"usage: %s -S [-o out.s] [-O1]\n"
```

- [ ] **Step 3: Reject `-O0`, `-O2`, and `-O3`**

In argument parsing, keep `-O1`, and reject higher levels:

```cpp
} else if (std::strcmp(a, "-O0") == 0 || std::strcmp(a, "-O2") == 0
           || std::strcmp(a, "-O3") == 0) {
    std::fprintf(stderr,
                 "unsupported optimization flag: %s; omit optimization flags for the functional path, only -O1 is supported for optimization\n",
                 a);
    usage(argv[0]);
}
```

Do not document `-O0` as a public flag; no optimization flag is the O0/functional route.

- [ ] **Step 4: Run GREEN checks**

Run:

```bash
rtk proxy timeout 300 cmake --build compiler/build -j4
rtk bash compiler/test/unit/check_optimization_effectiveness.sh
rtk bash compiler/test/unit/check_compiler_audit_flags.sh
rtk bash compiler/test/unit/check_submission_compliance.sh
```

Expected: all exit 0.

### Task 3: Update Documentation

**Files:**
- Modify: `optimization_effectiveness_audit_2026-05-12.md`
- Modify: `CURRENT_STATUS.md`

- [ ] **Step 1: Rewrite the audit口径**

State that functional path means no `-O1` and performance path means explicit `-O1`.

- [ ] **Step 2: Remove stale “O1/O2/O3 identical” wording**

Replace it with: `-O2/-O3` are no longer public contest options.

- [ ] **Step 3: Verify docs and tests**

Run:

```bash
rtk rg -n -- "-O2|-O3|O1 与 O3|O1/-O2/-O3" optimization_effectiveness_audit_2026-05-12.md CURRENT_STATUS.md compiler/src/main.cpp compiler/include/Common/Driver.h compiler/test/unit
rtk proxy git diff --check -- .
```

Expected: no stale public `-O2/-O3` wording in changed contest-facing docs or CLI usage; diff check exits 0.
