#include "Analysis/CostModel.h"

namespace sycc { namespace mir {

int CostModel::instructionCost(const Instruction& inst) const {
    auto it = costs_.find(&inst);
    if (it != costs_.end()) return it->second;
    switch (inst.op()) {
        case Op::Load:
        case Op::Store:
            return 4;
        case Op::Mul:
        case Op::FMul:
            return 4;
        case Op::SDiv:
        case Op::SRem:
            return 12;
        case Op::FDiv:
            return 14;
        default:
            return 1;
    }
}

CostModel CostModelAnalysis::runImpl(Function& f, AnalysisManager&) {
    CostModel result;
    for (auto& block : f.blocks()) {
        for (auto* inst = block->first(); inst; inst = inst->next()) {
            result.setInstructionCost(inst, result.instructionCost(*inst));
        }
    }
    return result;
}

} } // namespace sycc::mir
