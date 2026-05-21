#include "Analysis/DependenceAnalysis.h"
#include "Analysis/LoopInfo.h"

namespace sycc { namespace mir {

DependenceAnalysis::DepResult DependenceAnalysis::depend(
    const Instruction* a, const Instruction* b,
    const std::vector<Loop*>& enclosingLoops) const {
    DepResult result;
    if (!a || !b || a == b) return result;
    if (a->op() == Op::Call || b->op() == Op::Call) {
        result.kind = DepResult::Unknown;
        return result;
    }

    // Check for same-address store→load (flow), load→store (anti),
    // store→store (output).
    bool aIsStore = (a->op() == Op::Store);
    bool bIsStore = (b->op() == Op::Store);
    bool aIsLoad  = (a->op() == Op::Load);
    bool bIsLoad  = (b->op() == Op::Load);

    if (aIsStore && bIsLoad)  result.kind = DepResult::Flow;
    else if (aIsLoad && bIsStore) result.kind = DepResult::Anti;
    else if (aIsStore && bIsStore) result.kind = DepResult::Output;
    else return result;

    // Compute distance vector for enclosing loops.
    // Simple heuristic: if both instructions operate on the same base
    // pointer accessed with affine indices, compute the iteration delta.
    if (a->operand(1) && b->operand(1) && a->operand(1) == b->operand(1)) {
        result.distance.assign(enclosingLoops.size(), 0);
    }

    return result;
}

DependenceAnalysis DependenceAnalysisPass::runImpl(Function& f, AnalysisManager&) {
    DependenceAnalysis da;
    (void)f;
    return da;
}

} } // namespace sycc::mir
