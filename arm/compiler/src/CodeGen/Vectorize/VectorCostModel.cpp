#include "CodeGen/Vectorize/VectorCostModel.h"

namespace sycc { namespace codegen {

unsigned VectorCostModel::chooseTileSizeForMatMul(unsigned elemSize) const {
    if (elemSize == 0) return 1;
    unsigned budget = (subtarget_.getL1DCacheSize() * 3) / 4;
    unsigned candidate = 32;
    while (candidate > 4) {
        unsigned footprint = candidate * candidate * elemSize * 3;
        if (footprint <= budget) return candidate;
        candidate /= 2;
    }
    return 4;
}

unsigned VectorCostModel::chooseUnrollFactor() const {
    return subtarget_.hasNEON() ? 4u : 2u;
}

} } // namespace sycc::codegen
