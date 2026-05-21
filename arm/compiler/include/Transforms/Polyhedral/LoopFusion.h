#pragma once

#include "Analysis/LoopInfo.h"
#include "MIR/MIR.h"
#include "Transforms/Passes.h"

namespace sycc { namespace mir {

// ==========================================================================
// LoopFusion — polyhedral loop fusion. Merges two adjacent loops with
// compatible iteration domains and no fusion-preventing dependences.
// ==========================================================================
class LoopFusion {
public:
    // Attempt to fuse `first` and `second` (consecutive sibling loops).
    // Returns true if fusion was performed.
    bool apply(Loop* first, Loop* second, Function& func);

    // Check fusion legality: same trip counts, no backward dependences
    // between the two loop bodies.
    bool canFuse(Loop* first, Loop* second) const;
};

} } // namespace sycc::mir
