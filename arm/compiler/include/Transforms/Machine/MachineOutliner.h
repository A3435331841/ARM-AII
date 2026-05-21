#pragma once

#include "LIR/MachineFunction.h"

namespace sycc { namespace lir {

class MachineOutliner {
public:
    bool run(LFunction&) const { return false; }
};

} } // namespace sycc::lir
