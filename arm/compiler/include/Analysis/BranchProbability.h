#pragma once

#include "MIR/MIR.h"
#include "PassManager/AnalysisManager.h"
#include <unordered_map>

namespace sycc { namespace mir {

class BranchProbability {
public:
    void setEdgeProbability(BasicBlock* from, BasicBlock* to, double probability) {
        probs_[from][to] = probability;
    }

    double getEdgeProbability(BasicBlock* from, BasicBlock* to) const;

private:
    std::unordered_map<BasicBlock*, std::unordered_map<BasicBlock*, double>> probs_;
};

class BranchProbabilityAnalysis : public FunctionAnalysis<BranchProbabilityAnalysis, BranchProbability> {
public:
    BranchProbability runImpl(Function& f, AnalysisManager& am);
};

} } // namespace sycc::mir
