#include "Transforms/Passes.h"
#include "Analysis/LoopInfo.h"
#include "Analysis/DomTree.h"
#include "MIR/IRBuilder.h"
#include <unordered_map>

namespace sycc { namespace mir {

class LoopUnroll : public FunctionPassBase {
public:
    const char* name() const override { return "LoopUnroll"; }
    PreservedAnalyses runOnFunction(Function& f, AnalysisManager& am) override {
        auto* li = am.getFunctionResult<LoopInfoAnalysis>(f);
        if (!li) return PreservedAnalyses::all();
        bool any = false;
        std::vector<Loop*> candidates;
        for (auto& up : li->loops) candidates.push_back(up.get());
        for (auto* L : candidates) {
            if (tryUnroll(f, L)) any = true;
        }
        return any ? PreservedAnalyses::none() : PreservedAnalyses::all();
    }

private:
    bool tryUnroll(Function& f, Loop* L) {
        if (L->latches.size() != 1 || L->latches[0] != L->header) return false;
        if (L->blocks.size() != 1) return false;
        BasicBlock* H = L->header;
        PhiInst* iv = nullptr;
        for (auto* i = H->first(); i; i = i->next()) {
            if (auto* p = dynamic_cast<PhiInst*>(i)) {
                if (iv) return false;
                iv = p;
            } else break;
        }
        if (!iv || iv->numIncoming() != 2) return false;
        Value* init = nullptr;
        Value* stepAdd = nullptr;
        BasicBlock* preBB = nullptr;
        for (unsigned k = 0; k < 2; k++) {
            if (iv->incomingBlock(k) == H) stepAdd = iv->incomingValue(k);
            else {
                init = iv->incomingValue(k);
                preBB = iv->incomingBlock(k);
            }
        }
        auto* ci = dynamic_cast<ConstInt*>(init);
        if (!ci || !stepAdd || !preBB) return false;
        auto* add = dynamic_cast<Instruction*>(stepAdd);
        if (!add || add->op() != Op::Add) return false;
        if (add->operand(0) != iv) return false;
        auto* cstep = dynamic_cast<ConstInt*>(add->operand(1));
        if (!cstep) return false;
        auto* term = H->terminator();
        if (!term || term->op() != Op::CondBr) return false;
        auto* cb = static_cast<CondBrInst*>(term);
        auto* cond = dynamic_cast<Instruction*>(cb->condition());
        if (!cond) return false;
        if (cond->op() != Op::ICmpSlt && cond->op() != Op::ICmpSle
            && cond->op() != Op::ICmpSgt && cond->op() != Op::ICmpSge
            && cond->op() != Op::ICmpEq && cond->op() != Op::ICmpNe) return false;
        Value* boundSide = nullptr;
        bool ivOnLeft = (cond->operand(0) == iv);
        if (cond->operand(0) == iv) boundSide = cond->operand(1);
        else if (cond->operand(1) == iv) boundSide = cond->operand(0);
        else return false;
        auto* cb_ = dynamic_cast<ConstInt*>(boundSide);
        if (!cb_) return false;

        i32 a = ci->value();
        i32 b = cb_->value();
        i32 s = cstep->value();
        if (s == 0) return false;
        int trip = -1;
        auto tripFor = [&](Op o) -> int {
            switch (o) {
                case Op::ICmpSlt: return (s > 0 && b > a) ? (b - a + s - 1) / s : 0;
                case Op::ICmpSle: return (s > 0 && b >= a) ? (b - a) / s + 1 : 0;
                case Op::ICmpSgt: return (s < 0 && b < a) ? (a - b + (-s) - 1) / (-s) : 0;
                case Op::ICmpSge: return (s < 0 && b <= a) ? (a - b) / (-s) + 1 : 0;
                case Op::ICmpNe: {
                    int d = (b - a) / s;
                    if (d < 0) return 0;
                    if (d * s != (b - a)) return -1;
                    return d;
                }
                default: return -1;
            }
        };
        Op o = cond->op();
        if (!ivOnLeft) {
            switch (o) {
                case Op::ICmpSlt: o = Op::ICmpSgt; break;
                case Op::ICmpSle: o = Op::ICmpSge; break;
                case Op::ICmpSgt: o = Op::ICmpSlt; break;
                case Op::ICmpSge: o = Op::ICmpSle; break;
                default: break;
            }
        }
        trip = tripFor(o);
        if (trip < 0 || trip > 16) return false;

        BasicBlock* exitBB = nullptr;
        if (cb->trueDest() == H) exitBB = cb->falseDest();
        else if (cb->falseDest() == H) exitBB = cb->trueDest();
        else return false;

        std::vector<Instruction*> bodyInsts;
        for (auto* i = H->first(); i; i = i->next()) {
            if (i == iv || i == term) continue;
            bodyInsts.push_back(i);
        }

        for (auto* i : bodyInsts) {
            if (!i->hasResult()) continue;
            for (auto* u : i->users()) {
                auto* ui = dynamic_cast<Instruction*>(u);
                if (!ui) continue;
                if (ui->parent() != H) return false;
            }
        }
        for (auto* u : add->users()) {
            auto* ui = dynamic_cast<Instruction*>(u);
            if (!ui) continue;
            if (ui != iv && ui->parent() != H) return false;
        }

        std::vector<BasicBlock*> chain;
        for (int k = 0; k <= trip; k++) {
            chain.push_back(f.createBlock(std::string("unr.") + std::to_string(k)));
        }
        auto* pTerm = preBB->terminator();
        if (auto* br = dynamic_cast<BrInst*>(pTerm)) br->setDest(chain[0]);
        else if (auto* cbp = dynamic_cast<CondBrInst*>(pTerm)) {
            if (cbp->trueDest() == H) cbp->setTrueDest(chain[0]);
            if (cbp->falseDest() == H) cbp->setFalseDest(chain[0]);
        }

        for (int k = 0; k < trip; k++) {
            i32 ivVal = a + k * s;
            std::unordered_map<Value*, Value*> vmap;
            vmap[iv] = ConstInt::get(ivVal);
            for (auto* orig : bodyInsts) {
                Instruction* clone = cloneWithMap(f, orig, vmap);
                chain[k]->append(clone);
                vmap[orig] = clone;
            }
            auto* br = new BrInst(chain[k + 1]);
            f.trackInst(br);
            chain[k]->append(br);
        }
        auto* br = new BrInst(exitBB);
        f.trackInst(br);
        chain[trip]->append(br);

        for (auto& bb : f.blocks()) {
            for (auto* i = bb->first(); i; i = i->next()) {
                if (auto* p = dynamic_cast<PhiInst*>(i)) {
                    for (unsigned kk = 0; kk < p->numIncoming(); kk++) {
                        if (p->incomingBlock(kk) == H) {
                            Value* v = p->incomingValue(kk);
                            Value* nv = v;
                            if (v == iv) nv = ConstInt::get(a + trip * s);
                            p->setOperand(2 * kk + 1, chain[trip]);
                            p->setIncomingValue(kk, nv);
                        }
                    }
                }
            }
        }
        while (auto* ii = H->first()) H->removeInst(ii);
        return true;
    }

