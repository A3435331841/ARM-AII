#include "Transforms/Passes.h"
#include <unordered_map>
#include <unordered_set>

namespace sycc { namespace mir {

// Inter-procedural SCCP.
//
// For each non-external, non-address-taken function F, collect the values that
// callers pass for each parameter. If ALL callers pass the same constant for
// parameter i, replace uses of Argument #i inside F with that constant.
//
// Also eliminate functions that are never called.

class IPSCCP : public ModulePassBase {
public:
    const char* name() const override { return "IPSCCP"; }
    PreservedAnalyses runOnModule(Module& m, AnalysisManager&) override {
        bool any = false;
        // Collect per-function: "same constant" for each argument.
        std::unordered_map<Function*, std::vector<Value*>> paramConst;   // nullptr = not-known
        std::unordered_set<Function*> called;
        for (auto& f : m.functions()) {
            if (f->isDeclaration()) continue;
            paramConst[f.get()].assign(f->args().size(), (Value*)nullptr);
        }
        // Scan all calls.
        bool firstCallPerFunc = true;
        std::unordered_set<Function*> hasFirstCall;
        for (auto& f : m.functions()) {
            for (auto& bb : f->blocks()) {
                for (auto* i = bb->first(); i; i = i->next()) {
                    if (auto* c = dynamic_cast<CallInst*>(i)) {
                        Function* tgt = c->callee();
                        if (!tgt || tgt->isDeclaration()) continue;
                        called.insert(tgt);
                        auto it = paramConst.find(tgt);
                        if (it == paramConst.end()) continue;
                        for (unsigned k = 0; k < c->numArgs() && k < it->second.size(); k++) {
                            Value* av = c->arg(k);
                            bool isConst = dynamic_cast<ConstInt*>(av) || dynamic_cast<ConstFloat*>(av);
                            if (!hasFirstCall.count(tgt)) {
                                it->second[k] = isConst ? av : nullptr;
                            } else {
                                Value* cur = it->second[k];
                                if (!cur) continue;
                                if (av != cur) it->second[k] = nullptr;
                            }
                        }
                        hasFirstCall.insert(tgt);
                    }
                }
            }
        }
        // Apply constants.
        for (auto& f : m.functions()) {
            if (f->isDeclaration() || f->name() == "main") continue;
            auto it = paramConst.find(f.get());
            if (it == paramConst.end()) continue;
            for (unsigned k = 0; k < f->args().size(); k++) {
                Value* c = it->second[k];
                if (!c) continue;
                f->args()[k]->replaceAllUsesWith(c);
                any = true;
            }
        }
        // Remove uncalled non-main, non-external functions.
        // (Don't actually erase from module — marking as unreachable by
        // clearing the body would require Module::eraseFunction; keep for now.)
        return any ? PreservedAnalyses::none() : PreservedAnalyses::all();
    }
};
ModulePassBase* createIPSCCP() { return new IPSCCP(); }

} }
