#include "Transforms/Passes.h"
#include "Analysis/LoopInfo.h"
#include "Analysis/SCEV.h"
#include "MIR/IRBuilder.h"
#include "PassManager/AnalysisManager.h"
#include <cstdio>

namespace sycc { namespace mir {

// Loop vectorizer (NEON) — real implementation.
//
// Pattern recognized (strict canonical form):
//
//   preheader:
//     br header
//   header:
//     %i = phi [0, preheader], [%i.next, latch]
//     %cmp = icmp slt %i, N     ; N = constant multiple of 4
//     condbr %cmp, body, exit
//   body:
//     %gA = GEP A, %i
//     %a  = load %gA
//     %gB = GEP B, %i
//     %b  = load %gB
//     %s  = add %a, %b   ; or sub / mul
//     %gC = GEP C, %i
//     store %s, %gC
//     %i.next = add %i, 1
//     br header
//   exit:
//
// Rewrite: replace the body's scalar ops with VLoad/VAdd/VStore operating on
// 4-wide vectors, and increment IV by 4 per iteration. This reduces 4 scalar
// iterations to 1 vector iteration.
//
// Constraint: loop trip count must be constant and divisible by 4. Types must
// be i32 or f32.

class LoopVectorizeReal : public FunctionPassBase {
public:
    const char* name() const override { return "LoopVectorize"; }
    PreservedAnalyses runOnFunction(Function& f, AnalysisManager& am) override {
        auto* li = am.getFunctionResult<LoopInfoAnalysis>(f);
        auto* sc = am.getFunctionResult<SCEVAnalysis>(f);
        if (!li || !sc) return PreservedAnalyses::all();
        if (getenv("SYCC_DISABLE_VECTOR")) return PreservedAnalyses::all();

        bool any = false;
        for (auto& up : li->loops) {
            Loop* L = up.get();
            if (tryVectorize(f, L, *sc)) any = true;
        }
        return any ? PreservedAnalyses::none() : PreservedAnalyses::all();
    }
private:
    bool tryVectorize(Function& f, Loop* L, SCEVInfo& sc) {
        if (L->latches.size() == 1 && L->latches[0] == L->header && L->blocks.size() == 1) {
            return tryVectorizeSelfLoop(f, L, sc);
        }
        if (L->latches.size() != 1) return false;
        if (L->blocks.size() != 2) return false;
        if (!L->preheader) return false;

        BasicBlock* H = L->header;
        BasicBlock* B = L->latches[0];
        if (B == H) return false;

        // Find canonical IV: phi with affine recurrence, init=0, step=1.
        PhiInst* iv = nullptr;
        for (auto* i = H->first(); i; i = i->next()) {
            if (auto* p = dynamic_cast<PhiInst*>(i)) {
                if (!sc.isAffineIV(p)) continue;
                auto& info = sc.ivs[p];
                auto* cInit = dynamic_cast<ConstInt*>(info.init);
                auto* cStep = dynamic_cast<ConstInt*>(info.step);
                if (!cInit || cInit->value() != 0) continue;
                if (!cStep || cStep->value() != 1) continue;
                iv = p; break;
            } else break;
        }
        if (!iv) return false;

        // Find exit test: icmp slt iv, N with const N divisible by 4.
        auto* term = H->terminator();
        if (!term || term->op() != Op::CondBr) return false;
        auto* cb = static_cast<CondBrInst*>(term);
        if (cb->trueDest() != B && cb->falseDest() != B) return false;
        auto* cond = dynamic_cast<Instruction*>(cb->condition());
        if (!cond || cond->op() != Op::ICmpSlt) return false;
        ConstInt* N = nullptr;
        if (cond->operand(0) == iv) N = dynamic_cast<ConstInt*>(cond->operand(1));
        else return false;
        if (!N) return false;
        if (N->value() <= 0 || N->value() % 4 != 0) return false;

        GEPInst* gA = nullptr;
        GEPInst* gB = nullptr;
        GEPInst* gC = nullptr;
        LoadInst* ldA = nullptr;
        LoadInst* ldB = nullptr;
        StoreInst* stC = nullptr;
        Instruction* op_ = nullptr;
        Instruction* ivNext = nullptr;
        std::vector<GEPInst*> geps;
        std::vector<LoadInst*> loads;

        for (auto* i = B->first(); i; i = i->next()) {
            if (i == B->terminator()) continue;
            if (auto* g = dynamic_cast<GEPInst*>(i)) {
                bool usesIV = false;
                for (unsigned k = 0; k < g->numIndices(); k++)
                    if (g->index(k) == iv) usesIV = true;
                if (!usesIV) return false;
                geps.push_back(g);
            } else if (auto* ld = dynamic_cast<LoadInst*>(i)) {
                loads.push_back(ld);
            } else if (auto* st = dynamic_cast<StoreInst*>(i)) {
                if (stC) return false;
                stC = st;
            } else if (auto* gi = dynamic_cast<GenericInst*>(i)) {
                if (gi->op() == Op::Add
                    && (gi->operand(0) == iv || gi->operand(1) == iv)
                    && (dynamic_cast<ConstInt*>(gi->operand(0)) || dynamic_cast<ConstInt*>(gi->operand(1)))) {
                    auto* c = dynamic_cast<ConstInt*>(
                        dynamic_cast<ConstInt*>(gi->operand(0)) ? gi->operand(0) : gi->operand(1));
                    if (c && c->value() == 1) {
                        ivNext = gi;
                        continue;
                    }
                }
                if (!op_) op_ = gi;
                else return false;
            } else return false;
        }
        if (geps.size() != 3 || loads.size() != 2 || !stC || !op_ || !ivNext) return false;

        ldA = loads[0];
        ldB = loads[1];
        gA = dynamic_cast<GEPInst*>(ldA->pointer());
        gB = dynamic_cast<GEPInst*>(ldB->pointer());
        gC = dynamic_cast<GEPInst*>(stC->pointer());
        if (!gA || !gB || !gC) return false;
        // Check wiring.
        if (stC->value() != op_) return false;
        if (ldA->users().size() != 1 || ldB->users().size() != 1 || op_->users().size() != 1) return false;
        if (op_->operand(0) != ldA || op_->operand(1) != ldB) {
            if (!(op_->operand(0) == ldB && op_->operand(1) == ldA)) return false;
        }
        // Supported ops.
        Op sop = op_->op();
        Op vop;
        switch (sop) {
            case Op::Add:  vop = Op::VAdd; break;
            case Op::Sub:  vop = Op::VSub; break;
            case Op::Mul:  vop = Op::VMul; break;
            case Op::FAdd: vop = Op::VFAdd; break;
            case Op::FMul: vop = Op::VFMul; break;
            default: return false;
        }

        auto* vl1 = new GenericInst(Op::VLoad, ldA->type(), ldA->pointer());
        f.trackInst(vl1);
        B->insertBefore(ldA, vl1);

        auto* vl2 = new GenericInst(Op::VLoad, ldB->type(), ldB->pointer());
        f.trackInst(vl2);
        B->insertBefore(ldB, vl2);

        auto* vadd = new GenericInst(vop, op_->type(), vl1, vl2);
        f.trackInst(vadd);
        B->insertBefore(op_, vadd);

        auto* vst = new GenericInst(Op::VStore, Type::getVoid(), vadd);
        vst->appendOperand(stC->pointer());
        f.trackInst(vst);
        B->insertBefore(stC, vst);

        B->removeInst(ldA);
        B->removeInst(ldB);
        B->removeInst(op_);
        B->removeInst(stC);

        for (unsigned k = 0; k < ivNext->numOperands(); k++) {
            if (auto* c = dynamic_cast<ConstInt*>(ivNext->operand(k))) {
                if (c->value() == 1) ivNext->setOperand(k, ConstInt::get(4));
            }
        }
        return true;
    }

