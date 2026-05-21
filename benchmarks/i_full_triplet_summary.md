# Full Triplet Performance Audit Summary

Date: 2026-05-15

This is the consolidated summary restored from the grouped `ours/O2/O3` quick audit over the full performance suite. The raw grouped benchmark directories were temporary; this file keeps the merged result in one place.

## Family Summary

| Family | Ours Total ms | O2 Total ms | O3 Total ms | Score vs O2 | Score vs O3 | Ours Bad | O2 Bad | O3 Bad |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| `01_mm` | 180200.7 | 20224.4 | 16932.3 | - | - | 3 | 0 | 0 |
| `many_mat_cal` | 180183.9 | 120335.6 | 133955.3 | - | - | 3 | 0 | 0 |
| `matmul` | 180173.6 | 44501.5 | 44587.1 | - | - | 3 | 0 | 0 |
| `h-1` | 138643.6 | 43548.1 | 42591.1 | 12.3 | 12.9 | 2 | 0 | 0 |
| `h-5` | 129390.3 | 26019.8 | 30210.9 | 20.1 | 23.3 | 0 | 0 | 0 |
| `h-4` | 114902.6 | 15164.9 | 14871.4 | - | - | 3 | 3 | 3 |
| `huffman` | 99283.4 | 145352.2 | 140995.3 | 146.4 | 142.0 | 0 | 0 | 0 |
| `h-8` | 82274.6 | 22429.9 | 21752.5 | 27.3 | 26.4 | 0 | 0 | 0 |
| `transpose` | 77240.6 | 7845.4 | 4411.4 | 10.2 | 5.7 | 0 | 0 | 0 |
| `sl` | 55585.0 | 4189.1 | 3815.7 | 7.5 | 6.9 | 0 | 0 | 0 |
| `shuffle` | 31226.7 | 24252.2 | 24985.0 | 77.7 | 80.0 | 0 | 0 | 0 |
| `03_sort` | 18618.9 | 13573.4 | 12964.0 | 72.9 | 69.6 | 0 | 0 | 0 |
| `knapsack_naive` | 6031.9 | 3343.3 | 1762.9 | 55.4 | 29.2 | 0 | 0 | 0 |
| `fft` | 5312.9 | 18317.9 | 20121.1 | 344.8 | 378.7 | 0 | 0 | 0 |
| `h-10` | 1396.4 | 583.0 | 574.4 | 51.1 | 55.0 | 0 | 2 | 2 |
| `crypto` | 1088.4 | 250.4 | 239.4 | 23.0 | 22.0 | 0 | 0 | 0 |
| `conv2d` | 435.3 | 1008.2 | 975.7 | 231.6 | 224.1 | 0 | 0 | 0 |
| `crc` | 83.2 | 53.9 | 55.7 | 64.8 | 66.9 | 0 | 0 | 0 |
| `h-9` | 55.1 | 51.8 | 49.5 | 94.1 | 90.0 | 0 | 0 | 0 |
| `optimization_scheduling` | 43.6 | 41.9 | 40.5 | - | - | 3 | 0 | 0 |

## Top O2 Gaps

| Case | Gap vs O2 (ms) | Ours | O2 | O3 | Statuses |
| --- | ---: | ---: | ---: | ---: | --- |
| `sl1` | 37233.288 | 40031.520 | 2798.232 | 2364.352 | `ok/ok/ok` |
| `h-5-02` | 35150.194 | 44028.530 | 8878.337 | 10279.454 | `ok/ok/ok` |
| `h-5-01` | 34721.152 | 43436.350 | 8715.198 | 10334.550 | `ok/ok/ok` |
| `h-5-03` | 33499.197 | 41925.416 | 8426.218 | 9596.918 | `ok/ok/ok` |
| `transpose2` | 26392.229 | 30256.056 | 3863.827 | 1745.923 | `ok/ok/ok` |
| `transpose1` | 25628.528 | 27895.325 | 2266.798 | 1538.739 | `ok/ok/ok` |
| `h-8-02` | 20241.327 | 27756.960 | 7515.633 | 7162.863 | `ok/ok/ok` |
| `h-8-01` | 20058.390 | 27463.007 | 7404.617 | 7361.376 | `ok/ok/ok` |
| `h-8-03` | 19545.015 | 27054.627 | 7509.613 | 7228.296 | `ok/ok/ok` |
| `transpose0` | 17374.362 | 19089.174 | 1714.812 | 1126.723 | `ok/ok/ok` |
| `h-1-02` | 16237.920 | 18522.395 | 2284.475 | 2382.908 | `ok/ok/ok` |
| `sl2` | 9951.815 | 10927.269 | 975.455 | 916.961 | `ok/ok/ok` |
| `sl3` | 4210.821 | 4626.225 | 415.404 | 534.405 | `ok/ok/ok` |
| `03_sort1` | 4051.041 | 15870.477 | 11819.437 | 10733.688 | `ok/ok/ok` |
| `shuffle0` | 3547.606 | 7557.514 | 4009.908 | 4023.894 | `ok/ok/ok` |
| `shuffle1` | 3086.062 | 19561.015 | 16474.953 | 16984.242 | `ok/ok/ok` |
| `knapsack_naive-2` | 977.340 | 2092.575 | 1115.235 | 569.610 | `ok/ok/ok` |
| `knapsack_naive-1` | 905.866 | 1961.945 | 1056.079 | 605.816 | `ok/ok/ok` |
| `03_sort3` | 854.904 | 2233.197 | 1378.293 | 1853.050 | `ok/ok/ok` |
| `knapsack_naive-3` | 805.411 | 1977.386 | 1171.975 | 587.436 | `ok/ok/ok` |

## Notes

- `optimization_scheduling1/2/3`: only `ours` mismatches; `O2/O3` are correct, so this is a real correctness blocker.
- `h-4-*`: `ours/O2/O3` all mismatch or timeout, so this family should not be treated as an ours-only regression.
- `conv2d`, `fft`, and `huffman` are already ahead of `O2/O3`; avoid harming them while improving the lagging families.
