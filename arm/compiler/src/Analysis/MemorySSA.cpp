#include "Analysis/MemorySSA.h"
#include "Analysis/AliasAnalysis.h"
#include "Analysis/DomTree.h"
#include "PassManager/AnalysisManager.h"

namespace sycc { namespace mir {

const MemoryAccess* MemorySSAInfo::walkToRoot(MemoryAccess* access) const {
    if (!access) return nullptr;
    const MemoryAccess* cur = access;
    while (cur->definingAccess && cur->definingAccess != cur)
        cur = cur->definingAccess;
    return cur;
}

MemorySSAInfo MemorySSAAnalysis::runImpl(Function& f, AnalysisManager& am) {
    MemorySSAInfo R;
    auto* aa = am.getFunctionResult<AliasAnalysis>(f);
    (void)aa;

    // Per-block last store/call tracking, indexed by block.
    std::unordered_map<BasicBlock*, std::unordered_map<Value*, Instruction*>> blockLastStore;
    std::unordered_map<BasicBlock*, Instruction*> blockLastCall;

    // Pass 1: Walk each BB forward, building intra-block MemoryAccess nodes.
    for (auto& bb : f.blocks()) {
        std::unordered_map<Value*, Instruction*>& lastStore = blockLastStore[bb.get()];
        Instruction* lastCall = nullptr;

        for (auto* i = bb->first(); i; i = i->next()) {
            if (auto* ld = dynamic_cast<LoadInst*>(i)) {
                // Find clobbering access within this block.
                Instruction* clob = nullptr;
                auto it = lastStore.find(ld->pointer());
                if (it != lastStore.end()) clob = it->second;
                if (lastCall && !clob) clob = lastCall;
                R.clobbers[ld] = clob;

                auto ma = std::make_unique<MemoryAccess>();
                ma->kind = MemoryAccess::Use;
                ma->inst = ld;
                ma->block = bb.get();
                if (clob) {
                    auto defIt = R.accesses.find(clob);
                    if (defIt != R.accesses.end()) {
                        ma->definingAccess = defIt->second.get();
                        defIt->second->users.push_back(ma.get());
                    }
                }
                R.accesses[ld] = std::move(ma);

            } else if (auto* st = dynamic_cast<StoreInst*>(i)) {
                lastStore[st->pointer()] = st;

                auto ma = std::make_unique<MemoryAccess>();
                ma->kind = MemoryAccess::Definition;
                ma->inst = st;
                ma->block = bb.get();
                R.accesses[st] = std::move(ma);

            } else if (i->op() == Op::Call) {
                lastCall = i;
                lastStore.clear();

                auto ma = std::make_unique<MemoryAccess>();
                ma->kind = MemoryAccess::Definition;
                ma->inst = i;
                ma->block = bb.get();
                R.accesses[i] = std::move(ma);
            }
        }
        blockLastCall[bb.get()] = lastCall;
    }

    // Pass 2: Place MemoryPhis at merge points (blocks with >1 predecessor).
    for (auto& bb : f.blocks()) {
        if (bb->predecessors().size() > 1) {
            auto mp = std::make_unique<MemoryAccess>();
            mp->kind = MemoryAccess::Phi;
            mp->block = bb.get();

            // Connect MemoryPhi to the last memory definition in each predecessor.
            for (auto* pred : bb->predecessors()) {
                // Find the last memory-defining access in this predecessor.
                const MemoryAccess* predDef = nullptr;

                // Check if the predecessor has a MemoryPhi at its end (if it's a merge).
                auto phiIt = R.phis.find(pred);
                if (phiIt != R.phis.end()) {
                    predDef = phiIt->second.get();
                } else {
                    // Find the last store or call in the predecessor block.
                    auto& ps = blockLastStore[pred];
                    auto pc = blockLastCall.find(pred);
                    if (pc != blockLastCall.end() && pc->second) {
                        auto aIt = R.accesses.find(pc->second);
                        if (aIt != R.accesses.end()) predDef = aIt->second.get();
                    }
                    // Check stores (find the last one in program order).
                    for (auto* i = pred->last(); i; i = i->prev()) {
                        if (auto* st = dynamic_cast<StoreInst*>(i)) {
                            auto aIt = R.accesses.find(st);
                            if (aIt != R.accesses.end()) {
                                predDef = aIt->second.get();
                                break;
                            }
                        }
                    }
                }

                if (predDef) {
                    mp->incomingDefs.push_back(predDef);
                }
            }

            R.phis[bb.get()] = std::move(mp);
        }
    }

    // Pass 3: Connect loads in blocks with MemoryPhis to the phi.
    for (auto& bb : f.blocks()) {
        auto phiIt = R.phis.find(bb.get());
        if (phiIt == R.phis.end()) continue;

        MemoryAccess* phi = phiIt->second.get();

        for (auto* i = bb->first(); i; i = i->next()) {
            auto accIt = R.accesses.find(i);
            if (accIt == R.accesses.end()) continue;
            MemoryAccess* ma = accIt->second.get();

            // If this load doesn't have a defining access yet,
            // it should be clobbered by the MemoryPhi.
            if (ma->kind == MemoryAccess::Use && !ma->definingAccess) {
                ma->definingAccess = phi;
                phi->users.push_back(ma);

                // Update clobber map: if no intra-block clobber, use the phi.
                if (auto* ld2 = dynamic_cast<LoadInst*>(i)) {
                    if (!R.clobbers.count(ld2) || !R.clobbers[ld2]) {
                        if (!phi->incomingDefs.empty()) {
                            for (auto& [inst, acc] : R.accesses) {
                                if (acc.get() == phi->incomingDefs[0]) {
                                    R.clobbers[ld2] = inst;
                                    break;
                                }
                            }
                        }
                    }
                }
            }
        }
    }

    return R;
}

} } // namespace sycc::mir
