- passed: 60/60
- wall_s: 410.5
- total_compile_ms: 4152.2
- total_link_ms: 10853.1
- total_run_ms: 389724.9
- jobs: 1
- expected_match: 55
- expected_mismatch: 5
- expected_missing_out: 0

| case | family | status | expected | gcc_o2_compile_ms | gcc_o2_link_ms | gcc_o2_run_ms |
|---|---|---:|---:|---:|---:|---:|
| `performance/01_mm1.sy` | `01_mm` | PASS | MATCH | 98.9 | 203.5 | 4243.5 |
| `performance/01_mm2.sy` | `01_mm` | PASS | MATCH | 44.8 | 148.1 | 4402.0 |
| `performance/01_mm3.sy` | `01_mm` | PASS | MATCH | 48.1 | 179.9 | 4275.9 |
| `performance/03_sort1.sy` | `03_sort` | PASS | MATCH | 131.2 | 220.1 | 1688.4 |
| `performance/03_sort2.sy` | `03_sort` | PASS | MATCH | 72.2 | 181.8 | 101.4 |
| `performance/03_sort3.sy` | `03_sort` | PASS | MATCH | 100.2 | 178.4 | 278.7 |
| `performance/conv2d-1.sy` | `conv2d` | PASS | MATCH | 84.7 | 192.2 | 713.5 |
| `performance/conv2d-2.sy` | `conv2d` | PASS | MATCH | 88.9 | 179.7 | 202.5 |
| `performance/conv2d-3.sy` | `conv2d` | PASS | MATCH | 76.0 | 168.7 | 85.6 |
| `performance/crc1.sy` | `crc` | PASS | MATCH | 77.4 | 192.3 | 26.6 |
| `performance/crc2.sy` | `crc` | PASS | MATCH | 44.7 | 182.8 | 24.2 |
| `performance/crc3.sy` | `crc` | PASS | MATCH | 67.0 | 162.4 | 27.2 |
| `performance/crypto-1.sy` | `crypto` | PASS | MATCH | 108.3 | 224.9 | 102.9 |
| `performance/crypto-2.sy` | `crypto` | PASS | MATCH | 115.0 | 220.5 | 83.2 |
| `performance/crypto-3.sy` | `crypto` | PASS | MATCH | 108.3 | 202.0 | 45.6 |
| `performance/fft0.sy` | `fft` | PASS | MATCH | 161.3 | 269.4 | 4933.1 |
| `performance/fft1.sy` | `fft` | PASS | MATCH | 136.1 | 280.4 | 10214.3 |
| `performance/fft2.sy` | `fft` | PASS | MATCH | 160.5 | 283.5 | 39.9 |
| `performance/h-1-01.sy` | `h-1` | PASS | MATCH | 47.1 | 165.7 | 25114.9 |
| `performance/h-1-02.sy` | `h-1` | PASS | MATCH | 45.8 | 161.6 | 2253.1 |
| `performance/h-1-03.sy` | `h-1` | PASS | MATCH | 37.9 | 142.6 | 11964.9 |
| `performance/h-10-01.sy` | `h-10` | PASS | MATCH | 58.1 | 150.0 | 48.3 |
| `performance/h-10-02.sy` | `h-10` | PASS | MISMATCH | 55.0 | 165.9 | 97.0 |
| `performance/h-10-03.sy` | `h-10` | PASS | MISMATCH | 47.2 | 186.6 | 124.9 |
| `performance/h-4-01.sy` | `h-4` | PASS | MISMATCH | 46.9 | 130.3 | 1153.5 |
| `performance/h-4-02.sy` | `h-4` | PASS | MISMATCH | 56.5 | 162.2 | 3810.0 |
| `performance/h-4-03.sy` | `h-4` | PASS | MISMATCH | 53.1 | 164.5 | 6980.8 |
| `performance/h-5-01.sy` | `h-5` | PASS | MATCH | 65.9 | 195.4 | 3623.1 |
| `performance/h-5-02.sy` | `h-5` | PASS | MATCH | 79.9 | 161.8 | 3302.7 |
| `performance/h-5-03.sy` | `h-5` | PASS | MATCH | 73.8 | 171.0 | 3309.7 |
| `performance/h-8-01.sy` | `h-8` | PASS | MATCH | 86.8 | 182.1 | 3905.6 |
| `performance/h-8-02.sy` | `h-8` | PASS | MATCH | 75.6 | 168.3 | 3789.0 |
| `performance/h-8-03.sy` | `h-8` | PASS | MATCH | 62.1 | 150.0 | 3703.7 |
| `performance/h-9-01.sy` | `h-9` | PASS | MATCH | 55.5 | 156.0 | 27.8 |
| `performance/h-9-02.sy` | `h-9` | PASS | MATCH | 62.6 | 176.2 | 21.7 |
| `performance/h-9-03.sy` | `h-9` | PASS | MATCH | 63.3 | 147.2 | 31.0 |
| `performance/huffman-01.sy` | `huffman` | PASS | MATCH | 69.3 | 211.4 | 41540.4 |
| `performance/huffman-02.sy` | `huffman` | PASS | MATCH | 94.2 | 175.7 | 43242.2 |
| `performance/huffman-03.sy` | `huffman` | PASS | MATCH | 77.2 | 198.8 | 42396.7 |
| `performance/knapsack_naive-1.sy` | `knapsack_naive` | PASS | MATCH | 39.7 | 164.0 | 1127.4 |
| `performance/knapsack_naive-2.sy` | `knapsack_naive` | PASS | MATCH | 59.2 | 169.6 | 1097.4 |
| `performance/knapsack_naive-3.sy` | `knapsack_naive` | PASS | MATCH | 52.9 | 170.1 | 1088.4 |
| `performance/many_mat_cal-1.sy` | `many_mat_cal` | PASS | MATCH | 59.8 | 167.7 | 34473.8 |
| `performance/many_mat_cal-2.sy` | `many_mat_cal` | PASS | MATCH | 89.2 | 172.1 | 34741.4 |
| `performance/many_mat_cal-3.sy` | `many_mat_cal` | PASS | MATCH | 59.6 | 209.4 | 34917.9 |
| `performance/matmul1.sy` | `matmul` | PASS | MATCH | 60.4 | 156.8 | 10566.4 |
| `performance/matmul2.sy` | `matmul` | PASS | MATCH | 51.4 | 213.1 | 10782.5 |
| `performance/matmul3.sy` | `matmul` | PASS | MATCH | 52.1 | 222.8 | 10661.2 |
| `performance/optimization_scheduling1.sy` | `optimization_scheduling` | PASS | MATCH | 41.6 | 171.9 | 18.3 |
| `performance/optimization_scheduling2.sy` | `optimization_scheduling` | PASS | MATCH | 35.9 | 163.0 | 18.3 |
| `performance/optimization_scheduling3.sy` | `optimization_scheduling` | PASS | MATCH | 39.6 | 169.4 | 16.3 |
| `performance/shuffle0.sy` | `shuffle` | PASS | MATCH | 48.8 | 182.9 | 2455.9 |
| `performance/shuffle1.sy` | `shuffle` | PASS | MATCH | 57.4 | 173.7 | 3457.7 |
| `performance/shuffle2.sy` | `shuffle` | PASS | MATCH | 50.7 | 214.3 | 451.9 |
| `performance/sl1.sy` | `sl` | PASS | MATCH | 61.3 | 168.5 | 3776.0 |
| `performance/sl2.sy` | `sl` | PASS | MATCH | 59.2 | 155.4 | 876.7 |
| `performance/sl3.sy` | `sl` | PASS | MATCH | 41.3 | 146.3 | 437.4 |
| `performance/transpose0.sy` | `transpose` | PASS | MATCH | 49.7 | 153.3 | 1438.2 |
| `performance/transpose1.sy` | `transpose` | PASS | MATCH | 44.9 | 153.0 | 2099.1 |
| `performance/transpose2.sy` | `transpose` | PASS | MATCH | 59.7 | 161.7 | 3293.0 |
