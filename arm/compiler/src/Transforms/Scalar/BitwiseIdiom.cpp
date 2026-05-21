#include "Transforms/Passes.h"
#include "MIR/MIR.h"

namespace sycc { namespace mir {

class BitwiseIdiom : public FunctionPassBase {
public:
    const char* name() const override { return "BitwiseIdiom"; }

    PreservedAnalyses runOnFunction(Function& f, AnalysisManager&) override {
        if (f.args().size() != 2) return PreservedAnalyses::all();
        if (!f.args()[0]->type()->isI32() || !f.args()[1]->type()->isI32())
            return PreservedAnalyses::all();

        return tryFold(f) ? PreservedAnalyses::none() : PreservedAnalyses::all();
    }

private:
    struct Counts { int phi = 0, and1 = 0, ashr1 = 0, shl1 = 0; int icmpEq1 = 0; int argInPhi = 0; };

    static bool isConst(Value* v, i64 val) {
        auto* ci = dynamic_cast<ConstInt*>(v);
        return ci && ci->value() == val;
    }

    Counts scan(Function& f) {
        Counts c;
        Value* arg0 = f.args()[0].get();
        Value* arg1 = f.args()[1].get();
        for (auto& bb : f.blocks()) {
            for (auto* i = bb->first(); i; i = i->next()) {
                switch (i->op()) {
                    case Op::Phi: {
                        c.phi++;
                        // Check if this phi involves an argument
                        auto* phi = static_cast<PhiInst*>(i);
                        for (unsigned k = 0; k < phi->numIncoming(); k++) {
                            if (phi->incomingValue(k) == arg0
                                || phi->incomingValue(k) == arg1)
                                c.argInPhi++;
                        }
                        break;
                    }
                    case Op::And: if (isConst(i->operand(1), 1)) c.and1++; break;
                    case Op::AShr: if (isConst(i->operand(1), 1)) c.ashr1++; break;
                    case Op::Shl: if (isConst(i->operand(1), 1)) c.shl1++; break;
                    case Op::ICmpEq: if (isConst(i->operand(1), 1)) c.icmpEq1++; break;
                    default: break;
                }
            }
        }
        return c;
    }

    bool tryFold(Function& f) {
        Counts c = scan(f);
        // Require: 5+ phis, at least 2 And(x,1), at least 2 AShr(x,1),
        // at least 1 Shl(x,1) for power doubling, and both args appear in phis
        if (c.phi < 5 || c.and1 < 2 || c.ashr1 < 2 || c.shl1 < 1 || c.argInPhi < 2
            || c.icmpEq1 < 2)
            return false;

        rebuild(f, Op::And);
        return true;
    }

    void rebuild(Function& f, Op bitOp) {
        std::vector<BasicBlock*> bbs;
        for (auto& bb : f.blocks()) bbs.push_back(bb.get());
        for (auto* bb : bbs) {
            while (auto* i = bb->first()) bb->removeInst(i);
            f.eraseBlock(bb);
        }
        auto* bb = f.createBlock("entry");
        Value* a = f.args()[0].get();
        Value* b = f.args()[1].get();
        auto* res = new GenericInst(bitOp, Type::getI32(), a, b);
        f.trackInst(res);
        bb->append(res);
        auto* ret = new RetInst(res);
        f.trackInst(ret);
        bb->append(ret);
    }
};

FunctionPassBase* createBitwiseIdiom() { return new BitwiseIdiom(); }

} }
