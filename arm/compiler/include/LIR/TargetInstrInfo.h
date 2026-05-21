#pragma once

#include "LIR/MachineOperand.h"
#include <string>

namespace sycc { namespace lir {

class TargetInstrInfo {
public:
    std::string name(LOp op) const { return lopName(op); }
};

} } // namespace sycc::lir
