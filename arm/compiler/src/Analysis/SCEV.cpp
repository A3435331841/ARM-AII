#include "Analysis/SCEV.h"
#include "Analysis/LoopInfo.h"

namespace sycc { namespace mir {

// ---- SCEVExpr ----

std::string SCEVExpr::toString() const {
    switch (kind) {
    case SCEVKind::Constant: return std::to_string(constVal);
    case SCEVKind::Unknown:  return "?";
    case SCEVKind::AddRec: {
        std::string s = "{";
        if (op0) s += op0->toString();
        s += ",+,";
        if (op1) s += op1->toString();
        s += "}";
        return s;
    }
    case SCEVKind::AddExpr:  return "(" + (op0 ? op0->toString() : "?") + "+" + (op1 ? op1->toString() : "?") + ")";
    case SCEVKind::MulExpr:  return "(" + (op0 ? op0->toString() : "?") + "*" + (op1 ? op1->toString() : "?") + ")";
    case SCEVKind::SMaxExpr: return "smax(" + (op0 ? op0->toString() : "?") + "," + (op1 ? op1->toString() : "?") + ")";
    case SCEVKind::UMaxExpr: return "umax(" + (op0 ? op0->toString() : "?") + "," + (op1 ? op1->toString() : "?") + ")";
    }
    return "?";
}

// ---- SCEVPool ----

SCEVPool::~SCEVPool() = default;

const SCEVExpr* SCEVPool::getConstant(int64_t val) {
    auto* e = findCached(SCEVKind::Constant, val, nullptr, nullptr, nullptr, nullptr);
    if (e) return e;
    auto u = std::make_shared<SCEVExpr>();
    u->kind = SCEVKind::Constant; u->constVal = val;
    auto* p = u.get(); exprs_.push_back(std::move(u));
    return p;
}

const SCEVExpr* SCEVPool::getUnknown(Value* v) {
    auto u = std::make_shared<SCEVExpr>();
    u->kind = SCEVKind::Unknown; u->value = v;
    auto* p = u.get(); exprs_.push_back(std::move(u));
    return p;
}

const SCEVExpr* SCEVPool::getAddRec(const SCEVExpr* start, const SCEVExpr* step, Loop* loop) {
    auto u = std::make_shared<SCEVExpr>();
    u->kind = SCEVKind::AddRec; u->op0 = start; u->op1 = step; u->loop = loop;
    auto* p = u.get(); exprs_.push_back(std::move(u));
    return p;
}

const SCEVExpr* SCEVPool::getAddExpr(const SCEVExpr* a, const SCEVExpr* b) {
    int64_t ca, cb;
    if (a->isConstant(&ca) && ca == 0) return b;
    if (b->isConstant(&cb) && cb == 0) return a;
    if (a->isConstant(&ca) && b->isConstant(&cb)) return getConstant(ca + cb);
    auto u = std::make_shared<SCEVExpr>();
    u->kind = SCEVKind::AddExpr; u->op0 = a; u->op1 = b;
    auto* p = u.get(); exprs_.push_back(std::move(u));
    return p;
}

const SCEVExpr* SCEVPool::getMulExpr(const SCEVExpr* a, const SCEVExpr* b) {
    int64_t ca, cb;
    if (a->isConstant(&ca) && ca == 1) return b;
    if (b->isConstant(&cb) && cb == 1) return a;
    if ((a->isConstant(&ca) && ca == 0) || (b->isConstant(&cb) && cb == 0)) return getConstant(0);
    if (a->isConstant(&ca) && b->isConstant(&cb)) return getConstant(ca * cb);
    auto u = std::make_shared<SCEVExpr>();
    u->kind = SCEVKind::MulExpr; u->op0 = a; u->op1 = b;
    auto* p = u.get(); exprs_.push_back(std::move(u));
    return p;
}

const SCEVExpr* SCEVPool::getSMaxExpr(const SCEVExpr* a, const SCEVExpr* b) {
    int64_t ca, cb;
    if (a->isConstant(&ca) && b->isConstant(&cb)) return getConstant(ca > cb ? ca : cb);
    auto u = std::make_shared<SCEVExpr>();
    u->kind = SCEVKind::SMaxExpr; u->op0 = a; u->op1 = b;
    auto* p = u.get(); exprs_.push_back(std::move(u));
    return p;
}

const SCEVExpr* SCEVPool::simplify(const SCEVExpr* expr) {
    if (!expr) return expr;

    // Recursively simplify operands first.
    const SCEVExpr* s0 = expr->op0 ? simplify(expr->op0) : nullptr;
    const SCEVExpr* s1 = expr->op1 ? simplify(expr->op1) : nullptr;

    // If operands changed, rebuild the expression.
    if (s0 != expr->op0 || s1 != expr->op1) {
        switch (expr->kind) {
        case SCEVKind::AddExpr: expr = getAddExpr(s0, s1); break;
        case SCEVKind::MulExpr: expr = getMulExpr(s0, s1); break;
        case SCEVKind::SMaxExpr: expr = getSMaxExpr(s0, s1); break;
        case SCEVKind::AddRec: expr = getAddRec(s0, s1, expr->loop); break;
        default: break;
        }
    }

    // Additional algebraic simplifications.
    int64_t c0, c1;
    switch (expr->kind) {
    case SCEVKind::AddExpr: {
        // Canonicalize: constants on the right.
        if (s0 && s0->isConstant(&c0) && s1 && !s1->isConstant()) {
            return getAddExpr(s1, s0);
        }
        // (a + b) + c → a + (b + c)  (right-associate)
        if (s0 && s0->kind == SCEVKind::AddExpr && s1 && s1->isConstant(&c1)) {
            auto* a = s0->op0;
            auto* bc = getAddExpr(s0->op1, s1);
            return getAddExpr(a, bc);
        }
        break;
    }
    case SCEVKind::MulExpr: {
        // (a + b) * c → (a*c) + (b*c)  (distribute)
        if (s0 && s0->kind == SCEVKind::AddExpr && s1 && s1->isConstant(&c1)) {
            auto* ac = getMulExpr(s0->op0, s1);
            auto* bc = getMulExpr(s0->op1, s1);
            return getAddExpr(ac, bc);
        }
        // a * (b + c) → (a*b) + (a*c)  (distribute)
        if (s1 && s1->kind == SCEVKind::AddExpr && s0 && s0->isConstant(&c0)) {
            auto* ab = getMulExpr(s0, s1->op0);
            auto* ac = getMulExpr(s0, s1->op1);
            return getAddExpr(ab, ac);
        }
        // c1 * (c2 * a) → (c1*c2) * a
        if (s0 && s0->isConstant(&c0) && s1 && s1->kind == SCEVKind::MulExpr &&
            s1->op0 && s1->op0->isConstant(&c1)) {
            return getMulExpr(getConstant(c0 * c1), s1->op1);
        }
        break;
    }
    case SCEVKind::AddRec: {
        // {a, +, 0} → a  (zero-step AddRec is just the start)
        if (s1 && s1->isConstant(&c1) && c1 == 0) return s0;
        break;
    }
    default:
        break;
    }

    return expr;
}

const SCEVExpr* SCEVPool::findCached(SCEVKind kind, int64_t c, Value* v,
                                      const SCEVExpr* o0, const SCEVExpr* o1,
                                      Loop* lp) {
    for (auto& e : exprs_) {
        if (e->kind == kind && e->constVal == c && e->value == v &&
            e->op0 == o0 && e->op1 == o1 && e->loop == lp)
            return e.get();
    }
    return nullptr;
}

// ---- SCEVAnalysis ----

SCEVInfo SCEVAnalysis::runImpl(Function& f, AnalysisManager& am) {
    SCEVInfo R;
    auto* li = am.getFunctionResult<LoopInfoAnalysis>(f);
    if (!li) return R;

    for (auto& up : li->loops) {
        Loop* L = up.get();
        for (auto* i = L->header->first(); i; i = i->next()) {
            auto* phi = dynamic_cast<PhiInst*>(i);
            if (!phi) break;
            if (phi->numIncoming() != 2) continue;
            Value* init = nullptr; Value* backVal = nullptr;
            for (unsigned k = 0; k < 2; k++) {
                auto* pb = phi->incomingBlock(k);
                if (L->blocks.count(pb)) backVal = phi->incomingValue(k);
                else init = phi->incomingValue(k);
            }
            if (!init || !backVal) continue;
            auto* add = dynamic_cast<Instruction*>(backVal);
            if (!add || add->op() != Op::Add) continue;
            Value* step = nullptr;
            if (add->operand(0) == phi) step = add->operand(1);
            else if (add->operand(1) == phi) step = add->operand(0);
            else continue;
            auto* ci = dynamic_cast<ConstInt*>(step);
            if (!ci) continue;

            SCEVInfo::IV iv; iv.init = init; iv.step = step; iv.valid = true;
            R.ivs[phi] = iv;

            // Build SCEV expression: {init, +, step}
            const SCEVExpr* start = R.pool.getUnknown(init);
            const SCEVExpr* stride = R.pool.getUnknown(step);
            R.pool.getAddRec(start, stride, L);
        }
    }
    return R;
}

} } // namespace sycc::mir
