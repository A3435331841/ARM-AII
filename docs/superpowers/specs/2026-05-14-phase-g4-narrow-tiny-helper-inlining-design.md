# Phase G4 Narrow Tiny-Helper Inlining Design

**Context**

Phase G3 removed a cross-case low-level `sdiv` gap, but the fresh `latest` assembly evidence still shows obvious helper-call overhead in current hotspots:

- `conv2d-1` still contains many `bl idx`
- `crc1` still contains tiny helper calls such as `rotr8`
- `crypto-1` still contains tiny rotate/helper calls such as `rotl1`, `rotl5`, and `rotl30`

By contrast, the current `O1` optimizer has no interprocedural helper inlining at all. That means even trivially pure scalar helpers still pay call/argument/return overhead and also block downstream local codegen improvements such as `madd/msub` fusion.

**Problem**

We are already matching more hotspot arithmetic locally, but those gains stop at call boundaries. Leaving obvious single-block pure helpers as calls is now a higher-value gap than inventing another broad HIR matcher family.

**Approaches Considered**

1. Add a general-purpose inliner now.
   This is too large for the current phase and would expand Phase G beyond its hotspot-driven scope.

2. Add a narrow module-level helper inliner for single-block pure scalar functions.
   This directly targets the current assembly evidence and keeps the implementation boundary clear.

3. Skip helper inlining and move straight to bitwise idiom recognition.
   That remains valuable for `crc1` and `crypto-1`, but `conv2d-1` still has repeated `idx` calls that are cheaper to remove first.

**Recommendation**

Use approach 2 first.

**Design**

Treat this as `Phase G4`.

Add a narrow helper-inlining pass near the start of `PassManager::runO1`, before the existing scalar promotion and local simplification pipeline.

Eligible callees must satisfy all of the following:

- exactly one basic block
- terminates with a direct `Ret`
- scalar parameters only
- scalar return only
- no `Call` / `SysYCall`
- no `Store`, `GEP`, `MemZero`, `GlobalAddr`, `Br`, `CondBr`, `Phi`
- instruction body limited to:
  - parameter `Alloca`
  - `Load` directly from those parameter allocas
  - scalar constant materialization
  - pure scalar arithmetic / compare / copy / cast instructions

Inlining strategy:

- inline at `Call` sites only
- clone the pure instruction chain into the caller block
- rewrite loads from callee parameter allocas into `Copy` from actual call arguments
- map the callee return value back into the caller’s destination register with a final `Copy` when needed
- iterate to a fixpoint so leaf helpers can enable their callers to become inlineable on the next round

This keeps the pass small while still allowing patterns such as:

- `idx(r, c, n) -> r * n + c`
- simple rotate/divide helpers that are already single-block pure scalar code

Out of scope for G4:

- recursive helpers such as `multiply` or `power`
- loop helpers such as `get_random`
- helpers with memory effects or control flow
- heuristic thresholds, code-size budgeting, or generic IPA infrastructure

**Testing**

Add:

- an asm regression proving an `idx`-style helper call disappears under `-O1`
- a runtime regression proving tiny-helper inlining preserves behavior
- a boundary regression proving branching helpers are still not inlined

Then rerun the targeted `O1` test slice and refresh the benchmark subset so Phase G records the actual post-G4 state.

**Success Criteria**

- the new asm regression fails before implementation because `bl idx` (or equivalent tiny helper call) is still present
- after implementation, eligible tiny helper calls disappear from `-O1` assembly
- existing local arithmetic optimizations still compose with the inlined code
- fresh verification and benchmark artifacts show the real post-G4 position before moving to G5
