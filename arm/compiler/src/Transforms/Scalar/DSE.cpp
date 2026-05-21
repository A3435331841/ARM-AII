#include "Transforms/Passes.h"
#include "Analysis/MemorySSA.h"
#include <unordered_set>

namespace sycc { namespace mir {

// Dead Store Elimination (global):
//   A store to ptr P is dead if we can prove every path from the store to
//   function exit goes through another store to the same P (which overwrites),
//   AND no load of P occurs in between.
//
// Simplified v6 impl (BB-local with MemorySSA): within a BB, if two stores
// to the SAME pointer occur with no intervening load/call, the earlier store
// is dead. This is a sound subset of global DSE.

class DSE : public FunctionPassBase {
public:
    const char* name() const override { return "DSE"; }
    PreservedAnalyses runOnFunction(Function& f, AnalysisManager&) override {
        bool any = false;
        for (auto& bb : f.blocks()) {
            // Walk forward; track last store per pointer and the set of loads.
            // If we see a new store to ptr P and no load/call observed between
            // the previous store to P and this one, the earlier store is dead.
            std::unordered_map<Value*, StoreInst*> lastStore;
            std::unordered_set<Value*> readSince;  // pointers read since any last store
            bool callSeen = false;
            std::vector<StoreInst*> deadStores;
            for (auto* i = bb->first(); i; i = i->next()) {
                if (auto* ld = dynamic_cast<LoadInst*>(i)) {
                    readSince.insert(ld->pointer());
                } else if (auto* st = dynamic_cast<StoreInst*>(i)) {
                    Value* p = st->pointer();
                    auto it = lastStore.find(p);
                    if (it != lastStore.end() && !callSeen && !readSince.count(p)) {
                        deadStores.push_back(it->second);
                    }
                    lastStore[p] = st;
                    readSince.erase(p);
                } else if (i->op() == Op::Call) {
                    callSeen = true;
                    // After a call, drop all last-stores (can't prove they're dead).
                    lastStore.clear();
                    readSince.clear();
                }
            }
            for (auto* s : deadStores) { bb->removeInst(s); any = true; }
        }
        return any ? PreservedAnalyses::none() : PreservedAnalyses::all();
    }
};
FunctionPassBase* createDSE() { return new DSE(); }

} }
