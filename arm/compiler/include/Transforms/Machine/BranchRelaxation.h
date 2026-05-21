#pragma once

#include "LIR/MachineFunction.h"

namespace sycc { namespace lir {

class BranchRelaxation {
public:
    bool run(LFunction&) const { return false; }
};

} } // namespace sycc::lir
