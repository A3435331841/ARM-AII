#include "Analysis/BranchProbability.h"

#include "Analysis/LoopInfo.h"

namespace sycc { namespace mir {

double BranchProbability::getEdgeProbability(BasicBlock* from, BasicBlock* to) const {
    auto fit = probs_.find(from);
    if (fit == probs_.end()) return 0.0;
    auto tit = fit->second.find(to);
    return tit == fit->second.end() ? 0.0 : tit->second;
}

BranchProbability BranchProbabilityAnalysis::runImpl(Function& f, AnalysisManager& am) {
    BranchProbability result;
    auto* loopInfo = am.getFunctionResult<LoopInfoAnalysis>(f);
    for (auto& block : f.blocks()) {
        auto succs = block->successors();
        if (succs.empty()) continue;
        if (succs.size() == 1) {
            result.setEdgeProbability(block.get(), succs[0], 1.0);
            continue;
        }
        double probs[2] = {0.5, 0.5};
        if (loopInfo) {
            auto lhs = loopInfo->blockToLoop[succs[0]];
            auto rhs = loopInfo->blockToLoop[succs[1]];
            int ld = lhs ? lhs->depth : -1;
            int rd = rhs ? rhs->depth : -1;
            if (ld != rd) {
                probs[0] = ld > rd ? 0.9 : 0.1;
                probs[1] = 1.0 - probs[0];
            }
        }
        result.setEdgeProbability(block.get(), succs[0], probs[0]);
        result.setEdgeProbability(block.get(), succs[1], probs[1]);
    }
    return result;
}

} } // namespace sycc::mir
