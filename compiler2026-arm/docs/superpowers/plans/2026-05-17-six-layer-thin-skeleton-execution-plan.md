# Six-Layer Thin Skeleton Execution Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Build a six-layer thin-skeleton pipeline for `compiler2026-arm` without discarding the current 14 stable passes, and establish a dual-path migration from the legacy stable `-O1` path to the new six-layer demo path.

**Architecture:** Keep the current stable O1 as the regression anchor while introducing a parallel six-layer path: `HIR -> Loop -> Affine -> SCF -> CF -> LIR`. The first migration is logical rather than physical: map each stable pass to its target layer, add layer-specific IR wrappers and pass-through lowerings, and only move files after parity is proven.

**Tech Stack:** C++17, existing HIR/IR infrastructure, new IR wrapper headers, lowering adapters, Python regression tests, CMake

---

### Task 1: Document The Six-Layer Skeleton And Migration Rules

**Files:**
- Create: `workspace_atlas/20_current_project/six_layer_thin_skeleton_strategy.md`
- Modify: `workspace_atlas/README.md`
- Modify: `README.md`
- Modify: `DEVELOPMENT_PLAN.md`

- [ ] **Step 1: Write the long-lived strategy document**

Create `workspace_atlas/20_current_project/six_layer_thin_skeleton_strategy.md` with:

```md
# 六层薄骨架与 14 Pass 迁移策略

## 六层定义
AST -> HIR -> Loop -> Affine -> SCF -> CF -> LIR/ASM

## 三条硬规则
1. 逻辑迁移优先，物理搬家延后
2. 新六层 path 先走内部开关，不替换默认 O1
3. 每层都必须有 printer / verifier / fallback
```

- [ ] **Step 2: Update the atlas index**

Modify `workspace_atlas/README.md` to add:

```md
8. `20_current_project/six_layer_thin_skeleton_strategy.md`
   - 六层薄骨架、14 个稳定 pass 的归层与迁移规则。
```

- [ ] **Step 3: Correct the public project docs**

Update `README.md` and `DEVELOPMENT_PLAN.md` so they stop claiming nonexistent lowering files as implemented. Replace the old “full six-layer already present” wording with:

```md
Current migration status:
- Legacy stable O1 path remains the default optimization entry.
- Six-layer thin-skeleton path is being introduced behind an internal development switch.
- Existing 14 stable passes are being remapped by layer before any large physical source reorganization.
```

- [ ] **Step 4: Run a doc sanity check**

Run: `rg -n "lower_hir_to_loop|affine_ir.h|scf_ir.h|已实现|Current migration status" README.md DEVELOPMENT_PLAN.md workspace_atlas/README.md workspace_atlas/20_current_project/six_layer_thin_skeleton_strategy.md`
Expected: the new files mention the migration status, and the old unconditional “already implemented” claims are gone or narrowed.

### Task 2: Add The Six IR Layer Headers And Layer Contracts

**Files:**
- Modify: `src/ir/hir.h`
- Modify: `src/ir/loop_ir.h`
- Create: `src/ir/affine_ir.h`
- Create: `src/ir/scf_ir.h`
- Modify: `src/ir/lir.h`
- Create: `src/ir/layer_kind.h`

- [ ] **Step 1: Add a common layer enum**

Create `src/ir/layer_kind.h`:

```cpp
#pragma once

namespace ir {

enum class LayerKind {
    HIR,
    Loop,
    Affine,
    SCF,
    CF,
    LIR,
};

} // namespace ir
```

- [ ] **Step 2: Turn Loop IR into a real thin wrapper contract**

Modify `src/ir/loop_ir.h` so it no longer reads like comments only. Introduce a wrapper shape like:

```cpp
struct CanonicalLoop {
    int header = -1;
    int preheader = -1;
    int latch = -1;
    int exit = -1;
    int index_reg = -1;
    int init_reg = -1;
    int bound_reg = -1;
    int step_reg = -1;
    bool is_counted = false;
};

struct LoopFunctionView {
    hir::Function* base = nullptr;
    std::vector<CanonicalLoop> loops;
};
```

