# 第 13 类：huffman — Huffman 解码 + Bitwise Idiom (同 crc)

## 特征
`_and/_xor/_or` 用 32 次循环模拟。`rotlN/rotrN` 用 switch 实现移位。比特缓冲 I/O。

## 关键优化

| 优化 | 说明 |
|------|------|
| **Bitwise Idiom 识别** (同 crc 类) | `_and/_xor/_or` → `and/eor/orr` 单指令 (需自研 pass) |
| `rotlN(n=K)` → `lsl/asr` + `bfi` | switch 转立即数 |
| `buf/_or_/bits/pos` 位缓冲 | 多次 load/store → 寄存器连续 |

## Pass
`custom-bitwise-idiom, inline, instcombine, mem2reg`

**注意**：本类难点同 crc 类，需要自研 Bitwise Idiom Pass。
