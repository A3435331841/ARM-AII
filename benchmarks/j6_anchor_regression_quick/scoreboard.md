# Latest Benchmark Scoreboard

| Case | Ours | O2 | O3 | Score vs O2 | Score vs O3 | Gap vs O2 (ms) | Gap vs O3 (ms) |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| conv2d-1 | 251.740 | 645.041 | 705.819 | 256.234 | 280.377 | -393.302 | -454.079 |
| crc1 | 41.167 | 25.240 | 19.475 | 61.311 | 47.307 | 15.927 | 21.692 |
| crypto-1 | 404.914 | 89.533 | 99.997 | 22.112 | 24.696 | 315.380 | 304.916 |
| fft0 | 1465.311 | 4739.564 | 4930.803 | 323.451 | 336.502 | -3274.252 | -3465.492 |
| huffman-01 | 27454.860 | 37746.221 | 36781.323 | 137.485 | 133.970 | -10291.360 | -9326.463 |

- Average score vs O2: 160.118
- Average score vs O3: 164.570
- Scored cases vs O2: 5
- Scored cases vs O3: 5

## Hotspots

- crypto-1: worst gap 315.380 ms, score vs O2 22.112, score vs O3 24.696
- crc1: worst gap 21.692 ms, score vs O2 61.311, score vs O3 47.307
