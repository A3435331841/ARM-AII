#pragma once

#include "MIR/MIR.h"
#include "PassManager/AnalysisManager.h"
#include <cstdint>

namespace sycc { namespace mir {

// ==========================================================================
// AliasInfo — pointer alias analysis with offset+size tracking and
// SCEV-based range overlap detection.
// ==========================================================================
struct AliasInfo {
    enum AliasKind { MayAlias, NoAlias, MustAlias, PartialAlias };

    // Query alias between two pointer values.
    AliasKind query(Value* a, Value* b) const;

    // Query alias with known access sizes for range overlap detection.
    AliasKind queryWithSize(Value* a, int64_t sizeA, Value* b, int64_t sizeB) const;

    // Try to compute the base and constant offset of a pointer (GEP chain).
    struct DecomposedPtr {
        Value* base = nullptr;
        int64_t offset = 0;
        bool valid = false;
    };
    static DecomposedPtr decompose(Value* ptr);

    // Check if two decomposed pointers may alias based on offset+size.
    static AliasKind checkRangeOverlap(const DecomposedPtr& a, int64_t sizeA,
                                        const DecomposedPtr& b, int64_t sizeB);

private:
    AliasKind baseAlias(Value* a, Value* b) const;
};

inline AliasInfo::AliasKind AliasInfo::query(Value* a, Value* b) const {
    if (!a || !b) return MayAlias;
    if (a == b) return MustAlias;

    // Alloca vs. Alloca: different allocas never alias.
    if (dynamic_cast<AllocaInst*>(a) && dynamic_cast<AllocaInst*>(b) && a != b)
        return NoAlias;

    // Global vs. Global: different globals never alias.
    if (dynamic_cast<GlobalVariable*>(a) && dynamic_cast<GlobalVariable*>(b) && a != b)
        return NoAlias;

    // Unknown: conservative.
    return MayAlias;
}

inline AliasInfo::AliasKind AliasInfo::queryWithSize(
    Value* a, int64_t sizeA, Value* b, int64_t sizeB) const {
    AliasKind baseKind = query(a, b);
    if (baseKind == NoAlias || baseKind == MustAlias) return baseKind;

    auto decA = decompose(a);
    auto decB = decompose(b);
    if (decA.valid && decB.valid && decA.base == decB.base)
        return checkRangeOverlap(decA, sizeA, decB, sizeB);

    return MayAlias;
}

inline AliasInfo::DecomposedPtr AliasInfo::decompose(Value* ptr) {
    DecomposedPtr result;
    result.base = ptr;
    result.offset = 0;
    result.valid = true;

    // Walk through GEPInst chain to accumulate offset.
    while (true) {
        auto* gep = dynamic_cast<GEPInst*>(result.base);
        if (!gep) break;
        result.base = gep->base();
        // For constant indices, add size * index to offset.
        for (unsigned i = 0; i < gep->numIndices(); i++) {
            auto* ci = dynamic_cast<ConstInt*>(gep->index(i));
            if (ci)
                result.offset += static_cast<int64_t>(gep->sourceType()->sizeBytes()) * ci->value();
            else
                break; // non-constant index — stop decomposing
        }
    }
    return result;
}

inline AliasInfo::AliasKind AliasInfo::checkRangeOverlap(
    const DecomposedPtr& a, int64_t sizeA,
    const DecomposedPtr& b, int64_t sizeB) {
    if (!a.valid || !b.valid) return MayAlias;
    if (a.base != b.base) return MayAlias;

    int64_t aStart = a.offset;
    int64_t aEnd   = a.offset + sizeA;
    int64_t bStart = b.offset;
    int64_t bEnd   = b.offset + sizeB;

    if (aEnd <= bStart || bEnd <= aStart) return NoAlias;
    if (aStart == bStart && sizeA == sizeB) return MustAlias;
    return PartialAlias;
}

class AliasAnalysis : public FunctionAnalysis<AliasAnalysis, AliasInfo> {
public:
    AliasInfo runImpl(Function& f, AnalysisManager& am);
};

} } // namespace sycc::mir
