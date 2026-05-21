#pragma once

#include "LIR/MachineOperand.h"

namespace sycc { namespace lir {

class TargetRegisterInfo {
public:
    LRegClass regClass(const LReg& reg) const { return reg.cls; }
};

} } // namespace sycc::lir
