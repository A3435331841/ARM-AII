# Latest Benchmark Scoreboard

| Case | Ours | O2 | O3 | Score vs O2 | Score vs O3 | Gap vs O2 (ms) | Gap vs O3 (ms) |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 01_mm1 | 44950.946 | 5488.889 | 4872.023 | 12.211 | 10.839 | 39462.057 | 40078.922 |
| h-5-01 | 33492.478 | 8803.915 | 9747.992 | 26.286 | 29.105 | 24688.563 | 23744.485 |
| many_mat_cal-1 | 65017.196 | 32216.847 | 38881.736 |  |  |  |  |
| matmul1 | 53645.616 | 12052.050 | 12827.763 | 22.466 | 23.912 | 41593.566 | 40817.853 |
| sl1 | 30181.698 | 2421.198 | 2136.242 | 8.022 | 7.078 | 27760.501 | 28045.456 |
| transpose0 | 12178.895 | 1321.871 | 813.568 | 10.854 | 6.680 | 10857.024 | 11365.328 |

- Average score vs O2: 15.968
- Average score vs O3: 15.523
- Scored cases vs O2: 5
- Scored cases vs O3: 5

## Hotspots

- matmul1: worst gap 41593.566 ms, score vs O2 22.466, score vs O3 23.912
- 01_mm1: worst gap 40078.922 ms, score vs O2 12.211, score vs O3 10.839
- sl1: worst gap 28045.456 ms, score vs O2 8.022, score vs O3 7.078
- h-5-01: worst gap 24688.563 ms, score vs O2 26.286, score vs O3 29.105
- transpose0: worst gap 11365.328 ms, score vs O2 10.854, score vs O3 6.680
