#pragma once

#include "LIR/MachineModule.h"
#include "MIR/MIR.h"
#include <memory>

namespace sycc { namespace aarch64 {

class AArch64ISelPattern {
public:
    std::unique_ptr<lir::LModule> select(mir::Module& module) const;
    bool isMulAddCandidate(const mir::Instruction& inst) const;
};

} } // namespace sycc::aarch64
