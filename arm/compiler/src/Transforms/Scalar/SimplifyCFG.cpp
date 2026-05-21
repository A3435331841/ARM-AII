#include "Transforms/Passes.h"
#include "Analysis/DomTree.h"
#include <unordered_set>
#include <algorithm>

namespace sycc { namespace mir {

// SimplifyCFG: fold constant CondBr, remove unreachable blocks, clean phi incomings
// from unreachable blocks.
class SimplifyCFG : public FunctionPassBase {
public:
    const char* name() const override { return "SimplifyCFG"; }
    PreservedAnalyses runOnFunction(Function& f, AnalysisManager& am) override {
        bool changed = false;
        // Fold CondBr w/ const cond.
        for (auto& bb : f.blocks()) {
            auto* t = bb->terminator();
            if (!t || t->op() != Op::CondBr) continue;
            auto* cb = static_cast<CondBrInst*>(t);
            if (auto* ci = dynamic_cast<ConstInt*>(cb->condition())) {
                BasicBlock* tgt = ci->value() ? cb->trueDest() : cb->falseDest();
                bb->removeInst(cb);
                auto* br = new BrInst(tgt);
                f.trackInst(br);
                bb->append(br);
                changed = true;
            }
        }
        // Compute reachable set.
        std::unordered_set<BasicBlock*> reach;
        if (f.entry()) {
            std::vector<BasicBlock*> stk = {f.entry()};
            reach.insert(f.entry());
            while (!stk.empty()) {
                auto* x = stk.back(); stk.pop_back();
                for (auto* s : x->successors()) if (reach.insert(s).second) stk.push_back(s);
            }
        }
        // Prune phi incomings from unreachable preds.
        for (auto& bb : f.blocks()) {
            if (!reach.count(bb.get())) continue;
            for (auto* i = bb->first(); i;) {
                auto* next = i->next();
                if (auto* phi = dynamic_cast<PhiInst*>(i)) {
                    unsigned n = phi->numIncoming();
                    std::vector<std::pair<Value*, BasicBlock*>> keep;
                    for (unsigned k = 0; k < n; k++) {
                        if (reach.count(phi->incomingBlock(k)))
                            keep.emplace_back(phi->incomingValue(k), phi->incomingBlock(k));
                    }
                    if (keep.size() != n) {
                        auto* np = new PhiInst(phi->type());
                        f.trackInst(np);
                        for (auto [v, pb] : keep) np->addIncoming(v, pb);
                        bb->insertBefore(phi, np);
                        phi->replaceAllUsesWith(np);
                        bb->removeInst(phi);
                        changed = true;
                    }
                }
                i = next;
            }
        }
        return changed ? PreservedAnalyses::none() : PreservedAnalyses::all();
    }
};
FunctionPassBase* createSimplifyCFG() { return new SimplifyCFG(); }

} }
