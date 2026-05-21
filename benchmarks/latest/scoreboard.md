# Latest Benchmark Scoreboard

| Case | Ours | O2 | O3 | Score vs O2 | Score vs O3 | Gap vs O2 (ms) | Gap vs O3 (ms) |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| conv2d-1 | 1410.924 | 792.095 | 744.404 | 56.140 | 52.760 | 618.829 | 666.520 |
| crc1 | 36.264 | 29.724 | 29.412 | 81.964 | 81.105 | 6.541 | 6.852 |
| crypto-1 | 613.635 | 127.318 | 146.142 | 20.748 | 23.816 | 486.316 | 467.493 |
| fft0 | 18581.411 | 5681.054 | 5875.132 | 30.574 | 31.618 | 12900.357 | 12706.280 |

- Average score vs O2: 47.357
- Average score vs O3: 47.325
- Scored cases vs O2: 4
- Scored cases vs O3: 4

## Hotspots

- fft0: worst gap 12900.357 ms, score vs O2 30.574, score vs O3 31.618
- conv2d-1: worst gap 666.520 ms, score vs O2 56.140, score vs O3 52.760
- crypto-1: worst gap 486.316 ms, score vs O2 20.748, score vs O3 23.816
- crc1: worst gap 6.852 ms, score vs O2 81.964, score vs O3 81.105
