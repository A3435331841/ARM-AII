`sycc-translate` is an auxiliary frontend that converts a SysY source file to one
of the compiler's internal or backend-facing textual forms. It is not the
default contest submission entry; the default entry is the root `compiler`
executable.

Examples:
- `sycc-translate --to hir input.sy`
- `sycc-translate --to mir -O1 input.sy`
- `sycc-translate --to lir -O1 input.sy`
- `sycc-translate --to asm --use-lir -O1 input.sy -o output.s`
