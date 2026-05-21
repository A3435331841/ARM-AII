#pragma once

#include "LIR/MachineFunction.h"
#include <vector>

namespace sycc { namespace codegen {

// ==========================================================================
// Spiller — inserts spill/reload LIR instructions for virtual registers
// assigned to stack slots. Uses scratch registers (x16/x17, s16/s17) as
// temporaries.
// ==========================================================================
class Spiller {
public:
    // Assign a spill slot index for a vreg (marks it for FrameLowering).
    int assignSlot(lir::LFunction& func, int vreg);

    // Insert STR after every def and LDR before every use of `vreg`.
    // `linearOrder` is the flattened instruction pointer sequence.
    // `vreg` must have an entry in func.spillSlotOffset.
    void insertSpillCode(lir::LFunction& func, int vreg,
                         const std::vector<lir::LInst*>& linearOrder) const;

private:
    lir::LReg scratchReg(lir::LRegClass cls, int idx = 0) const;
};

} } // namespace sycc::codegen