- [ ] **Step 3: Add thin Affine and SCF headers**

Create `src/ir/affine_ir.h`:

```cpp
#pragma once
#include "ir/loop_ir.h"

namespace affine {

struct AffineAccess {
    int base_reg = -1;
    int index_reg = -1;
    int stride = 0;
    int offset = 0;
    bool valid = false;
};

struct AffineFunctionView {
    loop::LoopFunctionView* base = nullptr;
    std::vector<AffineAccess> accesses;
};

} // namespace affine
```

Create `src/ir/scf_ir.h`:

```cpp
#pragma once
#include "ir/affine_ir.h"

namespace scf {

struct SCFRegion {
    int entry = -1;
    int exit = -1;
};

struct SCFFunctionView {
    affine::AffineFunctionView* base = nullptr;
    std::vector<SCFRegion> regions;
};

} // namespace scf
```

- [ ] **Step 4: Add printer/verifier entry points**

Extend the relevant headers with declarations only, for example:

```cpp
std::string dumpLoopView(const loop::LoopFunctionView&);
std::string dumpAffineView(const affine::AffineFunctionView&);
std::string dumpSCFView(const scf::SCFFunctionView&);
bool verifyLoopView(const loop::LoopFunctionView&);
bool verifyAffineView(const affine::AffineFunctionView&);
bool verifySCFView(const scf::SCFFunctionView&);
```

- [ ] **Step 5: Build after header introduction**

Run: `cmake -B build -DCMAKE_BUILD_TYPE=Release && cmake --build build`
Expected: build succeeds with the new headers even before any new lowering logic is wired in.

### Task 3: Add Pass-Through Lowering Skeletons

**Files:**
- Create: `src/lowering/lower_hir_to_loop.h`
- Create: `src/lowering/lower_hir_to_loop.cpp`
- Create: `src/lowering/lower_loop_to_affine.h`
- Create: `src/lowering/lower_loop_to_affine.cpp`
- Create: `src/lowering/lower_affine_to_scf.h`
- Create: `src/lowering/lower_affine_to_scf.cpp`
- Create: `src/lowering/lower_scf_to_cf.h`
- Create: `src/lowering/lower_scf_to_cf.cpp`
- Create: `src/opt/ir_verifier.h`
- Create: `src/opt/ir_verifier.cpp`

- [ ] **Step 1: Create HIR -> Loop lowering as a thin adapter**

Create `src/lowering/lower_hir_to_loop.cpp` with the minimal contract:

```cpp
#include "lowering/lower_hir_to_loop.h"

namespace lowering {

loop::LoopFunctionView lowerHIRToLoop(hir::Function& func) {
    loop::LoopFunctionView view;
    view.base = &func;
    return view;
}

} // namespace lowering
```

- [ ] **Step 2: Add pass-through lowerings for later layers**

Create the next lowerings in the same style:

```cpp
affine::AffineFunctionView lowerLoopToAffine(loop::LoopFunctionView& view);
scf::SCFFunctionView lowerAffineToSCF(affine::AffineFunctionView& view);
hir::Function& lowerSCFToCF(scf::SCFFunctionView& view);
```

The first implementation may simply preserve the underlying function and add no extra metadata.

- [ ] **Step 3: Add a minimal verifier**

Create `src/opt/ir_verifier.cpp` with checks like:

```cpp
bool verifyFunctionCFGShape(const hir::Function& func) {
    for (const auto& block : func.blocks) {
        if (block.instrs.empty()) return false;
        const auto& tail = block.instrs.back();
        if (tail.op != hir::Op::Br &&
            tail.op != hir::Op::CondBr &&
            tail.op != hir::Op::Ret) return false;
    }
    return true;
}
```

- [ ] **Step 4: Add a verifier smoke test**

