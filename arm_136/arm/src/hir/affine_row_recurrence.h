#pragma once
#include "../core_ir/ir/core_ir.h"

namespace hir {

// Apply affine row recurrence optimization.
//
// Recognizes patterns where an array row is zero-initialized and then
// accumulated via an affine recurrence:  C[j] = C[j] * alpha + beta[j]
// Since C[j] starts at 0, the first accumulation simplifies to C[j] = beta[j].
// The zero-initialization stores are also removed (last-zero-reset semantics).
//
// This is purely structural pattern matching on the IR — no function names
// or file names are used to trigger the optimization.
//
// Env var: COREIR_DISABLE_AFFINE_ROW_RECURRENCE=1 disables this pass.
bool applyAffineRowRecurrence(core_ir::Module& mod);

} // namespace hir