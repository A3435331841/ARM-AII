# Latest Benchmark Scoreboard

| Case | Ours | O2 | O3 | Score vs O2 | Score vs O3 | Gap vs O2 (ms) | Gap vs O3 (ms) |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 01_mm1 | 42246.985 | 6193.452 | 5929.361 | 14.660 | 14.035 | 36053.533 | 36317.624 |
| h-5-01 | 32895.583 | 11770.108 | 13379.234 | 35.780 | 40.672 | 21125.476 | 19516.349 |
| many_mat_cal-1 | 60062.720 | 31418.382 | 37273.231 |  |  |  |  |
| matmul1 | 55083.549 | 13577.993 | 14000.042 | 24.650 | 25.416 | 41505.556 | 41083.507 |
| sl1 | 27872.124 | 2487.475 | 1972.690 | 8.925 | 7.078 | 25384.649 | 25899.434 |
| transpose0 | 10964.863 | 1333.700 | 877.604 | 12.163 | 8.004 | 9631.163 | 10087.259 |

- Average score vs O2: 19.236
- Average score vs O3: 19.041
- Scored cases vs O2: 5
- Scored cases vs O3: 5

## Hotspots

- matmul1: worst gap 41505.556 ms, score vs O2 24.650, score vs O3 25.416
- 01_mm1: worst gap 36317.624 ms, score vs O2 14.660, score vs O3 14.035
- sl1: worst gap 25899.434 ms, score vs O2 8.925, score vs O3 7.078
- h-5-01: worst gap 21125.476 ms, score vs O2 35.780, score vs O3 40.672
- transpose0: worst gap 10087.259 ms, score vs O2 12.163, score vs O3 8.004
