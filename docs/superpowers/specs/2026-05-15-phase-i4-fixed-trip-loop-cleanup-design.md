# Phase I4 Fixed-Trip Loop Cleanup Design

**Goal:** Continue shrinking `crypto-1` by removing branch-local constant-table loads that remain after I3 staticizes local `k/s` tables.

**Scope:** This first I4 slice is deliberately narrower than a general fixed-trip loop optimizer. It folds `Load(GEP(global_const_table, idx))` when the current block is reached through a unique branch chain that constrains `idx` to a range whose table values are uniform.

**Approach options considered:**

1. **Branch-local table-load folding**  
   Reuse I3's synthesized read-only tables and current CFG shape. Infer branch-local index ranges from dominating compares, fold only interval-uniform table loads, and let existing constant/copy cleanup remove the surrounding noise.  
   **Chosen**: smallest safe step with direct benefit to `pseudo_md5` `s[i]` and part of `k[i]`.

2. **Tiny fixed-trip loop unrolling**  
   Target loops like `while (j < s_amount)` directly.  
   Rejected for now because the bound is not a compile-time constant until table loads are improved upstream.

3. **General fixed-trip scalar-loop canonicalization**  
   Broaden loop-carried scalar cleanup across the 64-round body.  
   Rejected for now because the proof surface is much larger and riskier than needed for the next safe gain.

**Concrete I4 slice:**

- treat initialized read-only global `int` arrays, including I3's `__o1_local_const_table_*`
- accept exact constant indices or branch-local interval constraints collected from a unique predecessor chain
- only fold when every table element in the proven interval has the same value
- do not fold through merges, unknown stores, calls, or non-uniform intervals

**Expected effect:** Fold `pseudo_md5`'s `s[i]` loads to immediate `7/5/4/6` on branch-local paths, partially fold `k[i]` on its uniform regions, and expose the inner rotate/count logic to existing scalar cleanup.
