#pragma once

#include "Analysis/LoopInfo.h"
#include "MIR/MIR.h"
#include "Transforms/Polyhedral/PolyhedralModel.h"

namespace sycc { namespace mir {

// ==========================================================================
// PolyhedralCodeGeneration — lowers a PolyhedralModel (with schedule,
// tiling decisions, and access maps) into affine loop IR.
//
// Generates:
//   for i = 0..N step tile
//     for j = 0..M step tile
//       for ii = i..min(i+tile,N)
//         for jj = j..min(j+tile,M)
//           ... body (from original ScopStmts)
// ==========================================================================
class PolyhedralCodeGeneration {
public:
    // Lower the loop nest described by `model` into IR in `func`.
    // Returns true on success.
    bool lowerLoop(Loop* root, const PolyhedralModel& model, Function& func) const;

    // Stub overload (backward compat).
    bool lowerLoop(Loop*) const { return true; }

    bool canLower(const PolyhedralModel& model) const {
        return !model.scop().empty() && model.tileSize() > 1 && model.loops().size() >= 2;
    }

    // Generate tiled loop structure for a given nest depth and tile size.
    struct TileGen {
        Value* outerIV;  // tile-level IV
        Value* innerIV;  // point-level IV
        BasicBlock* outerHeader;
        BasicBlock* innerHeader;
    };
    std::vector<TileGen> buildTiledLoops(Function& func, unsigned depth,
                                         int tileSize, int tripCount) const;
};

} } // namespace sycc::mir
