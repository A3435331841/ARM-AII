#include "Transforms/Passes.h"
#include "Analysis/LoopInfo.h"
#include "MIR/IRBuilder.h"
#include <unordered_map>
#include <vector>

namespace sycc { namespace mir {

namespace {

Value* remapValue(Value* v, const std::unordered_map<Value*, Value*>& vmap) {
    auto it = vmap.find(v);
    return it == vmap.end() ? v : it->second;
}

Instruction* cloneSimpleInst(Function& f, Instruction* i,
                             const std::unordered_map<Value*, Value*>& vmap) {
    Instruction* out = nullptr;
    if (i->numOperands() == 1) {
        out = new GenericInst(i->op(), i->type(), remapValue(i->operand(0), vmap));
    } else if (i->numOperands() == 2) {
        out = new GenericInst(i->op(), i->type(),
                              remapValue(i->operand(0), vmap),
                              remapValue(i->operand(1), vmap));
    }
    if (out) f.trackInst(out);
    return out;
}

} // namespace

// Loop Rotate: convert a top-tested while loop to a bottom-tested do-while.
//
// Before:
//   preheader: br header
//   header:    if (cond) goto body else exit
//   body:      ... ; br header
//
// After:
//   preheader: if (cond) goto rotated_body else exit
//   rotated_body: ... ;  if (cond) goto rotated_body else exit
//
// Benefits: allows LICM to hoist the initial cond check, reduces back-edge
// latency on loop-carried values.
//
// Conservative v6: we only rotate when
//   1. Header has exactly 2 instructions: (a) cmp + (b) condbr
//   2. Header has only a single predecessor besides the latch (the preheader)
//   3. No phi nodes in header (or we'd need careful remapping)
//
// These conditions are rarely met in our HIR-lowered loops, so rotation fires
// infrequently. Full implementation would clone the cond into preheader.

class LoopRotateReal : public FunctionPassBase {
public:
    const char* name() const override { return "LoopRotate"; }
    PreservedAnalyses runOnFunction(Function& f, AnalysisManager& am) override {
        auto* li = am.getFunctionResult<LoopInfoAnalysis>(f);
        if (!li) return PreservedAnalyses::all();
        bool any = false;
        for (auto& up : li->loops) {
            if (tryRotate(f, up.get())) any = true;
        }
        return any ? PreservedAnalyses::none() : PreservedAnalyses::all();
    }
private:
    bool tryRotate(Function& f, Loop* L) {
        if (!L->preheader) return false;
        if (L->blocks.size() != 2) return false;
        if (L->latches.size() != 1) return false;

        BasicBlock* H = L->header;
        BasicBlock* B = L->latches[0];
        if (B == H) return false;

        auto* term = dynamic_cast<CondBrInst*>(H->terminator());
        if (!term) return false;
        auto* latchTerm = dynamic_cast<BrInst*>(B->terminator());
        if (!latchTerm || latchTerm->dest() != H) return false;

        BasicBlock* exitBB = nullptr;
        if (L->blocks.count(term->trueDest()) && !L->blocks.count(term->falseDest())) {
            if (term->trueDest() != B) return false;
            exitBB = term->falseDest();
        } else if (L->blocks.count(term->falseDest()) && !L->blocks.count(term->trueDest())) {
            if (term->falseDest() != B) return false;
            exitBB = term->trueDest();
        } else {
            return false;
        }

        std::vector<PhiInst*> headerPhis;
        std::unordered_map<Value*, Value*> initMap;
        std::unordered_map<Value*, Value*> backMap;
        for (auto* i = H->first(); i; i = i->next()) {
            auto* phi = dynamic_cast<PhiInst*>(i);
            if (!phi) break;
            if (phi->numIncoming() != 2) return false;
            Value* init = nullptr;
            Value* back = nullptr;
            for (unsigned k = 0; k < phi->numIncoming(); k++) {
                if (phi->incomingBlock(k) == L->preheader) init = phi->incomingValue(k);
                else if (phi->incomingBlock(k) == B) back = phi->incomingValue(k);
            }
            if (!init || !back) return false;
            headerPhis.push_back(phi);
            initMap[phi] = init;
            backMap[phi] = back;
        }

        auto* condInst = dynamic_cast<Instruction*>(term->condition());
        if (condInst && condInst->parent() != H) return false;
        for (auto* i = H->first(); i; i = i->next()) {
            if (i == term) break;
            if (dynamic_cast<PhiInst*>(i)) continue;
            if (i != condInst) return false;
        }

        Instruction* bodyFirst = B->first();
        std::unordered_map<Value*, Value*> bodyPhiMap;
        std::vector<PhiInst*> bodyPhis;
        for (auto* oldPhi : headerPhis) {
            for (auto* u : oldPhi->users()) {
                auto* ui = dynamic_cast<Instruction*>(u);
                if (!ui || !ui->parent()) continue;
                if (!L->blocks.count(ui->parent())) return false;
            }
            auto* newPhi = new PhiInst(oldPhi->type());
            f.trackInst(newPhi);
            if (bodyFirst) B->insertBefore(bodyFirst, newPhi);
            else B->append(newPhi);
            newPhi->addIncoming(initMap[oldPhi], L->preheader);
            newPhi->addIncoming(backMap[oldPhi], B);
            bodyPhis.push_back(newPhi);
            bodyPhiMap[oldPhi] = newPhi;
        }

        Value* initCond = nullptr;
        Value* backCond = nullptr;
        if (condInst) {
            auto* initClone = cloneSimpleInst(f, condInst, initMap);
            auto* backClone = cloneSimpleInst(f, condInst, backMap);
            if (!initClone || !backClone) return false;
            L->preheader->insertBefore(L->preheader->terminator(), initClone);
            B->insertBefore(B->terminator(), backClone);
            initCond = initClone;
            backCond = backClone;
            initMap[condInst] = initClone;
            backMap[condInst] = backClone;
        } else {
            initCond = remapValue(term->condition(), initMap);
            backCond = remapValue(term->condition(), backMap);
        }

        for (auto* i = exitBB->first(); i; i = i->next()) {
            auto* phi = dynamic_cast<PhiInst*>(i);
            if (!phi) break;
            for (unsigned k = 0; k < phi->numIncoming(); k++) {
                if (phi->incomingBlock(k) != H) continue;
                Value* oldVal = phi->incomingValue(k);
                phi->removeIncoming(k);
                phi->addIncoming(remapValue(oldVal, initMap), L->preheader);
                phi->addIncoming(remapValue(oldVal, backMap), B);
                break;
            }
        }

        auto* preTerm = L->preheader->terminator();
        L->preheader->removeInst(preTerm);
        auto* preBr = new CondBrInst(initCond, B, exitBB);
        f.trackInst(preBr);
        L->preheader->append(preBr);

        B->removeInst(latchTerm);
        auto* backBr = new CondBrInst(backCond, B, exitBB);
        f.trackInst(backBr);
        B->append(backBr);

        for (auto& it : bodyPhiMap) {
            Value* oldPhi = it.first;
            Value* newPhi = it.second;
            auto users = oldPhi->users();
            for (auto* u : users) {
                if (u == newPhi) continue;
                for (unsigned k = 0; k < u->numOperands(); k++) {
                    if (u->operand(k) == oldPhi) u->setOperand(k, newPhi);
                }
            }
        }

        while (auto* i = H->first()) H->removeInst(i);
        return true;
    }
};
FunctionPassBase* createLoopRotateReal() { return new LoopRotateReal(); }

} }
