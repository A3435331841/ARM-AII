#pragma once

#include <cstdint>
#include <memory>
#include <string>
#include <vector>

namespace sycc { namespace hir {

// Affine expression kinds.
enum class AffineExprKind : uint8_t {
    Constant,   // compile-time constant
    DimId,      // dimension identifier (loop index)
    SymbolId,   // symbol identifier (unknown but invariant)
    Add,        // sum of two affine exprs
    Mul,        // product of two affine exprs
    Mod,        // floordiv remainder
    FloorDiv,   // floor division
    CeilDiv,    // ceil division
};

// Affine expression: d0*4 + d1 + 8
// Represents expressions of the form ∑ c_i * dim_i + ∑ s_j * sym_j + offset
struct AffineExpr {
    AffineExprKind kind = AffineExprKind::Constant;
    int64_t constVal = 0;              // for Constant
    unsigned position = 0;             // for DimId/SymbolId
    const AffineExpr* op0 = nullptr;   // for binary nodes
    const AffineExpr* op1 = nullptr;

    std::string toString() const;

    bool isConstant(int64_t* out = nullptr) const {
        if (kind == AffineExprKind::Constant && out) *out = constVal;
        return kind == AffineExprKind::Constant;
    }
    bool isDimId(unsigned id) const {
        return kind == AffineExprKind::DimId && position == id;
    }
};

// Pool for unique affine expressions.
class AffineExprPool {
public:
    ~AffineExprPool() = default;

    const AffineExpr* getConstant(int64_t val);
    const AffineExpr* getDimId(unsigned pos);
    const AffineExpr* getSymbolId(unsigned pos);
    const AffineExpr* getAdd(const AffineExpr* a, const AffineExpr* b);
    const AffineExpr* getMul(const AffineExpr* a, const AffineExpr* b);
    const AffineExpr* getMod(const AffineExpr* a, const AffineExpr* b);
    const AffineExpr* getFloorDiv(const AffineExpr* a, const AffineExpr* b);
    const AffineExpr* getCeilDiv(const AffineExpr* a, const AffineExpr* b);

    // Simplify by constant folding.
    const AffineExpr* simplify(const AffineExpr* e);

private:
    std::vector<std::shared_ptr<AffineExpr>> exprs_;
    const AffineExpr* findCached(AffineExprKind kind, int64_t c, unsigned pos,
                                  const AffineExpr* o0, const AffineExpr* o1);
};

} } // namespace sycc::hir
