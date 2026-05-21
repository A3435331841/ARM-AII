# plan.md Gap Notes

## Status

Current state:
- Project structure is largely aligned with `plan.md`.
- Major implementation paths have been moved into the planned directories.
- `compiler`, `sycc-opt`, and `sycc-translate` all build successfully.
- The remaining gaps are mostly about implementation depth, not missing files.

Build status at the time of this note:
- `cmake --build compiler/build -j4` passes

## Already Aligned

- `HIR/MIR/LIR` headers are split into planned file groups instead of staying only in monolithic aggregate headers.
- `PassBuilder` is a real pipeline builder, not an empty placeholder.
- `HIR -> MIR` lowering main implementation now lives in:
  `compiler/src/CodeGen/HIRToMIRLowering.cpp`
- AArch64 frame lowering main implementation now lives in:
  `compiler/src/Target/AArch64/AArch64FrameLowering.cpp`
- AArch64 instruction selection main implementation now lives in:
  `compiler/src/Target/AArch64/AArch64ISelPattern.cpp`
- Register allocation main implementation now lives in:
  `compiler/src/CodeGen/RegAlloc/RegAllocGreedy.cpp`
- `SelectionDAG`, `InstrEmitter`, scheduling, vectorization, and polyhedral helper modules are all connected into the real flow.
- `sycc-opt` and `sycc-translate` are now real tools, not just empty directories.
- The build now uses a reusable core library:
  `sycc_core`

## Remaining Gaps Vs plan.md

### 1. Pass Infrastructure Is Simpler Than plan.md

Files:
- `compiler/include/PassManager/Pass.h`
- `compiler/include/PassManager/AnalysisManager.h`
- `compiler/include/PassManager/PassManager.h`
- `compiler/include/PassManager/PassBuilder.h`

Current gap:
- Works, but is still a simplified pass framework.
- Does not fully implement the richer `PreservedAnalyses` and adaptor model described in `plan.md`.
- No true loop pass manager / module-to-function adaptor / call-graph SCC framework as described there.

### 2. HIR Does Not Yet Implement Full Affine/Dialect Semantics

Files:
- `compiler/include/HIR/AffineExpr.h`
- `compiler/include/HIR/AffineMap.h`
- `compiler/include/HIR/HIRDialect.h`
- `compiler/include/HIR/HIRBasicBlock.h`

Current gap:
- These now exist and are no longer empty placeholders.
- They are still lightweight containers, not a full affine dialect / region system.
- `plan.md` expects richer high-level loop and array semantics than the current HIR provides.

### 3. SelectionDAG Is Still Lightweight

Files:
- `compiler/include/CodeGen/SelectionDAG/SelectionDAG.h`
- `compiler/include/CodeGen/SelectionDAG/SelectionDAGBuilder.h`
- `compiler/include/CodeGen/SelectionDAG/DAGCombiner.h`
- `compiler/include/CodeGen/SelectionDAG/LegalizeDAG.h`
- `compiler/include/CodeGen/SelectionDAG/InstrEmitter.h`
- `compiler/include/Target/AArch64/AArch64ISelDAG.h`

Current gap:
- The chain exists and is used in the LIR path.
- It is still a lightweight representation and dispatch path.
- It is not yet the full DAG legalization / combine / emission system implied by `plan.md`.

### 4. AArch64 Backend Support Classes Are Still Minimal

Files:
- `compiler/include/Target/AArch64/AArch64InstrInfo.h`
- `compiler/include/Target/AArch64/AArch64RegisterInfo.h`
- `compiler/include/Target/AArch64/AArch64CallingConv.h`
- `compiler/include/Target/AArch64/AArch64MCInst.h`
- `compiler/include/Target/AArch64/AArch64ISelDAG.h`

Current gap:
- These are no longer empty shells.
- They are still small helper interfaces rather than full target backend subsystems.

### 5. Scheduling Is Functional But Still Heuristic

Files:
- `compiler/include/CodeGen/Scheduling/ScheduleDAG.h`
- `compiler/include/CodeGen/Scheduling/SchedStrategy.h`
- `compiler/include/CodeGen/Scheduling/MachineScheduler.h`
- `compiler/include/CodeGen/Scheduling/PreRAScheduler.h`
- `compiler/include/CodeGen/Scheduling/PostRAScheduler.h`
- `compiler/include/CodeGen/Scheduling/CortexA53SchedModel.h`

