#pragma once

#include <string>
#include <vector>
#include "MIR/MIR.h"

namespace sycc { namespace aarch64 {

class AArch64CallingConv {
public:
    // AAPCS64 integer argument registers (r0-r7)
    std::vector<std::string> integerArgRegs() const {
        return {"x0", "x1", "x2", "x3", "x4", "x5", "x6", "x7"};
    }

    // AAPCS64 float argument registers (v0-v7)
    std::vector<std::string> floatArgRegs() const {
        return {"s0", "s1", "s2", "s3", "s4", "s5", "s6", "s7"};
    }

    std::string integerReturnReg() const { return "x0"; }
    std::string floatReturnReg() const { return "s0"; }
    unsigned stackAlignment() const { return 16; }

    // --- Stack argument layout ---
    // Returns true if the argument must be passed on the stack.
    bool isStackArg(int argIndex, bool isFloat, int totalIntArgs, int totalFloatArgs) const {
        if (isFloat) {
            int floatIdx = argIndex; // simplified: caller tracks float count separately
            return floatIdx >= (int)floatArgRegs().size();
        } else {
            return argIndex >= (int)integerArgRegs().size();
        }
    }

    // Stack slot size for an argument (rounds up to 8 for alignment on stack).
    unsigned argStackSize(mir::Type* t) const {
        if (!t) return 8;
        if (t->isPtr()) return 8;
        if (t->isF32()) return 8;  // float on stack occupies 8 bytes per AAPCS64
        unsigned sz = static_cast<unsigned>(t->sizeBytes());
        return sz < 4 ? 4 : ((sz + 7) & ~7u);  // round up to 8
    }

    // --- HFA (Homogeneous Floating-point Aggregate) ---
    // Check if a type is a struct/array of homogeneous floats (up to 4 elements).
    // For SysY2022, this is arrays of up to 4 floats.
    bool isHFA(mir::Type* t, unsigned* count = nullptr) const {
        if (!t || !t->isArray()) return false;
        auto* elem = t->elem();
        if (!elem || !elem->isF32()) return false;
        unsigned n = static_cast<unsigned>(t->arrayLen());
        if (n < 1 || n > 4) return false;
        if (count) *count = n;
        return true;
    }

    // Number of parameter registers consumed by an HFA argument.
    unsigned hfaRegCount(mir::Type* t) const {
        unsigned c = 0;
        isHFA(t, &c);
        return c;
    }
};

} } // namespace sycc::aarch64
