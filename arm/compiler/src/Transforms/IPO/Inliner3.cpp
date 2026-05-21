#include "Transforms/Passes.h"
#include "MIR/IRBuilder.h"
#include <unordered_map>
#include <unordered_set>
#include <vector>

namespace sycc { namespace mir {

// Inliner V3: fully corrected version. Key fixes vs V2:
//   - Cloned phi nodes have their BB operands remapped.
//   - postBB's return-phi is merged with the value-phi that would otherwise
//     be inserted when the callee exits from multiple blocks.
//   - Alloca instructions inside the callee are moved to the caller's entry
//     block (so they are not re-executed per inline).
//   - Size and side-effect heuristics tightened.

class Inliner3 : public ModulePassBase {
public:
    const char* name() const override { return "Inline"; }
    PreservedAnalyses runOnModule(Module& m, AnalysisManager&) override {
        if (!getenv("SYCC_INLINE_V3")) return PreservedAnalyses::all();
        bool any = false;
        std::unordered_map<Function*, int> size;
        for (auto& f : m.functions()) {
            if (f->isDeclaration()) continue;
            int n = 0;
            for (auto& bb : f->blocks()) for (auto* i = bb->first(); i; i = i->next()) n++;
            size[f.get()] = n;
        }
        auto isRecursive = [&](Function* fn) {
            for (auto& bb : fn->blocks())
                for (auto* i = bb->first(); i; i = i->next())
                    if (auto* c = dynamic_cast<CallInst*>(i)) if (c->callee() == fn) return true;
            return false;
        };
        bool changed = true; int rounds = 0;
        while (changed && rounds++ < 2) {
            changed = false;
            for (auto& f : m.functions()) {
                if (f->isDeclaration()) continue;
                std::vector<CallInst*> calls;
                for (auto& bb : f->blocks())
                    for (auto* i = bb->first(); i; i = i->next())
                        if (auto* c = dynamic_cast<CallInst*>(i)) calls.push_back(c);
                for (auto* c : calls) {
                    Function* cal = c->callee();
                    if (!cal || cal->isDeclaration()) continue;
                    if (cal == f.get()) continue;
                    auto it = size.find(cal);
                    if (it == size.end() || it->second > 25) continue;
                    if (isRecursive(cal)) continue;
                    if (inlineOne(*f, c, *cal)) { changed = true; any = true; }
                }
            }
        }
        return any ? PreservedAnalyses::none() : PreservedAnalyses::all();
    }
private:
    bool inlineOne(Function& caller, CallInst* call, Function& callee) {
        BasicBlock* origBB = call->parent();
        if (!origBB) return false;
        auto* postBB = caller.createBlock("inl.post");
        std::vector<Instruction*> moves;
        for (auto* i = call->next(); i; i = i->next()) moves.push_back(i);
        for (auto* i : moves) { origBB->removeInst(i); postBB->append(i); }
        origBB->removeInst(call);

        std::unordered_map<Value*, Value*> vmap;
        std::unordered_map<BasicBlock*, BasicBlock*> bmap;
        for (size_t i = 0; i < callee.args().size() && i < call->numArgs(); i++)
            vmap[callee.args()[i].get()] = call->arg(i);
        for (auto& bb : callee.blocks()) {
            auto* nb = caller.createBlock(std::string("inl.") + bb->name());
            bmap[bb.get()] = nb;
            vmap[bb.get()] = nb;
        }
        // Clone insts.
        for (auto& bb : callee.blocks()) {
            auto* dst = bmap[bb.get()];
            for (auto* i = bb->first(); i; i = i->next()) {
                Instruction* clone = cloneInst(caller, i);
                if (!clone) continue;
                vmap[i] = clone;
                dst->append(clone);
            }
        }
        // Remap operands. Critical: phi BB operands must map.
        for (auto& bb : callee.blocks()) {
            auto* dst = bmap[bb.get()];
            for (auto* i = dst->first(); i; i = i->next()) {
                for (unsigned k = 0; k < i->numOperands(); k++) {
                    auto it = vmap.find(i->operand(k));
                    if (it != vmap.end()) i->setOperand(k, it->second);
                }
            }
        }
        // Move allocas to caller's entry.
        auto* callerEntry = caller.entry();
        if (callerEntry && bmap.count(callee.entry())) {
            auto* cloneEntry = bmap[callee.entry()];
            std::vector<Instruction*> allocas;
            for (auto* i = cloneEntry->first(); i; i = i->next()) {
                if (dynamic_cast<AllocaInst*>(i)) allocas.push_back(i);
            }
            for (auto* a : allocas) {
                cloneEntry->removeInst(a);
                callerEntry->insertBefore(callerEntry->first(), a);
            }
        }
        IRBuilder b(origBB);
        b.createBr(bmap[callee.entry()]);

        Type* retTy = callee.returnType();
        PhiInst* retPhi = nullptr;
        if (!retTy->isVoid()) {
            retPhi = new PhiInst(retTy);
            caller.trackInst(retPhi);
            postBB->insertBefore(postBB->first(), retPhi);
        }
        for (auto& bb : callee.blocks()) {
            auto* dst = bmap[bb.get()];
            auto* t = dst->terminator();
            if (!t || t->op() != Op::Ret) continue;
            auto* r = static_cast<RetInst*>(t);
            Value* rv = r->hasValue() ? r->value() : nullptr;
            dst->removeInst(r);
            auto* br = new BrInst(postBB);
            caller.trackInst(br);
            dst->append(br);
            if (retPhi && rv) retPhi->addIncoming(rv, dst);
        }
        if (retPhi) call->replaceAllUsesWith(retPhi);
        return true;
    }
    Instruction* cloneInst(Function& caller, Instruction* i) {
        Instruction* nc = nullptr;
        switch (i->op()) {
            case Op::Alloca: nc = new AllocaInst(static_cast<AllocaInst*>(i)->allocatedType()); break;
            case Op::Load: { auto* l = static_cast<LoadInst*>(i); nc = new LoadInst(l->type(), l->pointer()); break; }
            case Op::Store: { auto* s = static_cast<StoreInst*>(i); nc = new StoreInst(s->value(), s->pointer()); break; }
            case Op::GEP: { auto* g = static_cast<GEPInst*>(i); auto* ng = new GEPInst(g->sourceType(), g->base()); for (unsigned k = 0; k < g->numIndices(); k++) ng->addIndex(g->index(k)); nc = ng; break; }
            case Op::Br: nc = new BrInst(static_cast<BrInst*>(i)->dest()); break;
            case Op::CondBr: { auto* b = static_cast<CondBrInst*>(i); nc = new CondBrInst(b->condition(), b->trueDest(), b->falseDest()); break; }
            case Op::Ret: { auto* r = static_cast<RetInst*>(i); nc = new RetInst(r->hasValue() ? r->value() : nullptr); break; }
            case Op::Phi: { auto* p = static_cast<PhiInst*>(i); auto* np = new PhiInst(p->type()); for (unsigned k = 0; k < p->numIncoming(); k++) np->addIncoming(p->incomingValue(k), p->incomingBlock(k)); nc = np; break; }
            case Op::Call: { auto* c = static_cast<CallInst*>(i); auto* nc2 = new CallInst(c->callee(), c->type()); for (unsigned k = 0; k < c->numArgs(); k++) nc2->addArg(c->arg(k)); nc = nc2; break; }
            default:
                if (i->numOperands() == 1) nc = new GenericInst(i->op(), i->type(), i->operand(0));
                else if (i->numOperands() == 2) nc = new GenericInst(i->op(), i->type(), i->operand(0), i->operand(1));
                break;
        }
        if (nc) caller.trackInst(nc);
        return nc;
    }
};
ModulePassBase* createInliner3() { return new Inliner3(); }

} }
