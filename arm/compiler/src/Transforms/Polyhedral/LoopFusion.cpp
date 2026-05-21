#include "Transforms/Polyhedral/LoopFusion.h"
#include "Analysis/LoopInfo.h"

namespace sycc { namespace mir {

bool LoopFusion::canFuse(Loop* first, Loop* second) const {
    if (!first || !second) return false;
    if (!first->isCanonical() || !second->isCanonical()) return false;
    if (first->tripCount != second->tripCount) return false;
    if (first->tripCount <= 0) return false;
    if (first->parent != second->parent) return false;
    // Check: first's exit leads to second's preheader.
    if (first->exits.empty() || !second->preheader) return false;
    for (auto* exit : first->exits) {
        if (exit == second->preheader) return true;
        for (auto* succ : exit->successors())
            if (succ == second->preheader) return true;
    }
    return false;
}

bool LoopFusion::apply(Loop* first, Loop* second, Function& func) {
    if (!canFuse(first, second)) return false;

    // Find body blocks.
    BasicBlock* firstBody = nullptr;
    for (auto* bb : first->blocks)
        if (bb != first->header) { firstBody = bb; break; }
    BasicBlock* secondBody = nullptr;
    for (auto* bb : second->blocks)
        if (bb != second->header) { secondBody = bb; break; }
    if (!firstBody || !secondBody) return false;

    auto* firstPhi = first->indVars.empty() ? nullptr :
                     dynamic_cast<PhiInst*>(first->indVars[0].phi);
    auto* secondPhi = second->indVars.empty() ? nullptr :
                      dynamic_cast<PhiInst*>(second->indVars[0].phi);
    if (!firstPhi || !secondPhi) return false;

    // Clone second's body instructions into first's body, replacing second's IV.
    auto* firstTerm = firstBody->terminator();
    std::unordered_map<Value*, Value*> vmap;
    vmap[secondPhi] = firstPhi;

    for (auto* i = secondBody->first(); i; i = i->next()) {
        if (i->isTerminator()) continue;
        Instruction* cloned = nullptr;
        if (auto* ld = dynamic_cast<LoadInst*>(i)) {
            auto* ptr = vmap.count(ld->pointer()) ? vmap[ld->pointer()] : ld->pointer();
            cloned = new LoadInst(ld->type(), ptr);
        } else if (auto* st = dynamic_cast<StoreInst*>(i)) {
            auto* val = vmap.count(st->value()) ? vmap[st->value()] : st->value();
            auto* ptr = vmap.count(st->pointer()) ? vmap[st->pointer()] : st->pointer();
            cloned = new StoreInst(val, ptr);
        } else if (auto* gep = dynamic_cast<GEPInst*>(i)) {
            auto* base = vmap.count(gep->base()) ? vmap[gep->base()] : gep->base();
            auto* ng = new GEPInst(gep->sourceType(), base);
            for (unsigned k = 0; k < gep->numIndices(); k++) {
                auto* idx = gep->index(k);
                ng->addIndex(vmap.count(idx) ? vmap[idx] : idx);
            }
            cloned = ng;
        } else if (i->numOperands() == 2) {
            auto* op0 = vmap.count(i->operand(0)) ? vmap[i->operand(0)] : i->operand(0);
            auto* op1 = vmap.count(i->operand(1)) ? vmap[i->operand(1)] : i->operand(1);
            cloned = new GenericInst(i->op(), i->type(), op0, op1);
        } else if (i->numOperands() == 1) {
            auto* op0 = vmap.count(i->operand(0)) ? vmap[i->operand(0)] : i->operand(0);
            cloned = new GenericInst(i->op(), i->type(), op0);
        }
        if (cloned) {
            func.trackInst(cloned);
            vmap[i] = cloned;
            firstBody->insertBefore(firstTerm, cloned);
        }
    }

    // Redirect first's exit to second's exit.
    for (auto* exitBB : first->exits) {
        for (auto* loopBB : first->blocks) {
            auto* term = loopBB->terminator();
            if (!term) continue;
            if (auto* cbr = dynamic_cast<CondBrInst*>(term)) {
                if (cbr->trueDest() == exitBB && !second->exits.empty())
                    cbr->setTrueDest(second->exits[0]);
                if (cbr->falseDest() == exitBB && !second->exits.empty())
                    cbr->setFalseDest(second->exits[0]);
            }
        }
    }

    return true;
}

} } // namespace sycc::mir
