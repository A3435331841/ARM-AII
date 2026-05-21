- passed: 51/60
- wall_s: 3409.0
- total_compile_ms: 3563.4
- total_link_ms: 9100.1
- total_run_ms: 504005.4
- jobs: 1

- comparable_vs_o2: 51/60
- geomean_relative_score: 93.81

| case | family | status | compile_ms | link_ms | run_ms | o2_status | o2_run_ms | ours/O2 | score |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|
| `performance/01_mm1.sy` | `01_mm` | PASS | 41.7 | 106.7 | 5897.5 | PASS | 4243.5 | 1.3898 | 71.95 |
| `performance/01_mm2.sy` | `01_mm` | PASS | 57.3 | 134.8 | 6377.0 | PASS | 4402.0 | 1.4487 | 69.03 |
| `performance/01_mm3.sy` | `01_mm` | PASS | 45.7 | 151.9 | 6402.3 | PASS | 4275.9 | 1.4973 | 66.79 |
| `performance/03_sort1.sy` | `03_sort` | PASS | 54.5 | 123.5 | 3398.5 | PASS | 1688.4 | 2.0128 | 49.68 |
| `performance/03_sort2.sy` | `03_sort` | PASS | 45.6 | 108.7 | 178.3 | PASS | 101.4 | 1.7577 | 56.89 |
| `performance/03_sort3.sy` | `03_sort` | PASS | 39.8 | 100.4 | 493.4 | PASS | 278.7 | 1.7702 | 56.49 |
| `performance/conv2d-1.sy` | `conv2d` | WRONG | 47.5 | 99.7 | 1052.5 | PASS | 713.5 |  |  |
| `performance/conv2d-2.sy` | `conv2d` | WRONG | 41.1 | 123.3 | 307.0 | PASS | 202.5 |  |  |
| `performance/conv2d-3.sy` | `conv2d` | WRONG | 49.5 | 134.7 | 127.6 | PASS | 85.6 |  |  |
| `performance/crc1.sy` | `crc` | PASS | 34.3 | 94.9 | 17.0 | PASS | 26.6 | 0.6388 | 156.54 |
| `performance/crc2.sy` | `crc` | PASS | 34.7 | 139.3 | 27.8 | PASS | 24.2 | 1.1459 | 87.26 |
| `performance/crc3.sy` | `crc` | PASS | 36.6 | 125.3 | 19.9 | PASS | 27.2 | 0.7302 | 136.94 |
| `performance/crypto-1.sy` | `crypto` | PASS | 75.0 | 123.8 | 207.1 | PASS | 102.9 | 2.0125 | 49.69 |
| `performance/crypto-2.sy` | `crypto` | PASS | 69.6 | 152.6 | 148.0 | PASS | 83.2 | 1.7778 | 56.25 |
| `performance/crypto-3.sy` | `crypto` | PASS | 74.3 | 125.8 | 79.6 | PASS | 45.6 | 1.7448 | 57.31 |
| `performance/fft0.sy` | `fft` | PASS | 46.0 | 120.8 | 380.3 | PASS | 4933.1 | 0.0771 | 1297.32 |
| `performance/fft1.sy` | `fft` | PASS | 44.9 | 102.4 | 813.8 | PASS | 10214.3 | 0.0797 | 1255.13 |
| `performance/fft2.sy` | `fft` | PASS | 33.9 | 112.2 | 23.6 | PASS | 39.9 | 0.5930 | 168.64 |
| `performance/h-1-01.sy` | `h-1` | PASS | 45.4 | 139.5 | 48196.4 | PASS | 25114.9 | 1.9190 | 52.11 |
| `performance/h-1-02.sy` | `h-1` | PASS | 50.4 | 109.4 | 4097.8 | PASS | 2253.1 | 1.8188 | 54.98 |
| `performance/h-1-03.sy` | `h-1` | PASS | 36.9 | 143.0 | 22841.0 | PASS | 11964.9 | 1.9090 | 52.38 |
| `performance/h-10-01.sy` | `h-10` | PASS | 55.6 | 197.2 | 62.9 | PASS | 48.3 | 1.3032 | 76.73 |
| `performance/h-10-02.sy` | `h-10` | PASS | 48.1 | 149.3 | 129.5 | PASS | 97.0 | 1.3353 | 74.89 |
| `performance/h-10-03.sy` | `h-10` | PASS | 59.2 | 140.4 | 218.5 | PASS | 124.9 | 1.7486 | 57.19 |
| `performance/h-4-01.sy` | `h-4` | PASS | 36.9 | 122.9 | 2291.8 | PASS | 1153.5 | 1.9868 | 50.33 |
| `performance/h-4-02.sy` | `h-4` | PASS | 36.7 | 147.6 | 7427.8 | PASS | 3810.0 | 1.9495 | 51.29 |
| `performance/h-4-03.sy` | `h-4` | PASS | 42.0 | 113.1 | 13829.3 | PASS | 6980.8 | 1.9810 | 50.48 |
| `performance/h-5-01.sy` | `h-5` | PASS | 45.9 | 125.2 | 3518.6 | PASS | 3623.1 | 0.9712 | 102.97 |
| `performance/h-5-02.sy` | `h-5` | PASS | 37.0 | 122.0 | 3660.3 | PASS | 3302.7 | 1.1083 | 90.23 |
| `performance/h-5-03.sy` | `h-5` | PASS | 35.6 | 105.4 | 3328.2 | PASS | 3309.7 | 1.0056 | 99.44 |
| `performance/h-8-01.sy` | `h-8` | PASS | 48.5 | 138.9 | 5581.6 | PASS | 3905.6 | 1.4291 | 69.97 |
| `performance/h-8-02.sy` | `h-8` | PASS | 56.6 | 123.7 | 5603.2 | PASS | 3789.0 | 1.4788 | 67.62 |
| `performance/h-8-03.sy` | `h-8` | PASS | 60.8 | 125.9 | 5605.7 | PASS | 3703.7 | 1.5135 | 66.07 |
| `performance/h-9-01.sy` | `h-9` | PASS | 31.5 | 143.7 | 21.7 | PASS | 27.8 | 0.7801 | 128.19 |
| `performance/h-9-02.sy` | `h-9` | PASS | 39.6 | 116.9 | 22.1 | PASS | 21.7 | 1.0189 | 98.14 |
| `performance/h-9-03.sy` | `h-9` | PASS | 35.5 | 125.9 | 24.9 | PASS | 31.0 | 0.8026 | 124.59 |
| `performance/huffman-01.sy` | `huffman` | PASS | 42.8 | 116.8 | 12568.2 | PASS | 41540.4 | 0.3026 | 330.52 |
| `performance/huffman-02.sy` | `huffman` | PASS | 42.1 | 126.0 | 12269.1 | PASS | 43242.2 | 0.2837 | 352.45 |
| `performance/huffman-03.sy` | `huffman` | PASS | 49.0 | 364.9 | 12330.8 | PASS | 42396.7 | 0.2908 | 343.83 |
| `performance/knapsack_naive-1.sy` | `knapsack_naive` | PASS | 41.3 | 133.6 | 1619.5 | PASS | 1127.4 | 1.4364 | 69.62 |
| `performance/knapsack_naive-2.sy` | `knapsack_naive` | PASS | 32.2 | 124.9 | 1575.4 | PASS | 1097.4 | 1.4356 | 69.66 |
| `performance/knapsack_naive-3.sy` | `knapsack_naive` | PASS | 37.0 | 121.1 | 1590.8 | PASS | 1088.4 | 1.4617 | 68.41 |
| `performance/many_mat_cal-1.sy` | `many_mat_cal` | WRONG | 59.2 | 117.2 | 10873.7 | PASS | 34473.8 |  |  |
| `performance/many_mat_cal-2.sy` | `many_mat_cal` | WRONG | 62.7 | 99.2 | 11087.3 | PASS | 34741.4 |  |  |
| `performance/many_mat_cal-3.sy` | `many_mat_cal` | WRONG | 62.2 | 114.8 | 11032.5 | PASS | 34917.9 |  |  |
| `performance/matmul1.sy` | `matmul` | PASS | 40.5 | 145.5 | 10121.1 | PASS | 10566.4 | 0.9579 | 104.40 |
| `performance/matmul2.sy` | `matmul` | PASS | 38.8 | 126.0 | 10258.7 | PASS | 10782.5 | 0.9514 | 105.11 |
| `performance/matmul3.sy` | `matmul` | PASS | 32.4 | 102.9 | 10108.6 | PASS | 10661.2 | 0.9482 | 105.47 |
| `performance/optimization_scheduling1.sy` | `optimization_scheduling` | PASS | 45.1 | 112.0 | 28.5 | PASS | 18.3 | 1.5571 | 64.22 |
| `performance/optimization_scheduling2.sy` | `optimization_scheduling` | PASS | 39.9 | 125.1 | 20.4 | PASS | 18.3 | 1.1126 | 89.88 |
| `performance/optimization_scheduling3.sy` | `optimization_scheduling` | PASS | 31.2 | 115.2 | 21.5 | PASS | 16.3 | 1.3135 | 76.13 |
| `performance/shuffle0.sy` | `shuffle` | PASS | 45.5 | 118.0 | 3078.0 | PASS | 2455.9 | 1.2533 | 79.79 |
| `performance/shuffle1.sy` | `shuffle` | PASS | 49.9 | 132.4 | 3670.9 | PASS | 3457.7 | 1.0617 | 94.19 |
| `performance/shuffle2.sy` | `shuffle` | PASS | 51.0 | 144.8 | 476.9 | PASS | 451.9 | 1.0553 | 94.76 |
| `performance/sl1.sy` | `sl` | WRONG | 36.9 | 132.0 | 76638.6 | PASS | 3776.0 |  |  |
| `performance/sl2.sy` | `sl` | WRONG | 46.8 | 119.8 | 69507.5 | PASS | 876.7 |  |  |
| `performance/sl3.sy` | `sl` | WRONG | 44.3 | 105.7 | 84579.5 | PASS | 437.4 |  |  |
| `performance/transpose0.sy` | `transpose` | PASS | 487.8 | 671.8 | 1489.0 | PASS | 1438.2 | 1.0353 | 96.59 |
| `performance/transpose1.sy` | `transpose` | PASS | 230.0 | 417.4 | 2664.1 | PASS | 2099.1 | 1.2692 | 78.79 |
| `performance/transpose2.sy` | `transpose` | PASS | 240.7 | 642.6 | 3982.2 | PASS | 3293.0 | 1.2093 | 82.69 |
