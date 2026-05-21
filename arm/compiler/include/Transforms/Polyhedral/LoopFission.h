#pragma once

#include "Analysis/LoopInfo.h"
#include "MIR/MIR.h"
#include "Transforms/Passes.h"

namespace sycc { namespace mir {

// ==========================================================================
// LoopFission — loop distribution. Splits a single loop body into multiple
// loops, one per independent statement group. Increases parallelism and
// reduces register pressure.
// ==========================================================================
class LoopFission {
public:
    // Split `loop` into independent sub-loops based on dependence partitioning.
    // Returns true if fission was performed.
    bool apply(Loop* loop, Function& func);

    // Partition the loop body into independent statement groups.
    std::vector<std::vector<Instruction*>> partition(const Loop* loop) const;
};

} } // namespace sycc::mir
