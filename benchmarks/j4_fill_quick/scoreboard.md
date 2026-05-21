# Latest Benchmark Scoreboard

| Case | Ours | O2 | O3 | Score vs O2 | Score vs O3 | Gap vs O2 (ms) | Gap vs O3 (ms) |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 01_mm1 | 41991.082 | 6258.772 | 5809.307 | 14.905 | 13.835 | 35732.311 | 36181.775 |
| h-5-01 | 32637.079 | 10292.043 | 12400.993 | 31.535 | 37.997 | 22345.036 | 20236.085 |
| many_mat_cal-1 | 60062.604 | 31591.274 | 36983.173 |  |  |  |  |
| matmul1 | 44344.614 | 13541.342 | 13346.517 | 30.537 | 30.097 | 30803.272 | 30998.097 |
| sl1 | 26857.280 | 2344.057 | 1946.691 | 8.728 | 7.248 | 24513.223 | 24910.590 |
| transpose0 | 10797.872 | 1294.409 | 881.037 | 11.988 | 8.159 | 9503.463 | 9916.835 |

- Average score vs O2: 19.538
- Average score vs O3: 19.467
- Scored cases vs O2: 5
- Scored cases vs O3: 5

## Hotspots

- 01_mm1: worst gap 36181.775 ms, score vs O2 14.905, score vs O3 13.835
- matmul1: worst gap 30998.097 ms, score vs O2 30.537, score vs O3 30.097
- sl1: worst gap 24910.590 ms, score vs O2 8.728, score vs O3 7.248
- h-5-01: worst gap 22345.036 ms, score vs O2 31.535, score vs O3 37.997
- transpose0: worst gap 9916.835 ms, score vs O2 11.988, score vs O3 8.159
