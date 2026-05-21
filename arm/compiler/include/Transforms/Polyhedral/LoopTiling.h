#pragma once

#include "Analysis/LoopInfo.h"
#include "MIR/MIR.h"
#include "Transforms/Passes.h"

namespace sycc { namespace mir {

// ==========================================================================
// LoopTiling — generic loop tiling (strip-mining) for polyhedral nests.
//
// Given a perfectly nested loop nest, strip-mine each level by tileSize,
// interchanging the tile loops to the outside. This is a generalization of
// the matmul-specific tiling in PolyhedralTile.cpp.
// ==========================================================================
class LoopTiling {
public:
    // Tile each loop in the nest by `tileSize`.
    // Returns true if any tiling was applied.
    bool apply(Loop* root, int tileSize, Function& func);

    // Check if this loop nest can be tiled (perfect nest, canonical loops).
    bool canTile(const Loop* root) const;
};

} } // namespace sycc::mir
