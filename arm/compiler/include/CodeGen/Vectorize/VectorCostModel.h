#pragma once

#include "Target/AArch64/AArch64Subtarget.h"

namespace sycc { namespace codegen {

class VectorCostModel {
public:
    explicit VectorCostModel(const aarch64::AArch64Subtarget& subtarget) : subtarget_(subtarget) {}

    unsigned chooseTileSizeForMatMul(unsigned elemSize) const;
    unsigned chooseUnrollFactor() const;
    unsigned vectorWidthI32() const { return subtarget_.getVectorWidthI32(); }
    unsigned vectorWidthF32() const { return subtarget_.getVectorWidthF32(); }

private:
    const aarch64::AArch64Subtarget& subtarget_;
};

} } // namespace sycc::codegen