Create a new test file `tests/test_six_layer_pipeline.py` with at least:

```python
def test_six_layer_demo_flag_compiles_simple_program(tmp_path):
    src = "int main(){return 0;}"
    # invoke compiler with the new internal flag
    assert True
```

The first version can reuse the existing test harness utilities.

- [ ] **Step 5: Verify the new lowering objects compile**

Run: `cmake --build build`
Expected: no missing include or symbol errors for the new lowering layer.

### Task 4: Introduce A Dual-Pipeline Driver

**Files:**
- Modify: `src/main.cpp`
- Modify: `src/opt/pipeline.cpp`
- Create: `src/opt/pipeline_next.h`
- Create: `src/opt/pipeline_next.cpp`

- [ ] **Step 1: Add an internal development switch**

Modify `src/main.cpp` to parse one internal flag only:

```cpp
bool sixLayerDemo = false;
// ...
else if (arg == "--six-layer-demo") sixLayerDemo = true;
```

Keep `-O1` behavior unchanged unless the internal flag is set.

- [ ] **Step 2: Keep legacy O1 untouched**

The legacy path should continue to call the existing pipeline:

```cpp
if (optimize && !sixLayerDemo) {
    PassManager pm;
    pm.runPipeline(hirMod);
}
```

- [ ] **Step 3: Add a second pipeline entry**

Create `src/opt/pipeline_next.cpp` with a new driver:

```cpp
namespace next_pipeline {

void runSixLayerDemo(hir::Module& mod) {
    for (auto& func : mod.funcs) {
        auto loopView = lowering::lowerHIRToLoop(func);
        auto affineView = lowering::lowerLoopToAffine(loopView);
        auto scfView = lowering::lowerAffineToSCF(affineView);
        auto& cfFunc = lowering::lowerSCFToCF(scfView);
        (void)cfFunc;
    }
}

} // namespace next_pipeline
```

- [ ] **Step 4: Wire the internal flag to the new pipeline**

Add:

```cpp
if (optimize && sixLayerDemo) {
    next_pipeline::runSixLayerDemo(hirMod);
}
```

- [ ] **Step 5: Verify the dual path**

Run:

```bash
python3 tests/run_cases.py ../测试样例/functional/functional/00_main.sy --compiler-arg -O1
python3 tests/run_cases.py ../测试样例/functional/functional/00_main.sy --compiler-arg -O1 --compiler-arg=--six-layer-demo
```

Expected:
- both invocations produce a `.s` file
- the internal flag path does not crash

### Task 5: Logically Migrate The 14 Stable Passes By Layer

**Files:**
- Modify: `src/opt/pipeline.cpp`
- Modify: `src/opt/pipeline_next.cpp`
- Create: `src/opt/pipeline_groups.h`
- Create: `src/opt/pipeline_groups.cpp`
- Modify: `tests/test_o1_optimizations.py`

- [ ] **Step 1: Define pass groups without moving source files**

Create `src/opt/pipeline_groups.h`:

```cpp
struct PipelineGroups {
    static std::vector<std::string> hirPasses();
    static std::vector<std::string> loopPasses();
    static std::vector<std::string> cfPasses();
};
```

And implement the first mapping:

```cpp
std::vector<std::string> PipelineGroups::hirPasses() {
    return {"TailCallElimPass"};
}

std::vector<std::string> PipelineGroups::loopPasses() {
    return {"IndVarSimplifyPass", "LoopUnrollPass"};
}

std::vector<std::string> PipelineGroups::cfPasses() {
    return {
        "Mem2RegPass",
        "SimplifyPhiPass",
        "DeadPhiElimPass",
        "ConstantFoldPass",
        "CopyPropagationPass",
        "DCEPass",
        "GEPOptimizePass",
        "BitIdiomPass",
        "IRRewritePass",
        "ReassociatePass",
        "GlobalOptPass"
    };
}
```

