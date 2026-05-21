#include "Transforms/Passes.h"
#include <unordered_set>

namespace sycc { namespace mir {

// GlobalOpt:
// - If a global scalar is never stored (only loaded), replace each Load with
//   its initial constant value.
// - If a global array is const-qualified, nothing to do (already const-folded
//   at sema for direct-index loads).
// - Remove unused globals.
class GlobalOpt2 : public ModulePassBase {
public:
    const char* name() const override { return "GlobalOpt"; }
    PreservedAnalyses runOnModule(Module& m, AnalysisManager&) override {
        bool any = false;
        std::unordered_set<GlobalVariable*> storeTargets;
        // First, find which globals are ever stored to.
        for (auto& f : m.functions()) {
            for (auto& bb : f->blocks()) {
                for (auto* i = bb->first(); i; i = i->next()) {
                    if (auto* st = dynamic_cast<StoreInst*>(i)) {
                        // Trace pointer through GEPs to base.
                        Value* p = st->pointer();
                        while (true) {
                            if (auto* gep = dynamic_cast<GEPInst*>(p)) { p = gep->base(); continue; }
                            if (auto* ci = dynamic_cast<Instruction*>(p); ci && ci->op() == Op::BitCast) { p = ci->operand(0); continue; }
                            break;
                        }
                        if (auto* gv = dynamic_cast<GlobalVariable*>(p)) storeTargets.insert(gv);
                    }
                }
            }
        }

        // For each global that is never a store target AND has an initializer,
        // replace each Load of its pointer with the initial constant.
        for (auto& g : m.globals()) {
            if (storeTargets.count(g.get())) continue;
            if (g->isStringLiteral()) continue;
            if (g->valueType()->isArray()) continue;   // leave array-global loads alone
            // Scalar global, never stored.
            Value* constVal = nullptr;
            if (g->valueType()->isF32()) {
                f32 iv = g->floatInit().empty() ? 0.0f : g->floatInit()[0];
                constVal = ConstFloat::get(iv);
            } else {
                i32 iv = g->intInit().empty() ? 0 : g->intInit()[0];
                constVal = ConstInt::get(iv);
            }
            // Replace Loads.
            std::vector<Instruction*> toRemove;
            for (auto* u : g->users()) {
                auto* ld = dynamic_cast<LoadInst*>(u);
                if (!ld) continue;
                if (ld->pointer() != g.get()) continue;
                ld->replaceAllUsesWith(constVal);
                toRemove.push_back(ld);
            }
            for (auto* x : toRemove) if (x->parent()) x->parent()->removeInst(x);
            if (!toRemove.empty()) any = true;
        }
        return any ? PreservedAnalyses::none() : PreservedAnalyses::all();
    }
};
ModulePassBase* createGlobalOpt2() { return new GlobalOpt2(); }

// Compatibility wrapper for the v5 dead-argument factory name. The active
// implementation replaces unused call arguments with undef; it does not change
// function signatures.
class DeadArgElim2 : public ModulePassBase {
public:
    const char* name() const override { return "DeadArgElim"; }
    PreservedAnalyses runOnModule(Module& m, AnalysisManager& am) override {
        auto p = std::unique_ptr<ModulePassBase>(createDeadArgElimReal());
        return p->runOnModule(m, am);
    }
};
ModulePassBase* createDeadArgElim2() { return createDeadArgElimReal(); }

} }
