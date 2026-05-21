# Latest Benchmark Scoreboard

| Case | Ours | O2 | O3 | Score vs O2 | Score vs O3 | Gap vs O2 (ms) | Gap vs O3 (ms) |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| crc1 | 29.048 | 16.162 | 21.565 | 55.640 | 74.239 | 12.886 | 7.483 |
| crypto-1 | 388.803 | 109.300 | 142.290 | 28.112 | 36.597 | 279.504 | 246.513 |
| huffman-01 | 25640.115 | 37722.127 | 37110.302 | 147.122 | 144.735 | -12082.012 | -11470.188 |

- Average score vs O2: 76.958
- Average score vs O3: 85.191
- Scored cases vs O2: 3
- Scored cases vs O3: 3

## Hotspots

- crypto-1: worst gap 279.504 ms, score vs O2 28.112, score vs O3 36.597
- crc1: worst gap 12.886 ms, score vs O2 55.640, score vs O3 74.239
