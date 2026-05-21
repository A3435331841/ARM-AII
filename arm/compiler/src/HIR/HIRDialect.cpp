#include "HIR/HIRDialect.h"
#include "HIR/HIRInstruction.h"
#include "HIR/HIRFunction.h"

namespace sycc { namespace hir {

bool HIRDialect::supportsAffine(const HFunction& f) {
    if (!f.body) return false;
    return hasAffineOps(f.body);
}

bool hasAffineOps(const HStmt* stmt) {
    if (!stmt) return false;
    if (stmt->isAffineFor() || stmt->isAffineLoad() || stmt->isAffineStore())
        return true;
    for (auto* s : stmt->stmts)
        if (hasAffineOps(s)) return true;
    if (hasAffineOps(stmt->thenBr)) return true;
    if (hasAffineOps(stmt->elseBr)) return true;
    if (hasAffineOps(stmt->body)) return true;
    return false;
}

} } // namespace sycc::hir
