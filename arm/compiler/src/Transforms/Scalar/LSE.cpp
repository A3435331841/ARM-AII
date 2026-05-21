#include "Transforms/Passes.h"
#include "Analysis/AliasAnalysis.h"
#include <unordered_map>
#include <cstdint>

namespace sycc { namespace mir {

// Load-Store elimination (block-local w/ conservative alias).
class LSE : public FunctionPassBase {
public:
    const char* name() const override { return "LSE"; }
    PreservedAnalyses runOnFunction(Function& f, AnalysisManager& am) override {
        auto* aa = am.getFunctionResult<AliasAnalysis>(f);
        bool any = false;
        for (auto& bb : f.blocks()) {
            std::unordered_map<Value*, Value*> mem;  // pointer → value
            auto invalidate = [&]() { mem.clear(); };
            for (auto* i = bb->first(); i;) {
                auto* next = i->next();
                if (auto* ld = dynamic_cast<LoadInst*>(i)) {
                    auto it = mem.find(ld->pointer());
                    if (it != mem.end() && it->second->type() == ld->type()) {
                        ld->replaceAllUsesWith(it->second);
                        bb->removeInst(ld);
                        any = true; i = next; continue;
                    }
                    mem[ld->pointer()] = ld;
                } else if (auto* st = dynamic_cast<StoreInst*>(i)) {
                    // Invalidate any entry that may alias with st->pointer().
                    if (aa) {
                        for (auto it = mem.begin(); it != mem.end();) {
                            auto k = aa->query(it->first, st->pointer());
                            if (k != AliasInfo::NoAlias) it = mem.erase(it);
                            else ++it;
                        }
                    } else mem.clear();
                    mem[st->pointer()] = st->value();
                } else if (i->op() == Op::Call) {
                    invalidate();
                }
                i = next;
            }
        }
        return any ? PreservedAnalyses::none() : PreservedAnalyses::all();
    }
};
FunctionPassBase* createLoadStoreElim() { return new LSE(); }

} }
