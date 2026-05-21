#pragma once

#include "Analysis/LoopInfo.h"
#include "PassManager/AnalysisManager.h"
#include <vector>

namespace sycc { namespace mir {

class LoopNestAnalysis {
public:
    void import(const LoopInfoResult& loopInfo) {
        loops_ = loopInfo.preorder;
    }

    const std::vector<Loop*>& loops() const { return loops_; }

private:
    std::vector<Loop*> loops_;
};

class LoopNestAnalysisPass : public FunctionAnalysis<LoopNestAnalysisPass, LoopNestAnalysis> {
public:
    LoopNestAnalysis runImpl(Function& f, AnalysisManager& am);
};

} } // namespace sycc::mir
