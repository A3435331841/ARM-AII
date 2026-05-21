#pragma once

#include "LIR/MachineFunction.h"
#include "LIR/MachineModule.h"
#include "MIR/MIR.h"

namespace sycc { namespace aarch64 {

class AArch64FrameLowering {
public:
    void emitPrologue(lir::LFunction& mf) const;
    void emitEpilogue(lir::LFunction& mf) const;
    void determineCalleeSaves(lir::LFunction& mf) const;
    void assignFrameObjectOffsets(lir::LFunction& mf) const;
    void run(lir::LModule& module, mir::Module& mirModule) const;
};

} } // namespace sycc::aarch64
