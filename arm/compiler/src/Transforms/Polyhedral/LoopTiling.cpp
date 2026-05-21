#include "Transforms/Polyhedral/LoopTiling.h"
#include "Analysis/LoopInfo.h"
#include "MIR/IRBuilder.h"

namespace sycc { namespace mir {

bool LoopTiling::canTile(const Loop* root) const {
    if (!root || !root->isCanonical()) return false;
    return true;
}

bool LoopTiling::apply(Loop* root, int tileSize, Function& func) {
    if (!canTile(root) || tileSize <= 1) return false;
    if (root->indVars.empty()) return false;

    // Get the bound from the conditional branch.
    auto* cb = dynamic_cast<CondBrInst*>(root->header->terminator());
    if (!cb) return false;
    auto* cmp = dynamic_cast<Instruction*>(cb->condition());
    if (!cmp || cmp->op() != Op::ICmpSlt || cmp->numOperands() != 2) return false;
    auto* boundConst = dynamic_cast<ConstInt*>(cmp->operand(1));
    if (!boundConst || boundConst->value() <= 0) return false;

    int N = boundConst->value();
    if (N <= tileSize) return false;

    auto* origPhi = dynamic_cast<PhiInst*>(root->indVars[0].phi);
    if (!origPhi || !root->preheader) return false;

    // Create tile loop blocks.
    auto* tileHeader = func.createBlock("tile.cond");
    auto* tileBody = func.createBlock("tile.body");
    auto* tileExit = func.createBlock("tile.end");

    // Create tile IV alloca in preheader.
    IRBuilder preb(root->preheader);
    auto* tileSlot = preb.createAlloca(Type::getI32());
    preb.createStore(ConstInt::get(0), tileSlot);

    // Redirect preheader to tileHeader (remove old terminator, add new branch).
    if (auto* oldBr = root->preheader->terminator())
        root->preheader->removeInst(oldBr);
    IRBuilder preb2(root->preheader);
    preb2.createBr(tileHeader);

    // tileHeader: load tileIV, compare with N.
    IRBuilder thb(tileHeader);
    auto* tileIV = thb.createLoad(Type::getI32(), tileSlot);
    auto* tileCmp = thb.createICmp(Op::ICmpSlt, tileIV, ConstInt::get(N));
    thb.createCondBr(tileCmp, tileBody, tileExit);

    // tileBody: set original IV to tileIV, branch to original header.
    // Modify the original phi's preheader incoming to come from tileBody.
    for (unsigned k = 0; k < origPhi->numIncoming(); k++) {
        if (!root->blocks.count(origPhi->incomingBlock(k))) {
            origPhi->setOperand(2 * k, tileIV);        // value
            origPhi->setOperand(2 * k + 1, tileBody);  // block
            break;
        }
    }
    IRBuilder tbb(tileBody);
    tbb.createBr(root->header);

    // Create tile latch block.
    auto* tileLatch = func.createBlock("tile.latch");
    IRBuilder tlb(tileLatch);
    auto* nextTileIV = tlb.createAdd(tileIV, ConstInt::get(tileSize));
    tlb.createStore(nextTileIV, tileSlot);
    tlb.createBr(tileHeader);

    // Redirect original loop's exit to tileLatch instead of the final exit.
    for (auto* exitBB : root->exits) {
        for (auto* loopBB : root->blocks) {
            auto* term = loopBB->terminator();
            if (!term) continue;
            if (auto* cbr = dynamic_cast<CondBrInst*>(term)) {
                if (cbr->trueDest() == exitBB) cbr->setTrueDest(tileLatch);
                if (cbr->falseDest() == exitBB) cbr->setFalseDest(tileLatch);
            }
        }
    }

    // tileExit: branch to original exit.
    IRBuilder teb(tileExit);
    if (!root->exits.empty())
        teb.createBr(root->exits[0]);

    return true;
}

} } // namespace sycc::mir
