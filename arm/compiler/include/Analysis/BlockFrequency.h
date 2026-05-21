#pragma once

#include "MIR/MIR.h"
#include "PassManager/AnalysisManager.h"
#include <unordered_map>

namespace sycc { namespace mir {

class BlockFrequency {
public:
    void setFrequency(BasicBlock* block, unsigned frequency) { freq_[block] = frequency; }
    unsigned estimate(const BasicBlock* block) const;

private:
    std::unordered_map<BasicBlock*, unsigned> freq_;
};

class BlockFrequencyAnalysis : public FunctionAnalysis<BlockFrequencyAnalysis, BlockFrequency> {
public:
    BlockFrequency runImpl(Function& f, AnalysisManager& am);
};

} } // namespace sycc::mir
