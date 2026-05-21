# Latest Benchmark Scoreboard

| Case | Ours | O2 | O3 | Score vs O2 | Score vs O3 | Gap vs O2 (ms) | Gap vs O3 (ms) |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 01_mm1 | 51783.078 | 7463.165 | 6873.916 | 14.412 | 13.274 | 44319.913 | 44909.162 |
| h-5-01 | 38436.213 | 12604.472 | 14101.013 | 32.793 | 36.687 | 25831.741 | 24335.200 |
| many_mat_cal-1 | 60062.934 | 33193.950 | 37225.422 |  |  |  |  |
| matmul1 | 58372.304 | 16482.440 | 16050.976 | 28.237 | 27.498 | 41889.864 | 42321.327 |
| sl1 | 31767.834 | 4433.877 | 2664.969 | 13.957 | 8.389 | 27333.957 | 29102.865 |
| transpose0 | 12734.397 | 1492.081 | 1027.057 | 11.717 | 8.065 | 11242.316 | 11707.341 |

- Average score vs O2: 20.223
- Average score vs O3: 18.783
- Scored cases vs O2: 5
- Scored cases vs O3: 5

## Hotspots

- 01_mm1: worst gap 44909.162 ms, score vs O2 14.412, score vs O3 13.274
- matmul1: worst gap 42321.327 ms, score vs O2 28.237, score vs O3 27.498
- sl1: worst gap 29102.865 ms, score vs O2 13.957, score vs O3 8.389
- h-5-01: worst gap 25831.741 ms, score vs O2 32.793, score vs O3 36.687
- transpose0: worst gap 11707.341 ms, score vs O2 11.717, score vs O3 8.065
