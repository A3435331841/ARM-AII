#pragma once

#include "LIR/MachineFunction.h"

namespace sycc { namespace codegen {

class PreRAScheduler {
public:
    bool run(lir::LFunction& function) const;

private:
    bool scheduleBlock(lir::LBlock& block) const;
};

} } // namespace sycc::codegen
