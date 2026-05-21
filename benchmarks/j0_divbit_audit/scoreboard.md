# Latest Benchmark Scoreboard

| Case | Ours | O2 | O3 | Score vs O2 | Score vs O3 | Gap vs O2 (ms) | Gap vs O3 (ms) |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 01_mm1 | 48723.625 | 6559.850 | 5636.724 | 13.463 | 11.569 | 42163.775 | 43086.901 |
| h-5-01 | 34282.386 | 10047.929 | 11533.830 | 29.309 | 33.644 | 24234.457 | 22748.556 |
| many_mat_cal-1 | 60007.120 | 36966.486 | 37918.662 |  |  |  |  |
| matmul1 | 52149.044 | 13745.386 | 14262.992 | 26.358 | 27.350 | 38403.658 | 37886.052 |
| sl1 | 27871.902 | 2289.953 | 2072.412 | 8.216 | 7.435 | 25581.949 | 25799.490 |
| transpose0 | 11270.356 | 1334.699 | 854.031 | 11.843 | 7.578 | 9935.657 | 10416.325 |

- Average score vs O2: 17.838
- Average score vs O3: 17.515
- Scored cases vs O2: 5
- Scored cases vs O3: 5

## Hotspots

- 01_mm1: worst gap 43086.901 ms, score vs O2 13.463, score vs O3 11.569
- matmul1: worst gap 38403.658 ms, score vs O2 26.358, score vs O3 27.350
- sl1: worst gap 25799.490 ms, score vs O2 8.216, score vs O3 7.435
- h-5-01: worst gap 24234.457 ms, score vs O2 29.309, score vs O3 33.644
- transpose0: worst gap 10416.325 ms, score vs O2 11.843, score vs O3 7.578
