#pragma once

#include "Analysis/LoopInfo.h"
#include "MIR/MIR.h"
#include "Transforms/Passes.h"

namespace sycc { namespace mir {

// ==========================================================================
// LoopInterchange — swap two adjacent perfectly-nested loops.
//
// Transforms:  for i { for j { S(i,j) } }
//         →    for j { for i { S(i,j) } }
// ==========================================================================
class LoopInterchange {
public:
    // Swap `outer` and its immediate inner loop.
    // Returns true if the interchange was performed.
    bool apply(Loop* outer, Function& func);

    // Check if two adjacent loops can be interchanged.
    // Requires: perfect nesting, no loop-carried dependences on the
    // swapped dimensions (i.e., the interchange is legal).
    bool canInterchange(Loop* outer, Loop* inner) const;
};

} } // namespace sycc::mir
