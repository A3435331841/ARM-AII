#pragma once

#include "LIR/LiveInterval.h"
#include "LIR/MachineFunction.h"
#include <vector>

namespace sycc { namespace codegen {

// ==========================================================================
// SplitKit — live range splitting support for greedy register allocation.
// Splits a live interval at a given instruction position, creating a new
// vreg for the second half and inserting spill/reload at the boundary.
// ==========================================================================
class SplitKit {
public:
    struct SplitResult {
        lir::LiveInterval before;
        lir::LiveInterval after;
        int newVReg = -1; // newly created vreg for the "after" half
    };

    // Split `vreg` at position `splitPos` (index into linear instruction order).
    // The value is live up to (and including) splitPos in the first half,
    // and from splitPos+1 onward in the second half.
    SplitResult split(lir::LFunction& func, int vreg, int splitPos,
                      const std::vector<int>& vregStarts,
                      const std::vector<int>& vregEnds) const;

    // Compute a good split position for an interval that couldn't get a register.
    // Returns a position in the linear order.
    int findSplitPoint(int vregStart, int vregEnd,
                       const std::vector<int>& usePositions) const;
};

} } // namespace sycc::codegen