- [ ] **Step 2: Make the six-layer demo consume grouped passes**

In `pipeline_next.cpp`, after each lowering stage, run only the group assigned to that layer. The first version can run:

```cpp
runGroup(PipelineGroups::hirPasses(), func);
// lower to loop
runGroup(PipelineGroups::loopPasses(), *loopView.base);
// lower to cf
runGroup(PipelineGroups::cfPasses(), cfFunc);
```

- [ ] **Step 3: Mark transitional passes explicitly**

In the code comments and docs, mark:

```cpp
// Transitional placement:
// GEPOptimizePass stays in CF cleanup for now and will later split into
// LoopAddressCanonicalizePass once canonical counted-loop lowering is stable.
```

- [ ] **Step 4: Add migration regression tests**

Extend `tests/test_o1_optimizations.py` with assertions that:

- legacy `-O1` still runs the same stable pass chain
- `--six-layer-demo -O1` runs without dropping `TailCallElimPass`, `Mem2RegPass`, or `IndVarSimplifyPass`

- [ ] **Step 5: Verify grouped execution**

Run: `python3 tests/test_o1_optimizations.py`
Expected: the existing stable-path tests still pass, and the new dual-path tests pass.

### Task 6: Add Demo Acceptance Cases And Cutover Rules

**Files:**
- Modify: `workspace_atlas/20_current_project/six_layer_thin_skeleton_strategy.md`
- Create: `tests/six_layer_demo_cases/00_return.sy`
- Create: `tests/six_layer_demo_cases/10_if_while.sy`
- Create: `tests/six_layer_demo_cases/20_loop_array.sy`

- [ ] **Step 1: Add representative demo cases**

Create:

`tests/six_layer_demo_cases/00_return.sy`
```c
int main(){ return 0; }
```

`tests/six_layer_demo_cases/10_if_while.sy`
```c
int main(){
  int i=0,sum=0;
  while(i<4){
    if(i%2==0) sum=sum+i;
    i=i+1;
  }
  return sum;
}
```

`tests/six_layer_demo_cases/20_loop_array.sy`
```c
int a[4][4];
int main(){
  int i=0,j=0,sum=0;
  while(i<4){
    j=0;
    while(j<4){
      a[i][j]=i+j;
      sum=sum+a[i][j];
      j=j+1;
    }
    i=i+1;
  }
  return sum;
}
```

- [ ] **Step 2: Document cutover criteria**

Append to `workspace_atlas/20_current_project/six_layer_thin_skeleton_strategy.md`:

```md
## Cutover Criteria

The six-layer path may replace legacy stable O1 only after:
1. all three demo cases compile and run correctly under `--six-layer-demo -O1`
2. the 14 stable passes all have explicit target layers
3. the existing functional O1 suite shows no regression on a representative slice
4. the six-layer path has layer-level printer/verifier coverage
```

- [ ] **Step 3: Verify demo cases compile**

Run:

```bash
python3 tests/run_cases.py tests/six_layer_demo_cases/*.sy --compiler-arg -O1 --compiler-arg=--six-layer-demo
```

Expected: all demo cases compile; runtime correctness may initially be partial, but compiler crashes are not allowed.

### Task 7: Self-Review And Handoff

**Files:**
- Verify all files touched in this plan

- [ ] **Step 1: Spec coverage audit**

Check that the implementation covers:
- six-layer thin skeleton
- 14-pass migration policy
- dual-pipeline transition
- fallback and verifier rules

- [ ] **Step 2: Placeholder scan**

Run: `rg -n "TODO|TBD|implement later|fill in details" docs/superpowers/specs/2026-05-17-six-layer-thin-skeleton-design.md workspace_atlas/20_current_project/six_layer_thin_skeleton_strategy.md`
Expected: no matches

- [ ] **Step 3: Path consistency check**

Run: `find src/ir src/lowering src/opt -maxdepth 2 -type f | sort`
Expected: the files named in this plan exist after implementation
