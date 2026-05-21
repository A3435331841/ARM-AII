This directory contains focused unit/regression checks for the compiler.

- `check_submission_compliance.sh`: verifies contest-facing submission constraints.
- `check_compiler_audit_flags.sh`: verifies audit flags are available through `compiler`.
- `check_optimization_effectiveness.sh`: verifies explicit `-O1` optimizations visibly affect representative assembly.
- `check_affine_row_recurrence.sh`: guards affine row recurrence lowering in optimized MIR.
- `check_phi_parallel_copy_overlap.sh`: guards phi elimination parallel-copy overlap correctness.
- `check_01_mm_small_correctness.sh`: guards small executable correctness for the `01_mm1` performance shape.
