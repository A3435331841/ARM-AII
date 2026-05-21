# Latest Benchmark Scoreboard

| Case | Ours | O2 | O3 | Score vs O2 | Score vs O3 | Gap vs O2 (ms) | Gap vs O3 (ms) |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 01_mm1 | 43163.145 | 6378.734 | 5975.941 | 14.778 | 13.845 | 36784.410 | 37187.203 |
| h-5-01 | 34963.337 | 12138.086 | 12731.701 | 34.717 | 36.414 | 22825.251 | 22231.636 |
| many_mat_cal-1 | 60063.332 | 31165.934 | 37426.477 |  |  |  |  |
| matmul1 | 55479.617 | 14378.550 | 14853.239 | 25.917 | 26.772 | 41101.067 | 40626.377 |
| sl1 | 29328.492 | 2956.920 | 2390.389 | 10.082 | 8.150 | 26371.572 | 26938.103 |
| transpose0 | 10845.750 | 1261.380 | 875.371 | 11.630 | 8.071 | 9584.369 | 9970.378 |

- Average score vs O2: 19.425
- Average score vs O3: 18.651
- Scored cases vs O2: 5
- Scored cases vs O3: 5

## Hotspots

- matmul1: worst gap 41101.067 ms, score vs O2 25.917, score vs O3 26.772
- 01_mm1: worst gap 37187.203 ms, score vs O2 14.778, score vs O3 13.845
- sl1: worst gap 26938.103 ms, score vs O2 10.082, score vs O3 8.150
- h-5-01: worst gap 22825.251 ms, score vs O2 34.717, score vs O3 36.414
- transpose0: worst gap 9970.378 ms, score vs O2 11.630, score vs O3 8.071
