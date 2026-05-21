#pragma once

namespace sycc { namespace hir {

class HFunction;
class HStmt;

class HIRDialect {
public:
    // Check if the given function contains affine operations
    // (AffineFor, AffineLoad, AffineStore).
    static bool supportsAffine(const HFunction& f);

    // Default: always claim support at the dialect level.
    // The per-function check above is more precise.
    bool supportsAffine() const { return true; }
};

// Check recursively if a statement tree contains affine operations.
bool hasAffineOps(const HStmt* stmt);

} } // namespace sycc::hir
