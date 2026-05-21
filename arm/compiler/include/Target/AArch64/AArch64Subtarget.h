#pragma once

#include <cstdint>

namespace sycc { namespace aarch64 {

class AArch64Subtarget {
public:
    enum CPUKind { CortexA53 };

    AArch64Subtarget();

    CPUKind cpuKind() const { return cpu_; }
    const char* cpuName() const { return cpuName_; }

    unsigned getL1DCacheSize() const { return l1dSize_; }
    unsigned getL1ICacheSize() const { return l1iSize_; }
    unsigned getL2CacheSize() const { return l2Size_; }
    unsigned getCacheLineSize() const { return cacheLineSize_; }

    bool hasNEON() const { return neon_; }
    bool hasFP32() const { return fp32_; }
    bool hasFP64() const { return fp64_; }

    unsigned getVectorWidthI32() const { return 4; }
    unsigned getVectorWidthF32() const { return 4; }

private:
    CPUKind cpu_ = CortexA53;
    const char* cpuName_ = "cortex-a53";
    unsigned l1dSize_ = 32 * 1024;
    unsigned l1iSize_ = 32 * 1024;
    unsigned l2Size_ = 1024 * 1024;
    unsigned cacheLineSize_ = 64;
    bool neon_ = true;
    bool fp32_ = true;
    bool fp64_ = true;
};

} } // namespace sycc::aarch64
