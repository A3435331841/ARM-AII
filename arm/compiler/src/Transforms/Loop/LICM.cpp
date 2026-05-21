#include "Transforms/Passes.h"
#include "Analysis/LoopInfo.h"
#include <algorithm>

namespace sycc { namespace mir {

class LICM : public FunctionPassBase {
public:
    const char* name() const override { return "LICM"; }
    PreservedAnalyses runOnFunction(Function& f, AnalysisManager& am) override {
        auto* li = am.getFunctionResult<LoopInfoAnalysis>(f);
        if (!li || li->loops.empty()) return PreservedAnalyses::all();
        bool any = false;
        std::vector<Loop*> order;
        for (auto& up : li->loops) order.push_back(up.get());
        std::sort(order.begin(), order.end(),
                  [](Loop* a, Loop* b) { return a->depth > b->depth; });
        for (Loop* L : order) {
            if (!L->preheader) continue;
            auto* term = L->preheader->terminator();
            if (!term || term->op() != Op::Br) continue;
            bool changed = true;
            int iter = 0;
            while (changed && iter++ < 10) {
                changed = false;
                for (auto* bb : L->blocks) {
                    for (auto* i = bb->first(); i;) {
                        auto* next = i->next();
                        if (i->op() != Op::Phi && canHoist(i) && allOpsOutside(i, L->blocks)) {
                            bb->removeInst(i);
                            L->preheader->insertBefore(term, i);
                            changed = true;
                            any = true;
                        }
                        i = next;
                    }
                }
            }
        }
        return any ? PreservedAnalyses::none() : PreservedAnalyses::all();
    }

private:
    static bool canHoist(Instruction* i) {
        if (opIsPureArith(i->op()) || opIsCompare(i->op())) return true;
        if (i->op() == Op::GEP) return true;
        return false;
    }

    static bool allOpsOutside(Instruction* i, const std::unordered_set<BasicBlock*>& loopBlocks) {
        for (unsigned k = 0; k < i->numOperands(); k++) {
            auto* v = i->operand(k);
            if (auto* d = dynamic_cast<Instruction*>(v)) {
                if (d->parent() && loopBlocks.count(d->parent())) return false;
            }
        }
        return true;
    }
};

FunctionPassBase* createLICM() { return new LICM(); }

} } // namespace sycc::mir
