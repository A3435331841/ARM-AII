#include "Transforms/Passes.h"

namespace sycc { namespace mir {

// Jump Threading.
//
// Pattern:
//   pred_k:  br bb
//   bb:      c = phi [c_1 from pred_1], ...    // some c_k is constant
//            condbr c, T, F
//
// For each predecessor whose incoming phi value is a constant, thread the
// branch directly: pred_k → T or F (depending on the const), bypassing bb.
// This removes redundant control flow when predecessor's value is known.
//
// Safety: only thread when (a) bb contains only phis + the cond + the condbr,
// or we duplicate bb's straight-line body into each predecessor (not done here).
class JumpThreading : public FunctionPassBase {
public:
    const char* name() const override { return "JumpThreading"; }
    PreservedAnalyses runOnFunction(Function& f, AnalysisManager&) override {
        bool any = false;
        for (auto& bb : f.blocks()) {
            auto* term = bb->terminator();
            if (!term || term->op() != Op::CondBr) continue;
            auto* cb = static_cast<CondBrInst*>(term);
            // Condition must be a phi in this same block.
            auto* phi = dynamic_cast<PhiInst*>(cb->condition());
            if (!phi || phi->parent() != bb.get()) continue;
            // BB must be "thin": only phis and the condbr (allowing the cond
            // phi itself as the last inst before condbr, which it is).
            bool thin = true;
            for (auto* i = bb->first(); i; i = i->next()) {
                if (i == term) break;
                if (!dynamic_cast<PhiInst*>(i)) { thin = false; break; }
            }
            if (!thin) continue;

            // For each incoming with a constant value, redirect pred's branch.
            for (unsigned k = 0; k < phi->numIncoming(); ) {
                auto* ci = dynamic_cast<ConstInt*>(phi->incomingValue(k));
                if (!ci) { k++; continue; }
                BasicBlock* pred = phi->incomingBlock(k);
                BasicBlock* target = ci->value() ? cb->trueDest() : cb->falseDest();
                // Redirect pred's terminator.
                auto* pT = pred->terminator();
                if (!pT) { k++; continue; }
                if (auto* br = dynamic_cast<BrInst*>(pT)) {
                    if (br->dest() == bb.get()) br->setDest(target);
                } else if (auto* cp = dynamic_cast<CondBrInst*>(pT)) {
                    if (cp->trueDest() == bb.get()) cp->setTrueDest(target);
                    if (cp->falseDest() == bb.get()) cp->setFalseDest(target);
                } else { k++; continue; }
                // Also: if `target` has phis, they need new incomings from pred.
                for (auto* i = target->first(); i; i = i->next()) {
                    auto* tp = dynamic_cast<PhiInst*>(i);
                    if (!tp) break;
                    // Find existing incoming from bb, duplicate for pred.
                    for (unsigned j = 0; j < tp->numIncoming(); j++) {
                        if (tp->incomingBlock(j) == bb.get()) {
                            tp->addIncoming(tp->incomingValue(j), pred);
                            break;
                        }
                    }
                }
                // Remove this incoming from the phi in `bb`.
                phi->removeIncoming(k);
                any = true;
                // Don't increment k — index now points to next.
            }
        }
        return any ? PreservedAnalyses::none() : PreservedAnalyses::all();
    }
};
FunctionPassBase* createJumpThreading() { return new JumpThreading(); }

} }
