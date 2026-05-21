#include "Transforms/Passes.h"
#include <vector>

namespace sycc { namespace mir {

namespace {

bool isOnlyBrBlock(BasicBlock* bb, BasicBlock*& dest) {
    if (!bb) return false;
    auto* first = bb->first();
    auto* br = dynamic_cast<BrInst*>(first);
    if (!br || first->next()) return false;
    dest = br->dest();
    return true;
}

bool hasOnlyPreds(BasicBlock* bb, BasicBlock* a, BasicBlock* b) {
    auto preds = bb->predecessors();
    if (preds.size() != 2) return false;
    return ((preds[0] == a && preds[1] == b) || (preds[0] == b && preds[1] == a));
}

bool valueAvailableAt(Value* v, BasicBlock* bb) {
    auto* inst = dynamic_cast<Instruction*>(v);
    return !inst || inst->parent() == bb;
}

Value* incomingFor(PhiInst* phi, BasicBlock* pred) {
    for (unsigned idx = 0; idx < phi->numIncoming(); ++idx) {
        if (phi->incomingBlock(idx) == pred) return phi->incomingValue(idx);
    }
    return nullptr;
}

bool tryIfConvertDiamond(Function& f, BasicBlock* bb, CondBrInst* cb,
                         BasicBlock* emptySucc, BasicBlock* directSucc,
                         bool emptyIsTrue) {
    BasicBlock* merge = nullptr;
    if (!isOnlyBrBlock(emptySucc, merge) || merge != directSucc) return false;
    if (!hasOnlyPreds(merge, bb, emptySucc)) return false;
    auto emptyPreds = emptySucc->predecessors();
    if (emptyPreds.size() != 1 || emptyPreds[0] != bb) return false;

    std::vector<PhiInst*> phis;
    for (auto* inst = merge->first(); inst; inst = inst->next()) {
        auto* phi = dynamic_cast<PhiInst*>(inst);
        if (!phi) break;
        if (!phi->type()->isI32()) return false;
        Value* fromEmpty = incomingFor(phi, emptySucc);
        Value* fromDirect = incomingFor(phi, bb);
        if (!fromEmpty || !fromDirect) return false;
        if (!valueAvailableAt(fromEmpty, bb) || !valueAvailableAt(fromDirect, bb)) return false;
        phis.push_back(phi);
    }
    if (phis.empty()) return false;

    for (auto* phi : phis) {
        Value* fromEmpty = incomingFor(phi, emptySucc);
        Value* fromDirect = incomingFor(phi, bb);
        Value* trueVal = emptyIsTrue ? fromEmpty : fromDirect;
        Value* falseVal = emptyIsTrue ? fromDirect : fromEmpty;
        auto* sel = new SelectInst(phi->type(), cb->condition(), trueVal, falseVal);
        f.trackInst(sel);
        bb->insertBefore(cb, sel);
        phi->replaceAllUsesWith(sel);
        merge->removeInst(phi);
        phi->clearOperands();
    }

    bb->removeInst(cb);
    auto* br = new BrInst(merge);
    f.trackInst(br);
    bb->append(br);
    cb->clearOperands();
    return true;
}

} // namespace

// BranchFold: if both successors of a CondBr lead to the same block (with identical
// phi incomings), collapse to an unconditional Br.
class BranchFold : public FunctionPassBase {
public:
    const char* name() const override { return "BranchFold"; }
    PreservedAnalyses runOnFunction(Function& f, AnalysisManager&) override {
        bool any = false;
        for (auto& bb : f.blocks()) {
            auto* t = bb->terminator();
            if (!t || t->op() != Op::CondBr) continue;
            auto* cb = static_cast<CondBrInst*>(t);
            if (cb->trueDest() == cb->falseDest()) {
                auto* tgt = cb->trueDest();
                bb->removeInst(cb);
                auto* br = new BrInst(tgt);
                f.trackInst(br);
                bb->append(br);
                any = true;
                continue;
            }
            if (tryIfConvertDiamond(f, bb.get(), cb, cb->trueDest(), cb->falseDest(), true) ||
                tryIfConvertDiamond(f, bb.get(), cb, cb->falseDest(), cb->trueDest(), false)) {
                any = true;
            }
        }
        return any ? PreservedAnalyses::none() : PreservedAnalyses::all();
    }
};
FunctionPassBase* createBranchFold() { return new BranchFold(); }

// TailCallElim: if a function f's last non-return inst is `Call f(...)` and
// the return uses the call's value, rewrite as loop. This is risky for SSA;
// we implement a conservative version: only for void-return self calls.
class TailCallElim : public FunctionPassBase {
public:
    const char* name() const override { return "TailCallElim"; }
    PreservedAnalyses runOnFunction(Function& f, AnalysisManager& am) override {
        auto p = std::unique_ptr<FunctionPassBase>(createTailCallElim2());
        return p->runOnFunction(f, am);
    }
};
FunctionPassBase* createTailCallElim() { return createTailCallElim2(); }

} }
