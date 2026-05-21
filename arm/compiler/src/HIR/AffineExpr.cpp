#include "HIR/AffineExpr.h"
#include <algorithm>

namespace sycc { namespace hir {

// --- AffineExpr ---

std::string AffineExpr::toString() const {
    switch (kind) {
    case AffineExprKind::Constant: return std::to_string(constVal);
    case AffineExprKind::DimId:    return "d" + std::to_string(position);
    case AffineExprKind::SymbolId: return "s" + std::to_string(position);
    case AffineExprKind::Add:
        return "(" + (op0 ? op0->toString() : "?") + "+" + (op1 ? op1->toString() : "?") + ")";
    case AffineExprKind::Mul:
        return "(" + (op0 ? op0->toString() : "?") + "*" + (op1 ? op1->toString() : "?") + ")";
    case AffineExprKind::Mod:
        return "(" + (op0 ? op0->toString() : "?") + "%" + (op1 ? op1->toString() : "?") + ")";
    case AffineExprKind::FloorDiv:
        return "(" + (op0 ? op0->toString() : "?") + "//" + (op1 ? op1->toString() : "?") + ")";
    case AffineExprKind::CeilDiv:
        return "ceil(" + (op0 ? op0->toString() : "?") + "/" + (op1 ? op1->toString() : "?") + ")";
    }
    return "?";
}

// --- AffineExprPool ---

const AffineExpr* AffineExprPool::findCached(AffineExprKind kind, int64_t c, unsigned pos,
                                              const AffineExpr* o0, const AffineExpr* o1) {
    for (auto& e : exprs_) {
        if (e->kind == kind && e->constVal == c && e->position == pos &&
            e->op0 == o0 && e->op1 == o1)
            return e.get();
    }
    return nullptr;
}

const AffineExpr* AffineExprPool::getConstant(int64_t val) {
    if (auto* e = findCached(AffineExprKind::Constant, val, 0, nullptr, nullptr))
        return e;
    auto u = std::make_shared<AffineExpr>();
    u->kind = AffineExprKind::Constant; u->constVal = val;
    auto* p = u.get(); exprs_.push_back(std::move(u));
    return p;
}

const AffineExpr* AffineExprPool::getDimId(unsigned pos) {
    if (auto* e = findCached(AffineExprKind::DimId, 0, pos, nullptr, nullptr))
        return e;
    auto u = std::make_shared<AffineExpr>();
    u->kind = AffineExprKind::DimId; u->position = pos;
    auto* p = u.get(); exprs_.push_back(std::move(u));
    return p;
}

const AffineExpr* AffineExprPool::getSymbolId(unsigned pos) {
    if (auto* e = findCached(AffineExprKind::SymbolId, 0, pos, nullptr, nullptr))
        return e;
    auto u = std::make_shared<AffineExpr>();
    u->kind = AffineExprKind::SymbolId; u->position = pos;
    auto* p = u.get(); exprs_.push_back(std::move(u));
    return p;
}

const AffineExpr* AffineExprPool::getAdd(const AffineExpr* a, const AffineExpr* b) {
    int64_t ca, cb;
    if (a->isConstant(&ca) && ca == 0) return b;
    if (b->isConstant(&cb) && cb == 0) return a;
    if (a->isConstant(&ca) && b->isConstant(&cb)) return getConstant(ca + cb);
    // Canonicalize: constant on the right
    if (a->kind == AffineExprKind::Constant) std::swap(a, b);
    if (auto* e = findCached(AffineExprKind::Add, 0, 0, a, b)) return e;
    auto u = std::make_shared<AffineExpr>();
    u->kind = AffineExprKind::Add; u->op0 = a; u->op1 = b;
    auto* p = u.get(); exprs_.push_back(std::move(u));
    return p;
}

const AffineExpr* AffineExprPool::getMul(const AffineExpr* a, const AffineExpr* b) {
    int64_t ca, cb;
    if (a->isConstant(&ca) && ca == 1) return b;
    if (b->isConstant(&cb) && cb == 1) return a;
    if ((a->isConstant(&ca) && ca == 0) || (b->isConstant(&cb) && cb == 0))
        return getConstant(0);
    if (a->isConstant(&ca) && b->isConstant(&cb)) return getConstant(ca * cb);
    // Canonicalize: constant on the left
    if (b->kind == AffineExprKind::Constant) std::swap(a, b);
    if (auto* e = findCached(AffineExprKind::Mul, 0, 0, a, b)) return e;
    auto u = std::make_shared<AffineExpr>();
    u->kind = AffineExprKind::Mul; u->op0 = a; u->op1 = b;
    auto* p = u.get(); exprs_.push_back(std::move(u));
    return p;
}

const AffineExpr* AffineExprPool::getMod(const AffineExpr* a, const AffineExpr* b) {
    int64_t ca, cb;
    if (a->isConstant(&ca) && b->isConstant(&cb) && cb != 0)
        return getConstant(((ca % cb) + cb) % cb); // Euclidean mod
    if (auto* e = findCached(AffineExprKind::Mod, 0, 0, a, b)) return e;
    auto u = std::make_shared<AffineExpr>();
    u->kind = AffineExprKind::Mod; u->op0 = a; u->op1 = b;
    auto* p = u.get(); exprs_.push_back(std::move(u));
    return p;
}

const AffineExpr* AffineExprPool::getFloorDiv(const AffineExpr* a, const AffineExpr* b) {
    int64_t ca, cb;
    if (a->isConstant(&ca) && b->isConstant(&cb) && cb != 0)
        return getConstant(ca / cb);
    if (auto* e = findCached(AffineExprKind::FloorDiv, 0, 0, a, b)) return e;
    auto u = std::make_shared<AffineExpr>();
    u->kind = AffineExprKind::FloorDiv; u->op0 = a; u->op1 = b;
    auto* p = u.get(); exprs_.push_back(std::move(u));
    return p;
}

const AffineExpr* AffineExprPool::getCeilDiv(const AffineExpr* a, const AffineExpr* b) {
    int64_t ca, cb;
    if (a->isConstant(&ca) && b->isConstant(&cb) && cb != 0)
        return getConstant((ca + cb - 1) / cb);
    if (auto* e = findCached(AffineExprKind::CeilDiv, 0, 0, a, b)) return e;
    auto u = std::make_shared<AffineExpr>();
    u->kind = AffineExprKind::CeilDiv; u->op0 = a; u->op1 = b;
    auto* p = u.get(); exprs_.push_back(std::move(u));
    return p;
}

const AffineExpr* AffineExprPool::simplify(const AffineExpr* e) {
    if (!e) return e;

    // Recursively simplify operands first.
    const AffineExpr* s0 = e->op0 ? simplify(e->op0) : nullptr;
    const AffineExpr* s1 = e->op1 ? simplify(e->op1) : nullptr;

    // If operands changed, rebuild the expression.
    if (s0 != e->op0 || s1 != e->op1) {
        switch (e->kind) {
        case AffineExprKind::Add: e = getAdd(s0, s1); break;
        case AffineExprKind::Mul: e = getMul(s0, s1); break;
        case AffineExprKind::Mod: e = getMod(s0, s1); break;
        case AffineExprKind::FloorDiv: e = getFloorDiv(s0, s1); break;
        case AffineExprKind::CeilDiv: e = getCeilDiv(s0, s1); break;
        default: break;
        }
    }

    // Additional algebraic simplifications.
    int64_t c0, c1;
    switch (e->kind) {
    case AffineExprKind::Add: {
        // Canonicalize: constants on the right.
        if (s0 && s0->kind == AffineExprKind::Constant && s1 && s1->kind != AffineExprKind::Constant)
            return getAdd(s1, s0);

        // d0 + d0 → 2 * d0
        if (s0 == s1)
            return getMul(getConstant(2), s0);

        // c1*d0 + c2*d0 → (c1+c2)*d0
        if (s0 && s0->kind == AffineExprKind::Mul && s1 && s1->kind == AffineExprKind::Mul) {
            auto* mulL = s0; auto* mulR = s1;
            if (mulL->op1 == mulR->op1 &&
                mulL->op0->isConstant(&c0) && mulR->op0->isConstant(&c1)) {
                return getMul(getConstant(c0 + c1), mulL->op1);
            }
        }

        // (a + b) + c → a + (b + c)  (right-associate)
        if (s0 && s0->kind == AffineExprKind::Add && s1 && s1->kind == AffineExprKind::Constant) {
            return getAdd(s0->op0, getAdd(s0->op1, s1));
        }
        break;
    }
    case AffineExprKind::Mul: {
        // c1 * (c2 * a) → (c1*c2) * a
        if (s0 && s0->isConstant(&c0) && s1 && s1->kind == AffineExprKind::Mul &&
            s1->op0 && s1->op0->isConstant(&c1)) {
            return getMul(getConstant(c0 * c1), s1->op1);
        }
        // a * c → c * a  (canonicalize constant to left)
        if (s1 && s1->kind == AffineExprKind::Constant && s0 && s0->kind != AffineExprKind::Constant)
            return getMul(s1, s0);
        break;
    }
    case AffineExprKind::Mod: {
        // a % 1 → 0
        if (s1 && s1->isConstant(&c0) && c0 == 1)
            return getConstant(0);
        break;
    }
    case AffineExprKind::FloorDiv: {
        // a / 1 → a
        if (s1 && s1->isConstant(&c0) && c0 == 1)
            return s0;
        break;
    }
    default:
        break;
    }

    return e;
}

} } // namespace sycc::hir
