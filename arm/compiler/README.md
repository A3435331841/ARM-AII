# sycc

This repository follows the staged compiler layout described in `../plan.md`.

Current status:
- Contest-facing build should produce the single `compiler` executable.
- Functional tests use no optimization flag.
- Performance tests use the explicit `-O1` path.
- Auxiliary tools under `tools/` are not the default submission entry.

Build entry:
- `compiler/src/main.cpp`

Primary implemented path today:
- `Frontend -> HIR -> MIR -> PassManager -> AArch64 asm`

Useful checks:
- `compiler/test/unit/check_submission_compliance.sh`
- `compiler/test/unit/check_compiler_audit_flags.sh`
- `compiler/test/unit/check_optimization_effectiveness.sh`
