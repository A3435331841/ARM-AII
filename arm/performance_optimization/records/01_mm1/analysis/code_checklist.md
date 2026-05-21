# 01_mm1 Code Checklist

## Pass / pipeline

- `compiler/src/PassManager/PassBuilder.cpp`
- `compiler/src/Transforms/Loop/LoopStrengthReduce.cpp`
- `compiler/src/Transforms/Scalar/LSR2.cpp`
- `compiler/src/Transforms/Loop/LoopUnroll.cpp`
- `compiler/src/Transforms/Scalar/SimplifyCFG.cpp`
- `compiler/src/Transforms/Scalar/JumpThreading.cpp`

## Default backend path

- `compiler/src/Common/Driver.cpp`
- `compiler/src/Target/AArch64/AsmPrinter.cpp`
- `compiler/src/Target/AArch64/AsmPrinter_Emit.cpp`
- `compiler/src/Target/AArch64/AsmPrinter_Utils.cpp`

## Structural questions

1. 为什么手写清零循环没有变成 `memset`
2. 为什么热循环还在大量做地址线性化
3. 为什么默认路径仍有显著栈槽往返
4. 默认路径是不是需要补一层更强的 loop idiom / address simplification
