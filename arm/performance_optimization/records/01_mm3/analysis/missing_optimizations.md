# 01_mm3 Missing Optimizations

1. 清零循环仍未被识别成 `memset`
2. 地址强度削减没有压到 gcc O2 的 pointer-walk 形态
3. 默认平台路径的寄存器驻留能力不足
4. 热循环分支骨架偏重
