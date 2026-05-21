`sycc-opt` is an auxiliary optimization and inspection frontend built on top of
`sycc_core`. It is not the default contest submission entry; the default entry is
the root `compiler` executable.

Examples:
- `sycc-opt --emit-hir input.sy`
- `sycc-opt --emit-mir -O1 input.sy`
- `sycc-opt --emit-lir -O1 --use-lir input.sy`
- `sycc-opt --emit-asm -O1 input.sy -o output.s`
