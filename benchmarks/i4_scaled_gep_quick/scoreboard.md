# Latest Benchmark Scoreboard

| Case | Ours | O2 | O3 | Score vs O2 | Score vs O3 | Gap vs O2 (ms) | Gap vs O3 (ms) |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 01_mm1 | 42917.320 | 6899.502 | 6344.395 | 16.076 | 14.783 | 36017.818 | 36572.925 |
| h-5-01 | 33413.420 | 11927.321 | 12976.469 | 35.696 | 38.836 | 21486.099 | 20436.951 |
| many_mat_cal-1 | 60062.145 | 30611.312 | 37375.061 |  |  |  |  |
| matmul1 | 46426.076 | 13539.619 | 14060.008 | 29.164 | 30.285 | 32886.457 | 32366.068 |
| sl1 | 27625.549 | 2608.887 | 2488.664 | 9.444 | 9.009 | 25016.662 | 25136.885 |
| transpose0 | 10732.921 | 1261.183 | 906.974 | 11.751 | 8.450 | 9471.738 | 9825.947 |

- Average score vs O2: 20.426
- Average score vs O3: 20.273
- Scored cases vs O2: 5
- Scored cases vs O3: 5

## Hotspots

- 01_mm1: worst gap 36572.925 ms, score vs O2 16.076, score vs O3 14.783
- matmul1: worst gap 32886.457 ms, score vs O2 29.164, score vs O3 30.285
- sl1: worst gap 25136.885 ms, score vs O2 9.444, score vs O3 9.009
- h-5-01: worst gap 21486.099 ms, score vs O2 35.696, score vs O3 38.836
- transpose0: worst gap 9825.947 ms, score vs O2 11.751, score vs O3 8.450
