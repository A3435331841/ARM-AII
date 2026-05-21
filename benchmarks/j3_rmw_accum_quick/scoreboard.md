# Latest Benchmark Scoreboard

| Case | Ours | O2 | O3 | Score vs O2 | Score vs O3 | Gap vs O2 (ms) | Gap vs O3 (ms) |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 01_mm1 | 44961.481 | 11170.481 | 9006.381 | 24.845 | 20.031 | 33791.000 | 35955.100 |
| h-5-01 | 32660.889 | 10706.930 | 11271.553 | 32.782 | 34.511 | 21953.959 | 21389.336 |
| many_mat_cal-1 | 60063.049 | 31515.005 | 37791.137 |  |  |  |  |
| matmul1 | 49706.207 | 33471.515 | 13526.357 | 67.339 | 27.213 | 16234.692 | 36179.850 |
| sl1 | 26843.358 | 2284.824 | 1928.556 | 8.512 | 7.184 | 24558.534 | 24914.802 |
| transpose0 | 10726.400 | 1307.101 | 855.531 | 12.186 | 7.976 | 9419.299 | 9870.869 |

- Average score vs O2: 29.133
- Average score vs O3: 19.383
- Scored cases vs O2: 5
- Scored cases vs O3: 5

## Hotspots

- matmul1: worst gap 36179.850 ms, score vs O2 67.339, score vs O3 27.213
- 01_mm1: worst gap 35955.100 ms, score vs O2 24.845, score vs O3 20.031
- sl1: worst gap 24914.802 ms, score vs O2 8.512, score vs O3 7.184
- h-5-01: worst gap 21953.959 ms, score vs O2 32.782, score vs O3 34.511
- transpose0: worst gap 9870.869 ms, score vs O2 12.186, score vs O3 7.976
