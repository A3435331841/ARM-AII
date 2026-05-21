# Phase H Compliance And Fast Scoring Design

## Context

Phase G improved the hot benchmark slice from low-30 average score to about `47.3` against cached `O2/O3` means, with `crc1` reaching about `82`. The next stage must keep improving toward and beyond the old `arm_136` reference score, but it must not inherit the old project's contest-risky habit of specializing by sample or function name.

The contest statement explicitly lists optimizations for particular case names or function names as invalid. Phase H therefore treats the old project as read-only evidence for useful optimization ideas, not as a source of direct special-case rewrites.

## Design

Phase H has two work streams that share one rule: every optimization must be structural and semantic.

1. The benchmark workflow becomes fixed-baseline driven. `benchmarks/latest` remains the intentional five-run `ours/O2/O3` baseline artifact, but normal iteration runs only our compiler once and merges cached `O2/O3` values for scoring.
2. The optimization workflow starts from the current hotspot order: `fft0` first, then `conv2d-1` and `crypto-1`, while keeping `crc1` guarded so the G5 bitwise win does not regress.
3. G5's bit-loop rewrite is treated as a useful but narrow structural idiom. Further bitwise or helper rewrites must strengthen semantic proof or fire on general IR structure, not on `_and`, `_xor`, `_or`, `multiply`, `power`, or benchmark filenames.

## Benchmark Contract

`compiler/tests/bench_cases.py` should support:

- full baseline refresh: run `ours o2 o3` with `--repeat 5` and write `benchmarks/latest`;
- fast iteration: run `ours` with `--repeat 1`, load cached `O2/O3` values from `benchmarks/latest`, and write a comparable scoreboard;
- asm evidence: keep emitting our latest asm while preserving links to cached baseline asm when available;
- summary metadata that makes it clear whether baseline values were freshly run or loaded from a cache.

## Phase H Subphase Plan

Phase H should stay at five meaningful subphases:

1. H1: cached-baseline quick scoring.
2. H2: compliance audit and semantic tightening of bit/helper rewrites.
3. H3: structural `fft0` recursive-helper and constant-exponent optimization.
4. H4: structural `conv2d` / `crypto` hotspot cleanup.
5. H5: full Phase H audit, refreshed baseline decision, and Phase I seed.

## Acceptance Criteria

- Quick scoring can compare a one-run `ours` result against cached five-run `O2/O3` baselines without rerunning modern compilers.
- Scoreboard rows still use the same `100 * baseline / ours` formula and can exceed `100`.
- Documentation distinguishes baseline refresh from daily iteration.
- No new optimization is keyed by sample name, function name, or old project directory name.
- Each subphase leaves plan plus execution notes aligned with the actual current state.
