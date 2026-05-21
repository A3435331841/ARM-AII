#pragma once

#include "LIR/MachineInstr.h"
#include <string>
#include <vector>

namespace sycc { namespace mir {
class BasicBlock;
} }

namespace sycc { namespace lir {

struct LBlock {
    std::string label;
    std::vector<LInst> insts;
    std::vector<LBlock*> succs;
    mir::BasicBlock* srcBB = nullptr;
};

} } // namespace sycc::lir
