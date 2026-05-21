#pragma once

#include "LIR/MachineModule.h"

namespace sycc { namespace codegen {

class RegAllocBase {
public:
    virtual ~RegAllocBase() = default;
    virtual void run(lir::LModule& module) const = 0;
};

} } // namespace sycc::codegen
