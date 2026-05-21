#include "Transforms/Passes.h"
#include "Analysis/LoopInfo.h"
#include "Analysis/SCEV.h"
#include "Analysis/DomTree.h"
#include "MIR/IRBuilder.h"
#include <algorithm>
#include <unordered_map>

namespace sycc { namespace mir {

namespace {

struct AffineIndexMatch {
    Value* outer = nullptr;
    int64_t outerScale = 0;
    Value* inner = nullptr;
    int64_t innerScale = 0;
    int64_t constant = 0;
};

static bool isPowerOfTwo(int64_t x) {
    return x > 0 && (x & (x - 1)) == 0;
}

static int64_t log2Exact(int64_t x) {
    int64_t shift = 0;
    while (x > 1) {
        x >>= 1;
        shift++;
    }
    return shift;
}

static bool getConstValue(Value* v, int64_t& out) {
    if (auto* ci = dynamic_cast<ConstInt*>(v)) {
        out = ci->value();
        return true;
    }
    return false;
}

static bool peelScaledTerm(Value* v, Value*& base, int64_t& scale) {
    base = v;
    scale = 1;

    if (auto* inst = dynamic_cast<Instruction*>(v)) {
        if (inst->op() == Op::Shl) {
            int64_t shift = 0;
            if (getConstValue(inst->operand(1), shift)) {
                base = inst->operand(0);
                scale = 1LL << shift;
                return true;
            }
        }
        if (inst->op() == Op::Mul) {
            int64_t c = 0;
            if (getConstValue(inst->operand(0), c)) {
                base = inst->operand(1);
                scale = c;
                return true;
            }
            if (getConstValue(inst->operand(1), c)) {
                base = inst->operand(0);
                scale = c;
                return true;
            }
        }
    }
    return true;
}

static bool collectAffineTerms(Value* v, std::vector<std::pair<Value*, int64_t>>& terms, int64_t& constant) {
    if (auto* ci = dynamic_cast<ConstInt*>(v)) {
        constant += ci->value();
        return true;
    }
    if (auto* inst = dynamic_cast<Instruction*>(v); inst && inst->op() == Op::Add) {
        return collectAffineTerms(inst->operand(0), terms, constant) &&
               collectAffineTerms(inst->operand(1), terms, constant);
    }

    Value* base = nullptr;
    int64_t scale = 1;
    peelScaledTerm(v, base, scale);
    terms.push_back({base, scale});
    return true;
}

static bool matchAffineIndex(Value* v, Value* innerIV, AffineIndexMatch& out) {
    std::vector<std::pair<Value*, int64_t>> terms;
    int64_t constant = 0;
    if (!collectAffineTerms(v, terms, constant)) return false;

    bool seenInner = false;
    std::unordered_map<Value*, int64_t> merged;
    for (auto& [val, scale] : terms) merged[val] += scale;

    for (auto& [val, scale] : merged) {
        if (val == innerIV) {
            if (seenInner) return false;
            seenInner = true;
            out.inner = val;
            out.innerScale = scale;
        } else {
            if (out.outer && out.outer != val) return false;
            out.outer = val;
            out.outerScale = scale;
        }
    }
    out.constant = constant;
    return seenInner && out.innerScale == 1 && out.outer != nullptr && out.outerScale > 1;
}

static BasicBlock* findLatchForIV(PhiInst* iv, BasicBlock* preheader) {
    for (unsigned k = 0; k < iv->numIncoming(); k++) {
        if (iv->incomingBlock(k) != preheader) return iv->incomingBlock(k);
    }
    return nullptr;
}

static bool dominatesValue(const DomTreeResult& dt, BasicBlock* useBB, Value* v) {
    if (dynamic_cast<ConstInt*>(v) || dynamic_cast<GlobalVariable*>(v) || dynamic_cast<Argument*>(v)) return true;
    if (auto* inst = dynamic_cast<Instruction*>(v)) {
        auto* defBB = inst->parent();
        return defBB && dt.dominates(defBB, useBB);
    }
    return false;
}

static Value* buildScaledValue(IRBuilder& b, Value* base, int64_t scale) {
    if (scale == 1) return base;
    if (isPowerOfTwo(scale)) {
        return b.createShl(base, ConstInt::get(static_cast<i32>(log2Exact(scale))));
    }
    return b.createMul(base, ConstInt::get(static_cast<i32>(scale)));
}

static Value* addConst(IRBuilder& b, Value* base, int64_t c) {
    if (c == 0) return base;
    return b.createAdd(base, ConstInt::get(static_cast<i32>(c)));
}

static bool rewriteAffineGEPs(Function& f, Loop* L, PhiInst* iv, const DomTreeResult& dt) {
    if (!L->preheader) return false;
    BasicBlock* latch = findLatchForIV(iv, L->preheader);
    if (!latch) return false;

    auto* ivInit = dynamic_cast<ConstInt*>(iv->incomingValue(0));
    if (iv->incomingBlock(0) != L->preheader) ivInit = dynamic_cast<ConstInt*>(iv->incomingValue(1));
    ConstInt* ivStep = nullptr;
    for (unsigned k = 0; k < iv->numIncoming(); k++) {
        if (iv->incomingBlock(k) == L->preheader) continue;
        auto* back = dynamic_cast<Instruction*>(iv->incomingValue(k));
        if (!back || back->op() != Op::Add) return false;
        ivStep = dynamic_cast<ConstInt*>(back->operand(0) == iv ? back->operand(1) : back->operand(0));
        break;
    }
    if (!ivInit || !ivStep) return false;

    struct RewriteSite {
        GEPInst* gep = nullptr;
        Value* outer = nullptr;
        int64_t outerScale = 0;
        int64_t constant = 0;
    };
    std::vector<RewriteSite> sites;

    for (auto& bbUp : f.blocks()) {
        BasicBlock* bb = bbUp.get();
        if (!L->blocks.count(bb)) continue;
        for (auto* inst = bb->first(); inst; inst = inst->next()) {
            auto* gep = dynamic_cast<GEPInst*>(inst);
            if (!gep || gep->numIndices() != 1) continue;
            AffineIndexMatch match;
            if (!matchAffineIndex(gep->index(0), iv, match)) continue;
            if (!dominatesValue(dt, L->preheader, match.outer)) continue;
            sites.push_back({gep, match.outer, match.outerScale, match.constant});
        }
    }
    if (sites.empty()) return false;

    bool changed = false;
    for (auto& site : sites) {
        IRBuilder preBuilder(L->preheader);
        preBuilder.setInsertPoint(L->preheader, L->preheader->terminator());
        Value* startIndex = buildScaledValue(preBuilder, site.outer, site.outerScale);
        int64_t initOffset = site.constant + ivInit->value();
        startIndex = addConst(preBuilder, startIndex, initOffset);
        auto* initPtr = preBuilder.createGEP(site.gep->sourceType(), site.gep->base());
        initPtr->addIndex(startIndex);

        auto* rowPtrPhi = new PhiInst(initPtr->type());
        f.trackInst(rowPtrPhi);
        L->header->insertBefore(L->header->first(), rowPtrPhi);
        rowPtrPhi->addIncoming(initPtr, L->preheader);

        auto* nextPtr = new GEPInst(site.gep->sourceType(), rowPtrPhi);
        f.trackInst(nextPtr);
        nextPtr->addIndex(ConstInt::get(ivStep->value()));
        if (auto* latchTerm = latch->terminator()) latch->insertBefore(latchTerm, nextPtr);
        else latch->append(nextPtr);
        rowPtrPhi->addIncoming(nextPtr, latch);

        site.gep->replaceAllUsesWith(rowPtrPhi);
        site.gep->parent()->removeInst(site.gep);
        site.gep->clearOperands();
        changed = true;
    }

    return changed;
}

} // namespace

// Loop Strength Reduction (LSR).
//
// For an affine IV  i ∈ [0, N, step=s)  used as the address index in
//   p = base + i * scale
// we create a derived IV  ptr_i  that advances by  scale*s  per iteration,
// and replace the multiplication + addition with a simple +=step.
//
// This eliminates the IV*scale multiplication inside the loop.
//
// Canonical form precondition (LoopSimplify provides it):
//   header:  i = phi(init, i+step, [pre, latch])
//            use: q = base + i * scale
// Rewrite: introduce `p = phi(base + init*scale, p_next)` at header, and
//          `p_next = p + (scale*step)` in latch.
//
// Limitation: for this v5 we only rewrite for the common case
//   idx  = mul IV, 4    (because of flat-array stride=1 + GEP lsl #2)
//  → GEP base, idx
// Our HIR-lowering's GEP already does `base + idx*4` via ADD_shifted (so the
// multiply is a shift, not a MUL op). There's little gain from LSR in that
// form. Skip unless we detect a literal `mul IV, const` op. Retained for
// future when SCEV is extended.

class LSR2 : public FunctionPassBase {
public:
    const char* name() const override { return "LSR"; }
    PreservedAnalyses runOnFunction(Function& f, AnalysisManager& am) override {
        auto* li = am.getFunctionResult<LoopInfoAnalysis>(f);
        auto* sc = am.getFunctionResult<SCEVAnalysis>(f);
        auto* dt = am.getFunctionResult<DomTreeAnalysis>(f);
        if (!li || !sc || !dt) return PreservedAnalyses::all();
        bool any = false;
        for (auto& up : li->loops) {
            Loop* L = up.get();
            // Find IV phi in the header.
            PhiInst* iv = nullptr;
            for (auto* i = L->header->first(); i; i = i->next()) {
                if (auto* p = dynamic_cast<PhiInst*>(i)) {
                    if (!iv && sc->isAffineIV(p)) iv = p;
                } else break;
            }
            if (!iv) continue;
            any |= rewriteAffineGEPs(f, L, iv, *dt);
            // Find uses of iv that are `mul iv, const` inside the loop body.
            std::vector<Instruction*> muls;
            for (auto* u : iv->users()) {
                auto* inst = dynamic_cast<Instruction*>(u);
                if (!inst || !inst->parent() || !L->blocks.count(inst->parent())) continue;
                if (inst->op() != Op::Mul) continue;
                // Determine which operand is iv, and the constant.
                auto* a = dynamic_cast<ConstInt*>(inst->operand(0));
                auto* b = dynamic_cast<ConstInt*>(inst->operand(1));
                if (!(a || b)) continue;
                muls.push_back(inst);
            }
            if (muls.empty()) continue;
            if (!L->preheader) continue;   // need preheader for init value
            // For each mul, introduce a derived phi:
            //   init_value = const * iv_init
            //   step       = const * iv_step
            //   d = phi(init_value from preheader, d+step from latch)
            // and replace the mul with d.
            auto& ivInfo = sc->ivs[iv];
            auto* ivInit = dynamic_cast<ConstInt*>(ivInfo.init);
            auto* ivStep = dynamic_cast<ConstInt*>(ivInfo.step);
            if (!ivInit || !ivStep) continue;
            // Find the latch.
            BasicBlock* latch = nullptr;
            for (unsigned k = 0; k < iv->numIncoming(); k++) {
                if (iv->incomingBlock(k) != L->preheader) {
                    latch = iv->incomingBlock(k);
                    break;
                }
            }
            if (!latch) continue;
            for (auto* m : muls) {
                auto* c = dynamic_cast<ConstInt*>(
                    dynamic_cast<ConstInt*>(m->operand(0)) ? m->operand(0) : m->operand(1));
                if (!c) continue;
                i32 cv = c->value();
                i64 initV = (i64)ivInit->value() * cv;
                i64 stepV = (i64)ivStep->value() * cv;
                // Build phi at header: one incoming from preheader (init),
                // one from latch (d+step).
                auto* dPhi = new PhiInst(Type::getI32());
                f.trackInst(dPhi);
                L->header->insertBefore(L->header->first(), dPhi);
                dPhi->addIncoming(ConstInt::get((i32)initV), L->preheader);
                // In latch, insert d+step before latch's terminator.
                auto* latchTerm = latch->terminator();
                auto* add = new GenericInst(Op::Add, Type::getI32(), dPhi, ConstInt::get((i32)stepV));
                f.trackInst(add);
                if (latchTerm) latch->insertBefore(latchTerm, add);
                else latch->append(add);
                dPhi->addIncoming(add, latch);
                // Replace all uses of `m` with dPhi.
                m->replaceAllUsesWith(dPhi);
                if (m->parent()) {
                    m->parent()->removeInst(m);
                    m->clearOperands();
                }
                any = true;
            }
        }
        return any ? PreservedAnalyses::none() : PreservedAnalyses::all();
    }
};
FunctionPassBase* createLSR2() { return new LSR2(); }

// ---- IndVarSimplify ----
// Eliminates redundant IVs. v5 impl: if two IVs in the same header have the
// same (init, step), keep only one and RAUW the other.
class IndVarSimplify2 : public FunctionPassBase {
public:
    const char* name() const override { return "IndVarSimplify"; }
    PreservedAnalyses runOnFunction(Function& f, AnalysisManager& am) override {
        auto* li = am.getFunctionResult<LoopInfoAnalysis>(f);
        auto* sc = am.getFunctionResult<SCEVAnalysis>(f);
        if (!li || !sc) return PreservedAnalyses::all();
        bool any = false;
        for (auto& up : li->loops) {
            Loop* L = up.get();
            std::vector<PhiInst*> phis;
            for (auto* i = L->header->first(); i; i = i->next()) {
                if (auto* p = dynamic_cast<PhiInst*>(i)) phis.push_back(p);
                else break;
            }
            // Pairwise dedup.
            for (size_t i = 0; i < phis.size(); i++) {
                if (!sc->isAffineIV(phis[i])) continue;
                for (size_t j = i + 1; j < phis.size(); j++) {
                    if (!sc->isAffineIV(phis[j])) continue;
                    auto& A = sc->ivs[phis[i]];
                    auto& B = sc->ivs[phis[j]];
                    auto* aI = dynamic_cast<ConstInt*>(A.init);
                    auto* bI = dynamic_cast<ConstInt*>(B.init);
                    auto* aS = dynamic_cast<ConstInt*>(A.step);
                    auto* bS = dynamic_cast<ConstInt*>(B.step);
                    if (!aI || !bI || !aS || !bS) continue;
                    if (aI->value() == bI->value() && aS->value() == bS->value()
                        && phis[i]->type() == phis[j]->type()) {
                        phis[j]->replaceAllUsesWith(phis[i]);
                        if (phis[j]->parent()) {
                            phis[j]->parent()->removeInst(phis[j]);
                            phis[j]->clearOperands();
                        }
                        any = true;
                    }
                }
            }
        }
        return any ? PreservedAnalyses::none() : PreservedAnalyses::all();
    }
};
FunctionPassBase* createIndVarSimplify2() { return new IndVarSimplify2(); }

} }
