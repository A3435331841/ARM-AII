# Latest Benchmark Scoreboard

| Case | Ours | O2 | O3 | Score vs O2 | Score vs O3 | Gap vs O2 (ms) | Gap vs O3 (ms) |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 01_mm1 | 43455.208 | 6867.988 | 6386.032 | 15.805 | 14.696 | 36587.220 | 37069.176 |
| h-5-01 | 33879.993 | 12270.202 | 14027.407 | 36.217 | 41.403 | 21609.791 | 19852.586 |
| many_mat_cal-1 | 60037.893 | 31584.262 | 37909.626 |  |  |  |  |
| matmul1 | 53953.281 | 14024.304 | 14143.486 | 25.993 | 26.214 | 39928.977 | 39809.795 |
| sl1 | 29797.015 | 2449.880 | 1973.992 | 8.222 | 6.625 | 27347.135 | 27823.023 |
| transpose0 | 11147.458 | 1310.778 | 1018.277 | 11.759 | 9.135 | 9836.681 | 10129.181 |

- Average score vs O2: 19.599
- Average score vs O3: 19.615
- Scored cases vs O2: 5
- Scored cases vs O3: 5

## Hotspots

- matmul1: worst gap 39928.977 ms, score vs O2 25.993, score vs O3 26.214
- 01_mm1: worst gap 37069.176 ms, score vs O2 15.805, score vs O3 14.696
- sl1: worst gap 27823.023 ms, score vs O2 8.222, score vs O3 6.625
- h-5-01: worst gap 21609.791 ms, score vs O2 36.217, score vs O3 41.403
- transpose0: worst gap 10129.181 ms, score vs O2 11.759, score vs O3 9.135