Current gap:
- These modules are real and connected.
- The scheduler is still much simpler than the strategy/model described in `plan.md`.
- It does not yet match a full A53-aware machine scheduling implementation.

### 6. Register Allocation Variants Still Share One Main Strategy

Files:
- `compiler/src/CodeGen/RegAlloc/RegAllocGreedy.cpp`
- `compiler/src/CodeGen/RegAlloc/RegAllocFast.cpp`
- `compiler/src/CodeGen/RegAlloc/RegAllocLinearScan.cpp`
- `compiler/src/CodeGen/RegAlloc/RegAllocGraphColoring.cpp`
- `compiler/src/CodeGen/RegAlloc/RegAllocPBQP.cpp`
- `compiler/src/CodeGen/RegAlloc/HopfieldRegAlloc.cpp`

Current gap:
- All variants now build and expose real entry points.
- Only `RegAllocGreedy` carries the real allocation logic.
- The other variants currently defer to the greedy allocator instead of implementing independent algorithms.

### 7. Polyhedral Support Is Still Pattern-Based

Files:
- `compiler/include/Transforms/Polyhedral/ScopInfo.h`
- `compiler/include/Transforms/Polyhedral/PolyhedralModel.h`
- `compiler/include/Transforms/Polyhedral/ScheduleOptimizer.h`
- `compiler/include/Transforms/Polyhedral/CodeGeneration.h`
- `compiler/src/Transforms/Polyhedral/PolyhedralTile.cpp`
- `compiler/src/Transforms/Polyhedral/CodeGeneration.cpp`

Current gap:
- These modules are now wired into the current transformation flow.
- The implementation is still based on pattern recognition and helper models.
- It is not yet a full polyhedral framework in the sense implied by `plan.md`.

### 8. Parallel Runtime/Emission Is Still Simplified

Files:
- `compiler/include/Parallel/ParallelRuntime.h`
- `compiler/include/Parallel/ParallelLoopEmit.h`
- `compiler/src/Parallel/ParallelRuntime.cpp`
- `compiler/src/Parallel/ParallelLoopEmit.cpp`
- `compiler/src/Transforms/Parallel/AutoParallelReal.cpp`
- `compiler/runtime/parallel_rt.c`

Current gap:
- The modules are real and connected.
- Worker-count policy and threshold logic exist.
- It is still not a full pinned-thread runtime and custom MIR `ParallelForInst` ecosystem as suggested by `plan.md`.

### 9. Some Analyses Are Present But Still Shallow

Files:
- `compiler/src/Analysis/BranchProbability.cpp`
- `compiler/src/Analysis/BlockFrequency.cpp`
- `compiler/src/Analysis/CallGraph.cpp`
- `compiler/src/Analysis/DependenceAnalysis.cpp`
- `compiler/src/Analysis/GlobalsModRef.cpp`
- `compiler/src/Analysis/CostModel.cpp`
- `compiler/src/Analysis/LoopNestAnalysis.cpp`
- `compiler/src/Analysis/LiveIntervals.cpp`
- `compiler/src/Analysis/ReachingDefinitions.cpp`
- `compiler/src/Analysis/DomTree.cpp` (PostDomTree part)

Current gap:
- These modules now compute results and are registered into `AnalysisManager`.
- Several of them still use conservative or heuristic implementations.
- They do not yet reach the sophistication implied by the design text in `plan.md`.

### 10. Tools Exist, But Are Still Driver-Frontends

Files:
- `compiler/tools/sycc-opt/main.cpp`
- `compiler/tools/sycc-translate/main.cpp`

Current gap:
- Both tools now build and run.
- They are still thin frontends over the common driver.
- They are not yet a broader standalone optimizer / translation ecosystem.

## Good Next Steps

Recommended next priorities if this work resumes:

1. Deepen `SelectionDAG` and `AArch64ISelDAG` so they become real independent lowering machinery.
2. Implement at least one truly independent alternative register allocator (`LinearScan` is the easiest next target).
3. Strengthen the scheduling stack beyond current heuristic block ordering.
4. Expand polyhedral support beyond pattern-based matmul-style handling.
5. Improve the parallel runtime/emission path toward the runtime and IR model described in `plan.md`.
6. Deepen the conservative analysis modules into richer implementations where optimization quality depends on them.

## Notes

- This note intentionally focuses on differences from `plan.md`, not on everything already implemented.
- The remaining gaps are mostly semantic depth gaps, not missing-directory gaps.