    Instruction* cloneWithMap(Function& f, Instruction* i,
                              std::unordered_map<Value*, Value*>& vmap) {
        auto mapOp = [&](Value* v) -> Value* {
            auto it = vmap.find(v);
            return it != vmap.end() ? it->second : v;
        };
        Instruction* nc = nullptr;
        switch (i->op()) {
            case Op::Alloca: {
                auto* a = static_cast<AllocaInst*>(i);
                nc = new AllocaInst(a->allocatedType());
                break;
            }
            case Op::Load: {
                auto* l = static_cast<LoadInst*>(i);
                nc = new LoadInst(l->type(), mapOp(l->pointer()));
                break;
            }
            case Op::Store: {
                auto* s = static_cast<StoreInst*>(i);
                nc = new StoreInst(mapOp(s->value()), mapOp(s->pointer()));
                break;
            }
            case Op::GEP: {
                auto* g = static_cast<GEPInst*>(i);
                auto* ng = new GEPInst(g->sourceType(), mapOp(g->base()));
                for (unsigned k = 0; k < g->numIndices(); k++) ng->addIndex(mapOp(g->index(k)));
                nc = ng;
                break;
            }
            case Op::Call: {
                auto* c = static_cast<CallInst*>(i);
                auto* nc2 = new CallInst(c->callee(), c->type());
                for (unsigned k = 0; k < c->numArgs(); k++) nc2->addArg(mapOp(c->arg(k)));
                nc = nc2;
                break;
            }
            default: {
                if (i->numOperands() == 1) {
                    nc = new GenericInst(i->op(), i->type(), mapOp(i->operand(0)));
                } else if (i->numOperands() == 2) {
                    nc = new GenericInst(i->op(), i->type(),
                                         mapOp(i->operand(0)), mapOp(i->operand(1)));
                }
                break;
            }
        }
        if (nc) f.trackInst(nc);
        return nc;
    }
};

FunctionPassBase* createLoopUnroll() { return new LoopUnroll(); }

} } // namespace sycc::mir
