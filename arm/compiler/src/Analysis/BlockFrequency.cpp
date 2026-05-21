#include "Analysis/BlockFrequency.h"

#include "Analysis/BranchProbability.h"

namespace sycc { namespace mir {

unsigned BlockFrequency::estimate(const BasicBlock* block) const {
    auto it = freq_.find(const_cast<BasicBlock*>(block));
    return it == freq_.end() ? 0u : it->second;
}

BlockFrequency BlockFrequencyAnalysis::runImpl(Function& f, AnalysisManager& am) {
    BlockFrequency result;
    auto* bp = am.getFunctionResult<BranchProbabilityAnalysis>(f);
    if (!f.entry()) return result;
    result.setFrequency(f.entry(), 1024);
    bool changed = true;
    int rounds = 0;
    while (changed && rounds++ < 8) {
        changed = false;
        for (auto& block : f.blocks()) {
            if (block.get() == f.entry()) continue;
            double total = 0.0;
            for (auto* pred : block->predecessors()) {
                total += result.estimate(pred) * (bp ? bp->getEdgeProbability(pred, block.get()) : 0.0);
            }
            unsigned next = static_cast<unsigned>(total);
            if (next != result.estimate(block.get())) {
                result.setFrequency(block.get(), next);
                changed = true;
            }
        }
    }
    return result;
}

} } // namespace sycc::mir
