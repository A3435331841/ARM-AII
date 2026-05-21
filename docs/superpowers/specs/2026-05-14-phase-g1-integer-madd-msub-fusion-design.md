# Phase G1 Integer `madd/msub` Fusion Design

**Context**

Phase F closed with fresh O1 correctness proof and a curated hotspot audit.

That audit showed the current HIR loop-entry work is now good enough that the next gains should come from low-level arithmetic/codegen improvement instead of another tiny guard family:

- `conv2d-1` and `01_mm1` both spend large amounts of time in multiply-accumulate inner loops
- `fft0`, `03_sort1`, and `crc1` also benefit from tighter scalar arithmetic emission

The current backend already emits:

- `mul`
- `add`
- `sub`
- `msub` only as part of generic `%` lowering after `sdiv`

But it still misses the very common two-instruction idioms:

- `tmp = a * b; out = tmp + c`
- `tmp = a * b; out = c - tmp`

**Problem**

Without a narrow fused emission path, the backend keeps materializing a temporary multiply result, then immediately reloading or reusing it for add/sub. This leaves clear AArch64 opportunities unused in the hottest scalar loop bodies.

**Approaches Considered**

1. Add a general arithmetic DAG combiner in HIR or MIR first.
   This is too large for the first slice of the new phase.

2. Add a narrow backend pattern that recognizes one local `Mul -> Add/Sub` pair and emits `madd/msub`.
   This is small, testable, and directly aligned with the hotspot audit.

3. Skip fused arithmetic and start with helper-function inlining first.
   Useful later, but it does not hit as many existing hot scalar loops immediately.

**Recommendation**

Use approach 2 first.

**Design**

Restrict G1 to integer scalar local-pair fusion inside `lir/codegen.cpp`.

Recognize only:

- `Mul(dest_m, lhs, rhs)` followed immediately by `Add(dest_a, dest_m, other)` or `Add(dest_a, other, dest_m)`
- `Mul(dest_m, lhs, rhs)` followed immediately by `Sub(dest_s, other, dest_m)`

Additional guardrails:

- the multiply result must have a single use
- all participating values must be integer scalar values
- the fused result is written to the second instruction's destination
- the second instruction is skipped after fused emission

Out of scope for G1:

- floating-point fused multiply-add
- deeper arithmetic DAG reassociation
- `a * b - c` or more general subtract shapes
- cross-block or non-adjacent matching

**Testing**

Add:

- one asm regression proving `a * b + c` emits `madd`
- one asm regression proving `c - a * b` emits `msub`
- one runtime regression proving the fused integer path preserves behavior

**Success Criteria**

- the new asm tests fail before implementation
- after implementation, the same sources emit `madd` / `msub`
- runtime behavior remains correct
