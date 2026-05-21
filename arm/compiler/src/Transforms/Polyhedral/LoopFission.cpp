#include "Transforms/Polyhedral/LoopFission.h"
#include "Analysis/LoopInfo.h"
#include "MIR/IRBuilder.h"
#include <unordered_map>
#include <unordered_set>

namespace sycc { namespace mir {

std::vector<std::vector<Instruction*>> LoopFission::partition(const Loop* loop) const {
    std::vector<std::vector<Instruction*>> groups;
    if (!loop || loop->blocks.empty()) return groups;

    BasicBlock* body = nullptr;
    for (auto* bb : loop->blocks) {
        if (bb != loop->header) { body = bb; break; }
    }
    if (!body) return groups;

    // Partition by accessed global variable.
    std::unordered_map<GlobalVariable*, int> globalToGroup;

    for (auto* i = body->first(); i; i = i->next()) {
        if (i->isTerminator()) continue;
        if (dynamic_cast<PhiInst*>(i)) continue;

        GlobalVariable* gv = nullptr;
        if (auto* st = dynamic_cast<StoreInst*>(i)) {
            if (auto* gep = dynamic_cast<GEPInst*>(st->pointer()))
                gv = dynamic_cast<GlobalVariable*>(gep->base());
        } else if (auto* ld = dynamic_cast<LoadInst*>(i)) {
            if (auto* gep = dynamic_cast<GEPInst*>(ld->pointer()))
                gv = dynamic_cast<GlobalVariable*>(gep->base());
        }

        if (gv) {
            auto it = globalToGroup.find(gv);
            if (it == globalToGroup.end()) {
                int gid = static_cast<int>(groups.size());
                groups.push_back({});
                globalToGroup[gv] = gid;
                groups[gid].push_back(i);
            } else {
                groups[it->second].push_back(i);
            }
        } else {
            if (groups.empty()) groups.push_back({});
            groups.back().push_back(i);
        }
    }

    return groups;
}

bool LoopFission::apply(Loop* loop, Function& func) {
    if (!loop || !loop->isCanonical()) return false;
    if (loop->indVars.empty()) return false;

    auto parts = partition(loop);
    if (parts.size() <= 1) return false;

    BasicBlock* body = nullptr;
    for (auto* bb : loop->blocks) {
        if (bb != loop->header) { body = bb; break; }
    }
    if (!body) return false;

    auto* origPhi = dynamic_cast<PhiInst*>(loop->indVars[0].phi);
    if (!origPhi) return false;

    // Get the bound from the original comparison.
    auto* cb = dynamic_cast<CondBrInst*>(loop->header->terminator());
    if (!cb) return false;
    auto* cmp = dynamic_cast<Instruction*>(cb->condition());
    Value* loopBound = cmp ? cmp->operand(1) : ConstInt::get(loop->tripCount);

    // Create new loops for each additional partition group.
    BasicBlock* prevExit = loop->exits.empty() ? nullptr : loop->exits[0];

    for (size_t g = 1; g < parts.size(); g++) {
        auto* newHeader = func.createBlock("fission.h" + std::to_string(g));
        auto* newBody = func.createBlock("fission.b" + std::to_string(g));
        auto* newExit = func.createBlock("fission.e" + std::to_string(g));

        // Wire previous exit to newHeader.
        if (prevExit) {
            // Replace branches from loop blocks to prevExit with branches to newHeader.
            for (auto* bb : loop->blocks) {
                auto* term = bb->terminator();
                if (!term) continue;
                if (auto* cbr2 = dynamic_cast<CondBrInst*>(term)) {
                    if (cbr2->trueDest() == prevExit) cbr2->setTrueDest(newHeader);
                    if (cbr2->falseDest() == prevExit) cbr2->setFalseDest(newHeader);
                }
            }
        }

        // newHeader: phi for IV, compare, condbr.
        auto* newPhi = new PhiInst(Type::getI32());
        func.trackInst(newPhi);
        newHeader->append(newPhi);
        newPhi->addIncoming(ConstInt::get(0), prevExit ? prevExit : loop->header);

        IRBuilder hb(newHeader);
        auto* newCmp = hb.createICmp(Op::ICmpSlt, newPhi, loopBound);
        hb.createCondBr(newCmp, newBody, newExit);

        // newBody: clone instructions from this partition group.
        std::unordered_map<Value*, Value*> vmap;
        vmap[origPhi] = newPhi;

        for (auto* inst : parts[g]) {
            Instruction* cloned = nullptr;
            if (auto* ld = dynamic_cast<LoadInst*>(inst)) {
                auto* ptr = vmap.count(ld->pointer()) ? vmap[ld->pointer()] : ld->pointer();
                cloned = new LoadInst(ld->type(), ptr);
            } else if (auto* st = dynamic_cast<StoreInst*>(inst)) {
                auto* val = vmap.count(st->value()) ? vmap[st->value()] : st->value();
                auto* ptr = vmap.count(st->pointer()) ? vmap[st->pointer()] : st->pointer();
                cloned = new StoreInst(val, ptr);
            } else if (auto* gep = dynamic_cast<GEPInst*>(inst)) {
                auto* base = vmap.count(gep->base()) ? vmap[gep->base()] : gep->base();
                auto* ng = new GEPInst(gep->sourceType(), base);
                for (unsigned k = 0; k < gep->numIndices(); k++) {
                    auto* idx = gep->index(k);
                    ng->addIndex(vmap.count(idx) ? vmap[idx] : idx);
                }
                cloned = ng;
            } else if (inst->numOperands() == 2) {
                auto* op0 = vmap.count(inst->operand(0)) ? vmap[inst->operand(0)] : inst->operand(0);
                auto* op1 = vmap.count(inst->operand(1)) ? vmap[inst->operand(1)] : inst->operand(1);
                cloned = new GenericInst(inst->op(), inst->type(), op0, op1);
            } else if (inst->numOperands() == 1) {
                auto* op0 = vmap.count(inst->operand(0)) ? vmap[inst->operand(0)] : inst->operand(0);
                cloned = new GenericInst(inst->op(), inst->type(), op0);
            }
            if (cloned) {
                func.trackInst(cloned);
                vmap[inst] = cloned;
                newBody->append(cloned);
            }
        }

        // Increment IV and loop back.
        IRBuilder bb2(newBody);
        auto* next = bb2.createAdd(newPhi, ConstInt::get(1));
        newPhi->addIncoming(next, newBody);
        bb2.createBr(newHeader);

        prevExit = newExit;
    }

    return true;
}

} } // namespace sycc::mir
