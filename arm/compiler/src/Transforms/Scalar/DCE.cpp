#include "Transforms/Passes.h"
#include <vector>

namespace sycc { namespace mir {

class DCE : public FunctionPassBase {
public:
    const char* name() const override { return "DCE"; }
    PreservedAnalyses runOnFunction(Function& f, AnalysisManager&) override {
        bool any = false;
        bool again = true;
        while (again) {
            again = false;
            for (auto& bb : f.blocks()) {
                std::vector<Instruction*> drop;
                for (auto* i = bb->first(); i; i = i->next()) {
                    if (opHasSideEffect(i->op())) continue;
                    if (!i->users().empty()) continue;
                    drop.push_back(i);
                }
                for (auto* x : drop) {
                    bb->removeInst(x);
                    x->clearOperands();
                    again = true;
                    any = true;
                }
            }
        }
        return any ? PreservedAnalyses::none() : PreservedAnalyses::all();
    }
};
FunctionPassBase* createDCE() { return new DCE(); }

// Aggressive DCE: a Store is dead if the pointed-to memory is never read
// before being overwritten or the function returns. We keep a simple form:
// a Store whose pointer is an alloca with no Load users is dead.
class ADCE : public FunctionPassBase {
public:
    const char* name() const override { return "ADCE"; }
    PreservedAnalyses runOnFunction(Function& f, AnalysisManager&) override {
        bool changed = false;
        for (auto& bb : f.blocks()) {
            std::vector<Instruction*> drop;
            for (auto* i = bb->first(); i; i = i->next()) {
                if (auto* st = dynamic_cast<StoreInst*>(i)) {
                    auto* a = dynamic_cast<AllocaInst*>(st->pointer());
                    if (!a) continue;
                    bool hasLoad = false;
                    for (auto* u : a->users()) {
                        auto* ins = dynamic_cast<Instruction*>(u);
                        if (ins && ins->op() == Op::Load) { hasLoad = true; break; }
                    }
                    if (!hasLoad) drop.push_back(st);
                }
            }
            for (auto* x : drop) {
                bb->removeInst(x);
                x->clearOperands();
                changed = true;
            }
        }
        return changed ? PreservedAnalyses::none() : PreservedAnalyses::all();
    }
};
FunctionPassBase* createADCE() { return new ADCE(); }

} }
