#pragma once

#include "LIR/MachineFunction.h"

namespace sycc { namespace lir {

class MachineLICM {
public:
    bool run(LFunction&) const { return false; }
};

} } // namespace sycc::lir
