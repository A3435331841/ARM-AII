#pragma once

#include "MIR/MIR.h"
#include "PassManager/AnalysisManager.h"
#include <unordered_map>

namespace sycc { namespace mir {

class CostModel {
public:
    void setInstructionCost(const Instruction* inst, int cost) { costs_[inst] = cost; }
    int instructionCost(const Instruction& inst) const;

private:
    std::unordered_map<const Instruction*, int> costs_;
};

class CostModelAnalysis : public FunctionAnalysis<CostModelAnalysis, CostModel> {
public:
    CostModel runImpl(Function& f, AnalysisManager& am);
};

} } // namespace sycc::mir
