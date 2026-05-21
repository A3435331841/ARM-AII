# Phase I3 Fixed Local Const Tables Design

**Goal:** Remove runtime overhead from fixed local integer tables that are built once, never escape, and are read-only after initialization.

**Scope:** This design is intentionally narrow. It handles one-dimensional local `int` arrays whose values are produced by a single-latch forward loop of the form `i = const; while (i < bound) { ...; i = i + 1; }`, where the loop body only uses constant arithmetic, compares on the induction variable, and stores deterministic values into those arrays. Later array uses must stay read-only.

**Approach:**

1. Detect fixed-trip initialization loops with one scalar induction slot and one latch.
2. Evaluate the loop body offline for each iteration under a concrete induction value, following the real CFG path and recording deterministic stores into candidate arrays.
3. Require each candidate array to be fully initialized across the fixed trip count and to be read-only after the loop.
4. Replace the local array `Alloca` with a synthetic `GlobalAddr` backed by a synthesized module global initializer.
5. Bypass the runtime initialization loop and preserve the induction variable's post-loop value.

**Why this shape:** `crypto-1` exposes `k[64]` and `s[64]` as the dominant fixed local table pattern, but the optimization is keyed only by IR structure: local allocas, fixed forward loop, deterministic stores, and post-init read-only use.

**Non-goals for I3:**

- No float arrays.
- No multi-dimensional or layered GEP tables.
- No arrays that are written after initialization or passed to calls.
- No general trip-count cleanup or path-sensitive load-to-immediate folding inside later loops; that moves to I4.
