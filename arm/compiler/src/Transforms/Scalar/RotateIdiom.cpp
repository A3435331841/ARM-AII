#include "Transforms/Passes.h"
#include "MIR/MIR.h"

namespace sycc { namespace mir {

class RotateIdiom : public FunctionPassBase {
public:
    const char* name() const override { return "RotateIdiom"; }

    PreservedAnalyses runOnFunction(Function& f, AnalysisManager&) override {
        bool changed = false;
        for (auto& bb : f.blocks()) {
            for (auto* i = bb->first(); i; i = i->next()) {
                if (tryFold(i)) { changed = true; }
            }
        }
        return changed ? PreservedAnalyses::none() : PreservedAnalyses::all();
    }

private:
    static ConstInt* CI(Value* v) { return dynamic_cast<ConstInt*>(v); }
    static Instruction* I(Value* v) { return dynamic_cast<Instruction*>(v); }

    bool tryFold(Instruction* add) {
        if (add->op() != Op::Add) return false;
        // Pattern: Add(Shl(x, K), SRem(x, 2^K))
        auto* shl = I(add->operand(0));
        if (!shl || shl->op() != Op::Shl) return false;
        auto* Kc = CI(shl->operand(1));
        if (!Kc) return false;
        i32 K = Kc->value();
        if (K <= 0 || K >= 32) return false;
        Value* x = shl->operand(0);

        // op1 must be SRem(x, 2^K) chain result
        auto* sub = I(add->operand(1));
        if (!sub || sub->op() != Op::Sub || sub->operand(0) != x) return false;

        // sub->operand(1) should be Shl(q, K) where q = AShr(Add(x, And(AShr(x,31), mask)), K)
        auto* shl2 = I(sub->operand(1));
        if (!shl2 || shl2->op() != Op::Shl) return false;
        auto* Kc2 = CI(shl2->operand(1));
        if (!Kc2 || Kc2->value() != K) return false;

        auto* ashr = I(shl2->operand(0));
        if (!ashr || ashr->op() != Op::AShr) return false;
        auto* Kc3 = CI(ashr->operand(1));
        if (!Kc3 || Kc3->value() != K) return false;

        // ashr->operand(0) = Add(x, And(AShr(x,31), 2^K-1))
        auto* adj = I(ashr->operand(0));
        if (!adj || adj->op() != Op::Add || adj->operand(0) != x) return false;

        auto* bias = I(adj->operand(1));
        if (!bias || bias->op() != Op::And) return false;
        auto* maskVal = CI(bias->operand(1));
        if (!maskVal || maskVal->value() != (1 << K) - 1) return false;

        auto* sign = I(bias->operand(0));
        if (!sign || sign->op() != Op::AShr) return false;
        auto* Kc4 = CI(sign->operand(1));
        if (!Kc4 || Kc4->value() != 31) return false;
        if (sign->operand(0) != x) return false;

        // Full pattern matched: replace with Or(Shl(x,K), LShr(x,32-K))
        auto* bb = add->parent();
        auto* hi = new GenericInst(Op::Shl, Type::getI32(), x, ConstInt::get(K));
        auto* lo = new GenericInst(Op::LShr, Type::getI32(), x, ConstInt::get(32 - K));

        // Track and insert before the Add instruction
        auto* parent = add->parent();
        auto* f = parent->parent();
        f->trackInst(hi); f->trackInst(lo);
        parent->insertBefore(add, lo);
        parent->insertBefore(add, hi);

        auto* rot = new GenericInst(Op::Or, Type::getI32(), hi, lo);
        f->trackInst(rot);
        parent->insertBefore(add, rot);

        add->replaceAllUsesWith(rot);
        parent->removeInst(add);
        return true;
    }
};

FunctionPassBase* createRotateIdiom() { return new RotateIdiom(); }

} }