    bool tryVectorizeSelfLoop(Function& f, Loop* L, SCEVInfo& sc) {
        BasicBlock* H = L->header;
        PhiInst* iv = nullptr;
        for (auto* i = H->first(); i; i = i->next()) {
            if (auto* p = dynamic_cast<PhiInst*>(i)) {
                if (!sc.isAffineIV(p)) continue;
                auto& info = sc.ivs[p];
                auto* cInit = dynamic_cast<ConstInt*>(info.init);
                auto* cStep = dynamic_cast<ConstInt*>(info.step);
                if (!cInit || cInit->value() != 0) continue;
                if (!cStep || cStep->value() != 1) continue;
                iv = p;
                break;
            } else break;
        }
        if (!iv) return false;

        auto* term = dynamic_cast<CondBrInst*>(H->terminator());
        if (!term) return false;
        auto* cond = dynamic_cast<Instruction*>(term->condition());
        if (!cond || cond->op() != Op::ICmpSlt) return false;
        BasicBlock* exitBB = (term->trueDest() == H) ? term->falseDest()
                            : (term->falseDest() == H) ? term->trueDest() : nullptr;
        if (!exitBB) return false;

        std::vector<GEPInst*> geps;
        std::vector<LoadInst*> loads;
        StoreInst* stC = nullptr;
        Instruction* op_ = nullptr;
        Instruction* ivNext = nullptr;
        for (auto* i = H->first(); i; i = i->next()) {
            if (i == iv || i == cond || i == term) continue;
            if (auto* g = dynamic_cast<GEPInst*>(i)) {
                bool usesIV = false;
                for (unsigned k = 0; k < g->numIndices(); k++) {
                    if (g->index(k) == iv) usesIV = true;
                }
                if (!usesIV) return false;
                geps.push_back(g);
            } else if (auto* ld = dynamic_cast<LoadInst*>(i)) {
                loads.push_back(ld);
            } else if (auto* st = dynamic_cast<StoreInst*>(i)) {
                if (stC) return false;
                stC = st;
            } else if (auto* gi = dynamic_cast<GenericInst*>(i)) {
                if (gi->op() == Op::Add
                    && (gi->operand(0) == iv || gi->operand(1) == iv)
                    && (dynamic_cast<ConstInt*>(gi->operand(0)) || dynamic_cast<ConstInt*>(gi->operand(1)))) {
                    auto* c = dynamic_cast<ConstInt*>(
                        dynamic_cast<ConstInt*>(gi->operand(0)) ? gi->operand(0) : gi->operand(1));
                    if (c && c->value() == 1) {
                        ivNext = gi;
                        continue;
                    }
                }
                if (!op_) op_ = gi;
                else return false;
            } else return false;
        }
        if (geps.size() != 3 || loads.size() != 2 || !stC || !op_ || !ivNext) return false;
        auto* ldA = loads[0];
        auto* ldB = loads[1];
        auto* gA = dynamic_cast<GEPInst*>(ldA->pointer());
        auto* gB = dynamic_cast<GEPInst*>(ldB->pointer());
        auto* gC = dynamic_cast<GEPInst*>(stC->pointer());
        if (!gA || !gB || !gC) return false;
        if (stC->value() != op_) return false;
        if (ldA->users().size() != 1 || ldB->users().size() != 1 || op_->users().size() != 1) return false;

        ConstInt* N = nullptr;
        if (cond->operand(0) == ivNext) N = dynamic_cast<ConstInt*>(cond->operand(1));
        else if (cond->operand(1) == ivNext) N = dynamic_cast<ConstInt*>(cond->operand(0));
        else if (cond->operand(0) == iv) N = dynamic_cast<ConstInt*>(cond->operand(1));
        else if (cond->operand(1) == iv) N = dynamic_cast<ConstInt*>(cond->operand(0));
        if (!N || N->value() <= 0 || N->value() % 4 != 0) return false;

        Op vop;
        switch (op_->op()) {
            case Op::Add: vop = Op::VAdd; break;
            case Op::Sub: vop = Op::VSub; break;
            case Op::Mul: vop = Op::VMul; break;
            case Op::FAdd: vop = Op::VFAdd; break;
            case Op::FMul: vop = Op::VFMul; break;
            default: return false;
        }

        auto* vl1 = new GenericInst(Op::VLoad, ldA->type(), ldA->pointer());
        auto* vl2 = new GenericInst(Op::VLoad, ldB->type(), ldB->pointer());
        auto* vopInst = new GenericInst(vop, op_->type(), vl1, vl2);
        auto* vst = new GenericInst(Op::VStore, Type::getVoid(), vopInst);
        vst->appendOperand(stC->pointer());
        f.trackInst(vl1);
        f.trackInst(vl2);
        f.trackInst(vopInst);
        f.trackInst(vst);
        H->insertBefore(ldA, vl1);
        H->insertBefore(ldB, vl2);
        H->insertBefore(op_, vopInst);
        H->insertBefore(stC, vst);
        H->removeInst(ldA);
        H->removeInst(ldB);
        H->removeInst(op_);
        H->removeInst(stC);

        for (unsigned k = 0; k < ivNext->numOperands(); k++) {
            if (auto* c = dynamic_cast<ConstInt*>(ivNext->operand(k))) {
                if (c->value() == 1) ivNext->setOperand(k, ConstInt::get(4));
            }
        }
        return true;
    }
};
FunctionPassBase* createLoopVectorizeReal() { return new LoopVectorizeReal(); }

} }
