#pragma once

#include "LIR/MachineOperand.h"
#include <string>
#include <vector>

namespace sycc { namespace mir {
class Instruction;
} }

namespace sycc { namespace lir {

struct LInst {
    LOp op;
    std::vector<LReg> defs;
    std::vector<LOperand> uses;
    std::string comment;
    mir::Instruction* src = nullptr;
};

} } // namespace sycc::lir
