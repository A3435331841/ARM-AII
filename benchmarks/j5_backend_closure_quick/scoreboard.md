# Latest Benchmark Scoreboard

| Case | Ours | O2 | O3 | Score vs O2 | Score vs O3 | Gap vs O2 (ms) | Gap vs O3 (ms) |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 01_mm1 | 46079.627 | 6963.003 | 6721.366 | 15.111 | 14.586 | 39116.623 | 39358.260 |
| h-5-01 | 39385.795 | 13552.801 | 14079.174 | 34.410 | 35.747 | 25832.994 | 25306.621 |
| many_mat_cal-1 | 60062.360 | 37538.706 | 42122.313 |  |  |  |  |
| matmul1 | 48558.381 | 15434.606 | 15978.479 | 31.786 | 32.906 | 33123.775 | 32579.902 |
| sl1 | 37802.771 | 3130.163 | 2766.874 | 8.280 | 7.319 | 34672.608 | 35035.897 |
| transpose0 | 14706.233 | 1690.816 | 1157.866 | 11.497 | 7.873 | 13015.417 | 13548.367 |

- Average score vs O2: 20.217
- Average score vs O3: 19.686
- Scored cases vs O2: 5
- Scored cases vs O3: 5

## Hotspots

- 01_mm1: worst gap 39358.260 ms, score vs O2 15.111, score vs O3 14.586
- sl1: worst gap 35035.897 ms, score vs O2 8.280, score vs O3 7.319
- matmul1: worst gap 33123.775 ms, score vs O2 31.786, score vs O3 32.906
- h-5-01: worst gap 25832.994 ms, score vs O2 34.410, score vs O3 35.747
- transpose0: worst gap 13548.367 ms, score vs O2 11.497, score vs O3 7.873
