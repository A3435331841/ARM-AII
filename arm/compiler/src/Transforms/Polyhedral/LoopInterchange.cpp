#include "Transforms/Polyhedral/LoopInterchange.h"
#include "Analysis/LoopInfo.h"

namespace sycc { namespace mir {

bool LoopInterchange::canInterchange(Loop* outer, Loop* inner) const {
    if (!outer || !inner) return false;
    if (!outer->isCanonical() || !inner->isCanonical()) return false;
    if (outer->children.size() != 1 || outer->children[0] != inner) return false;
    return true;
}

bool LoopInterchange::apply(Loop* outer, Function& func) {
    if (!outer || outer->children.empty()) return false;
    Loop* inner = outer->children[0];
    if (!canInterchange(outer, inner)) return false;

    // Get the phi nodes for both loops.
    auto* outerPhi = outer->indVars.empty() ? nullptr :
                     dynamic_cast<PhiInst*>(outer->indVars[0].phi);
    auto* innerPhi = inner->indVars.empty() ? nullptr :
                     dynamic_cast<PhiInst*>(inner->indVars[0].phi);
    if (!outerPhi || !innerPhi) return false;

    // Get the bounds from the conditional branches.
    auto* outerCB = dynamic_cast<CondBrInst*>(outer->header->terminator());
    auto* innerCB = dynamic_cast<CondBrInst*>(inner->header->terminator());
    if (!outerCB || !innerCB) return false;
    auto* outerCmp = dynamic_cast<Instruction*>(outerCB->condition());
    auto* innerCmp = dynamic_cast<Instruction*>(innerCB->condition());
    if (!outerCmp || !innerCmp) return false;
    if (outerCmp->op() != Op::ICmpSlt || innerCmp->op() != Op::ICmpSlt) return false;

    // Swap the trip counts: outer uses inner's bound, inner uses outer's bound.
    Value* outerBound = outerCmp->operand(1);
    Value* innerBound = innerCmp->operand(1);
    outerCmp->setOperand(1, innerBound);
    innerCmp->setOperand(1, outerBound);

    // Swap the init values (incoming from preheader).
    // Find preheader incoming indices.
    int outerPreIdx = -1, innerPreIdx = -1;
    for (unsigned k = 0; k < outerPhi->numIncoming(); k++)
        if (!outer->blocks.count(outerPhi->incomingBlock(k))) outerPreIdx = k;
    for (unsigned k = 0; k < innerPhi->numIncoming(); k++)
        if (!inner->blocks.count(innerPhi->incomingBlock(k))) innerPreIdx = k;
    if (outerPreIdx < 0 || innerPreIdx < 0) return false;

    // Swap the init values.
    Value* outerInit = outerPhi->incomingValue(outerPreIdx);
    Value* innerInit = innerPhi->incomingValue(innerPreIdx);
    outerPhi->setOperand(2 * outerPreIdx, innerInit);
    innerPhi->setOperand(2 * innerPreIdx, outerInit);

    return true;
}

} } // namespace sycc::mir
