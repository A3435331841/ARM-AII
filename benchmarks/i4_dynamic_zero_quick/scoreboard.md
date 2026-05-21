# Latest Benchmark Scoreboard

| Case | Ours | O2 | O3 | Score vs O2 | Score vs O3 | Gap vs O2 (ms) | Gap vs O3 (ms) |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 01_mm1 | 44674.163 | 6675.489 | 6213.522 | 14.943 | 13.909 | 37998.674 | 38460.640 |
| h-5-01 | 33524.571 | 11594.933 | 12936.872 | 34.586 | 38.589 | 21929.638 | 20587.700 |
| many_mat_cal-1 | 60063.468 | 31791.461 | 38453.788 |  |  |  |  |
| matmul1 | 46999.526 | 14490.819 | 14758.734 | 30.832 | 31.402 | 32508.707 | 32240.792 |
| sl1 | 27597.174 | 2232.701 | 2079.226 | 8.090 | 7.534 | 25364.473 | 25517.948 |
| transpose0 | 11112.396 | 1260.530 | 926.226 | 11.343 | 8.335 | 9851.866 | 10186.170 |

- Average score vs O2: 19.959
- Average score vs O3: 19.954
- Scored cases vs O2: 5
- Scored cases vs O3: 5

## Hotspots

- 01_mm1: worst gap 38460.640 ms, score vs O2 14.943, score vs O3 13.909
- matmul1: worst gap 32508.707 ms, score vs O2 30.832, score vs O3 31.402
- sl1: worst gap 25517.948 ms, score vs O2 8.090, score vs O3 7.534
- h-5-01: worst gap 21929.638 ms, score vs O2 34.586, score vs O3 38.589
- transpose0: worst gap 10186.170 ms, score vs O2 11.343, score vs O3 8.335
