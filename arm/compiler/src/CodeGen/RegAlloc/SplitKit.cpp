#include "CodeGen/RegAlloc/SplitKit.h"
#include <algorithm>

namespace sycc { namespace codegen {

SplitKit::SplitResult SplitKit::split(lir::LFunction& func, int vreg, int splitPos,
                                       const std::vector<int>& vregStarts,
                                       const std::vector<int>& vregEnds) const {
    SplitResult result;
    if (vreg < 0 || vreg >= static_cast<int>(vregStarts.size()) ||
        vreg >= static_cast<int>(vregEnds.size()))
        return result;

    int start = vregStarts[vreg];
    int end   = vregEnds[vreg];
    if (splitPos < start || splitPos >= end)
        return result;

    lir::LRegClass cls = (vreg < static_cast<int>(func.vregClass.size()))
                             ? func.vregClass[vreg]
                             : lir::LRegClass::GPR32;
    lir::LReg newVReg = func.makeVReg(cls);

    result.before.start = start;
    result.before.end   = splitPos;
    result.after.start  = splitPos + 1;
    result.after.end    = end;
    result.newVReg      = newVReg.id;
    return result;
}

int SplitKit::findSplitPoint(int vregStart, int vregEnd,
                              const std::vector<int>& usePositions) const {
    if (usePositions.empty()) return (vregStart + vregEnd) / 2;

    // Split at the gap with the largest distance between consecutive uses.
    // This minimizes the number of reloads.
    int bestPos = (vregStart + vregEnd) / 2;
    int maxGap  = 0;
    int prev    = vregStart;
    for (int pos : usePositions) {
        if (pos < vregStart || pos > vregEnd) continue;
        int gap = pos - prev;
        if (gap > maxGap) {
            maxGap  = gap;
            bestPos = prev + gap / 2;
        }
        prev = pos;
    }
    return bestPos;
}

} } // namespace sycc::codegen
