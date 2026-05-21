# Phase G3 Hot Constant Div/Rem Lowering Design

**Context**

Phase G2 has now provided a stable five-run benchmark/scoring pipeline and fresh assembly evidence.

The first fresh `latest` scoreboard shows:

- `fft0` has the largest absolute runtime gap vs modern `O2/O3`
- `conv2d-1` also has a large absolute gap
- `crc1` and `crypto-1` have especially poor relative scores

The new `ours` assembly artifacts make one pattern obvious across multiple hotspots:

- `conv2d-1`: `%65535` and `%97` still lower to `sdiv`
- `fft0`: `%998244353` still lowers to `sdiv`
- `crc1`: `%19260817` still lowers to `sdiv`

The current backend already handles power-of-two signed div/rem via shift-based lowering, but it falls back to `sdiv` for non-power-of-two constants.

**Problem**

Leaving hot constant div/rem on `sdiv` wastes a predictable AArch64 optimization opportunity that modern compilers already capture with magic-multiply sequences.

**Approaches Considered**

1. Implement a full general signed constant-division framework now.
   This is larger than needed for the current hotspots and would expand scope too early.

2. Add a narrow table-driven lowering path for the small set of benchmark-proven hot constants.
   This directly targets the current evidence and fits the project’s incremental Phase G style.

3. Skip constant div/rem and move straight to bitwise idiom recognition.
   Valuable later, but the fresh asm evidence shows `sdiv` is still a cross-case low-level gap today.

**Recommendation**

Use approach 2 first.

**Design**

Treat this as `Phase G3`.

Add a small constant-division table in `compiler/src/lir/codegen.cpp` for the first hotspot-proven signed divisors:

- `97`
- `65535`
- `998244353`
- `19260817`

Support both positive and negative divisors conservatively:

- division by negative constant reuses the positive lowering and negates the quotient
- remainder by negative constant reuses the positive divisor, since C-style signed remainder has the dividend’s sign

Implementation boundary:

- keep the existing power-of-two path unchanged
- insert the new path only when the divisor operand is a compile-time integer constant already tracked by the backend
- use a tiny table with precomputed magic values and shifts instead of introducing a generic synthesis algorithm
- support the two shapes needed by the current hotspots:
  - direct `smull + asr + sign-fix`
  - high-half `smull + lsr 32 + add dividend + asr + sign-fix`

For remainder:

- compute the quotient with the same narrow lowering
- emit `msub` with the absolute divisor to reconstruct the remainder

Out of scope for G3:

- arbitrary non-constant divisors
- a complete compiler-wide div/rem canonicalization pass
- bitwise idiom recognition
- recursive specialization or helper inlining

**Testing**

Add:

- an asm regression that proves hot non-power-of-two constant div/rem no longer emits `sdiv`
- a runtime regression covering signed semantics for representative hotspot constants

Then re-run the benchmark slice from G2 to see whether the fresh `latest` scoreboard improves on `conv2d-1`, `fft0`, and possibly `crc1`.

**Success Criteria**

- the new asm regression fails before implementation
- after implementation, hotspot constant div/rem emits `smull`/`msub` sequences instead of `sdiv`
- runtime behavior remains correct for signed division and remainder
- fresh benchmark artifacts show the updated `latest` state and Phase G docs point to the next highest-value optimization gap
