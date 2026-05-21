#include "Transforms/Passes.h"
#include "Analysis/LoopInfo.h"
#include "Analysis/SCEV.h"
#include "MIR/IRBuilder.h"
#include <functional>
#include <unordered_map>
#include <unordered_set>
#include <vector>

namespace sycc { namespace mir {

namespace {

struct CanonicalLoop {
    Loop* loop = nullptr;
    BasicBlock* preheader = nullptr;
    BasicBlock* header = nullptr;
    BasicBlock* body = nullptr;
    BasicBlock* exit = nullptr;
    PhiInst* iv = nullptr;
    Instruction* cond = nullptr;
    CondBrInst* condBr = nullptr;
    Instruction* ivNext = nullptr;
    Value* init = nullptr;
    Value* bound = nullptr;
    Value* step = nullptr;
    bool bodyOnTrue = true;
    std::vector<Instruction*> bodyInsts;
};

Value* stripPtrBase(Value* v) {
    while (true) {
        if (auto* gep = dynamic_cast<GEPInst*>(v)) { v = gep->base(); continue; }
        if (auto* i = dynamic_cast<Instruction*>(v)) {
            if (i->op() == Op::BitCast && i->numOperands() == 1) { v = i->operand(0); continue; }
        }
        return v;
    }
}

Instruction* cloneInst(Function& f, Instruction* i, const std::unordered_map<Value*, Value*>& vmap) {
    auto mapOp = [&](Value* v) -> Value* {
        auto it = vmap.find(v);
        return it == vmap.end() ? v : it->second;
    };
    Instruction* out = nullptr;
    switch (i->op()) {
        case Op::Load:
            out = new LoadInst(i->type(), mapOp(static_cast<LoadInst*>(i)->pointer()));
            break;
        case Op::Store:
            out = new StoreInst(mapOp(static_cast<StoreInst*>(i)->value()),
                                mapOp(static_cast<StoreInst*>(i)->pointer()));
            break;
        case Op::GEP: {
            auto* g = static_cast<GEPInst*>(i);
            auto* ng = new GEPInst(g->sourceType(), mapOp(g->base()));
            for (unsigned k = 0; k < g->numIndices(); k++) ng->addIndex(mapOp(g->index(k)));
            out = ng;
            break;
        }
        case Op::Call: {
            auto* c = static_cast<CallInst*>(i);
            auto* nc = new CallInst(c->callee(), c->type());
            for (unsigned k = 0; k < c->numArgs(); k++) nc->addArg(mapOp(c->arg(k)));
            out = nc;
            break;
        }
        default:
            if (i->numOperands() == 1) out = new GenericInst(i->op(), i->type(), mapOp(i->operand(0)));
            else if (i->numOperands() == 2) out = new GenericInst(i->op(), i->type(), mapOp(i->operand(0)), mapOp(i->operand(1)));
            break;
    }
    if (out) f.trackInst(out);
    return out;
}

bool parseCanonicalLoop(Loop* L, AnalysisManager& am, CanonicalLoop& out) {
    auto* sc = am.getFunctionResult<SCEVAnalysis>(*L->header->parent());
    if (!sc) return false;
    if (!L->preheader) return false;
    if (L->blocks.size() != 2) return false;
    if (L->latches.size() != 1) return false;

    BasicBlock* header = L->header;
    BasicBlock* body = L->latches[0];
    if (body == header) return false;

    auto* cb = dynamic_cast<CondBrInst*>(header->terminator());
    auto* back = dynamic_cast<BrInst*>(body->terminator());
    if (!cb || !back || back->dest() != header) return false;

    BasicBlock* exit = nullptr;
    bool bodyOnTrue = false;
    if (cb->trueDest() == body && !L->blocks.count(cb->falseDest())) {
        exit = cb->falseDest();
        bodyOnTrue = true;
    } else if (cb->falseDest() == body && !L->blocks.count(cb->trueDest())) {
        exit = cb->trueDest();
        bodyOnTrue = false;
    } else {
        return false;
    }

    PhiInst* iv = nullptr;
    for (auto* i = header->first(); i; i = i->next()) {
        auto* phi = dynamic_cast<PhiInst*>(i);
        if (!phi) break;
        if (sc->isAffineIV(phi)) { iv = phi; break; }
    }
    if (!iv || iv->numIncoming() != 2) return false;

    Value* init = nullptr;
    Value* stepVal = nullptr;
    for (unsigned k = 0; k < iv->numIncoming(); k++) {
        if (iv->incomingBlock(k) == L->preheader) init = iv->incomingValue(k);
        else if (iv->incomingBlock(k) == body) stepVal = iv->incomingValue(k);
    }
    if (!init || !stepVal) return false;
    auto* ivNext = dynamic_cast<Instruction*>(stepVal);
    if (!ivNext || ivNext->parent() != body) return false;

    auto* cond = dynamic_cast<Instruction*>(cb->condition());
    if (!cond || !opIsCompare(cond->op()) || cond->parent() != header) return false;
    Value* bound = nullptr;
    if (cond->operand(0) == iv) bound = cond->operand(1);
    else if (cond->operand(1) == iv) bound = cond->operand(0);
    else return false;

    Value* step = nullptr;
    if (ivNext->op() == Op::Add) {
        if (ivNext->operand(0) == iv) step = ivNext->operand(1);
        else if (ivNext->operand(1) == iv) step = ivNext->operand(0);
    }
    if (!step) return false;

    out.loop = L;
    out.preheader = L->preheader;
    out.header = header;
    out.body = body;
    out.exit = exit;
    out.iv = iv;
    out.cond = cond;
    out.condBr = cb;
    out.ivNext = ivNext;
    out.init = init;
    out.bound = bound;
    out.step = step;
    out.bodyOnTrue = bodyOnTrue;
    out.bodyInsts.clear();
    for (auto* i = body->first(); i && i != back; i = i->next()) out.bodyInsts.push_back(i);
    return true;
}

void collectMemoryFootprint(const CanonicalLoop& L,
                            std::unordered_set<Value*>& loads,
                            std::unordered_set<Value*>& stores) {
    for (auto* i : L.bodyInsts) {
        if (auto* ld = dynamic_cast<LoadInst*>(i)) {
            loads.insert(stripPtrBase(ld->pointer()));
        } else if (auto* st = dynamic_cast<StoreInst*>(i)) {
            stores.insert(stripPtrBase(st->pointer()));
        }
    }
}

bool noCrossMemoryDeps(const CanonicalLoop& A, const CanonicalLoop& B) {
    std::unordered_set<Value*> loadA, storeA, loadB, storeB;
    collectMemoryFootprint(A, loadA, storeA);
    collectMemoryFootprint(B, loadB, storeB);
    for (auto* v : storeA) if (loadB.count(v) || storeB.count(v)) return false;
    for (auto* v : storeB) if (loadA.count(v) || storeA.count(v)) return false;
    return true;
}

bool sameTripCount(const CanonicalLoop& A, const CanonicalLoop& B) {
    return A.init == B.init && A.bound == B.bound && A.step == B.step
           && A.cond->op() == B.cond->op() && A.bodyOnTrue == B.bodyOnTrue;
}

void collectClosure(Instruction* root, BasicBlock* body,
                    const std::unordered_set<Instruction*>& universe,
                    std::unordered_set<Instruction*>& keep) {
    std::function<void(Instruction*)> dfs = [&](Instruction* inst) {
        if (!inst || keep.count(inst) || !universe.count(inst)) return;
        keep.insert(inst);
        for (unsigned k = 0; k < inst->numOperands(); k++) {
            auto* def = dynamic_cast<Instruction*>(inst->operand(k));
            if (def && def->parent() == body) dfs(def);
        }
    };
    dfs(root);
}

} // namespace

class LoopFusion : public FunctionPassBase {
public:
    const char* name() const override { return "LoopFusion"; }
    PreservedAnalyses runOnFunction(Function& f, AnalysisManager& am) override {
        if (getenv("SYCC_DISABLE_FUSION")) return PreservedAnalyses::all();
        auto* li = am.getFunctionResult<LoopInfoAnalysis>(f);
        if (!li) return PreservedAnalyses::all();
        std::vector<CanonicalLoop> loops;
        for (auto* L : li->topLevel) {
            CanonicalLoop CL;
            if (parseCanonicalLoop(L, am, CL)) loops.push_back(CL);
        }
        for (size_t i = 0; i + 1 < loops.size(); i++) {
            auto& A = loops[i];
            auto& B = loops[i + 1];
            if (A.exit != B.preheader) continue;
            if (!sameTripCount(A, B)) continue;
            if (!noCrossMemoryDeps(A, B)) continue;
            if (tryFuse(f, A, B)) return PreservedAnalyses::none();
        }
        return PreservedAnalyses::all();
    }
private:
    bool tryFuse(Function& f, const CanonicalLoop& A, const CanonicalLoop& B) {
        for (auto* i = B.exit->first(); i; i = i->next()) {
            if (dynamic_cast<PhiInst*>(i)) return false;
            break;
        }

        std::unordered_map<Value*, Value*> vmap;
        vmap[B.iv] = A.iv;
        Instruction* insertPt = A.ivNext;
        for (auto* i : B.bodyInsts) {
            if (i == B.ivNext) continue;
            if (dynamic_cast<StoreInst*>(i) == nullptr && i->hasResult()) {
                for (auto* u : i->users()) {
                    auto* ui = dynamic_cast<Instruction*>(u);
                    if (ui && ui->parent() != B.body) return false;
                }
            }
            Instruction* clone = cloneInst(f, i, vmap);
            if (!clone) return false;
            A.body->insertBefore(insertPt, clone);
            if (clone->hasResult()) vmap[i] = clone;
        }

        if (A.bodyOnTrue) A.condBr->setFalseDest(B.exit);
        else A.condBr->setTrueDest(B.exit);
        return true;
    }
};
FunctionPassBase* createLoopFusion() { return new LoopFusion(); }

class LoopDistribute : public FunctionPassBase {
public:
    const char* name() const override { return "LoopDistribute"; }
    PreservedAnalyses runOnFunction(Function& f, AnalysisManager& am) override {
        if (getenv("SYCC_DISABLE_DISTRIBUTE")) return PreservedAnalyses::all();
        auto* li = am.getFunctionResult<LoopInfoAnalysis>(f);
        if (!li) return PreservedAnalyses::all();
        for (auto* L : li->topLevel) {
            CanonicalLoop CL;
            if (!parseCanonicalLoop(L, am, CL)) continue;
            if (tryDistribute(f, CL)) return PreservedAnalyses::none();
        }
        return PreservedAnalyses::all();
    }
private:
    bool tryDistribute(Function& f, const CanonicalLoop& L) {
        std::vector<StoreInst*> stores;
        std::unordered_set<Instruction*> universe;
        for (auto* i : L.bodyInsts) {
            if (dynamic_cast<CallInst*>(i)) return false;
            universe.insert(i);
            if (auto* st = dynamic_cast<StoreInst*>(i)) stores.push_back(st);
        }
        if (stores.size() != 2) return false;
        if (stripPtrBase(stores[0]->pointer()) == stripPtrBase(stores[1]->pointer())) return false;

        std::unordered_set<Instruction*> keep1, keep2;
        collectClosure(stores[0], L.body, universe, keep1);
        collectClosure(stores[1], L.body, universe, keep2);
        if (keep1.empty() || keep2.empty()) return false;

        BasicBlock* oldSucc = nullptr;
        auto* exitBr = dynamic_cast<BrInst*>(L.exit->terminator());
        if (!exitBr) return false;
        oldSucc = exitBr->dest();
        if (!oldSucc) return false;

        BasicBlock* H2 = f.createBlock("dist.cond");
        BasicBlock* B2 = f.createBlock("dist.body");
        BasicBlock* E2 = f.createBlock("dist.end");

        L.exit->removeInst(exitBr);
        auto* brToH2 = new BrInst(H2);
        f.trackInst(brToH2);
        L.exit->append(brToH2);

        auto* phi2 = new PhiInst(L.iv->type());
        f.trackInst(phi2);
        H2->append(phi2);
        phi2->addIncoming(L.init, L.exit);

        std::unordered_map<Value*, Value*> vmap;
        vmap[L.iv] = phi2;

        auto* cond2 = cloneInst(f, L.cond, vmap);
        if (!cond2) return false;
        H2->append(cond2);
        auto* cb2 = new CondBrInst(cond2, L.bodyOnTrue ? B2 : E2, L.bodyOnTrue ? E2 : B2);
        f.trackInst(cb2);
        H2->append(cb2);

        for (auto* i : L.bodyInsts) {
            if (!keep2.count(i) || i == L.ivNext) continue;
            Instruction* clone = cloneInst(f, i, vmap);
            if (!clone) return false;
            B2->append(clone);
            if (clone->hasResult()) vmap[i] = clone;
        }
        auto* ivNext2 = cloneInst(f, L.ivNext, vmap);
        if (!ivNext2) return false;
        B2->append(ivNext2);
        phi2->addIncoming(ivNext2, B2);
        auto* brBack = new BrInst(H2);
        f.trackInst(brBack);
        B2->append(brBack);

        auto* brToOld = new BrInst(oldSucc);
        f.trackInst(brToOld);
        E2->append(brToOld);
        for (auto* i = oldSucc->first(); i; i = i->next()) {
            auto* phi = dynamic_cast<PhiInst*>(i);
            if (!phi) break;
            for (unsigned k = 0; k < phi->numIncoming(); k++) {
                if (phi->incomingBlock(k) == L.exit) {
                    phi->setOperand(2 * k + 1, E2);
                }
            }
        }

        std::vector<Instruction*> removeList;
        for (auto* i : L.bodyInsts) {
            if (i == L.ivNext) continue;
            if (!keep1.count(i)) removeList.push_back(i);
        }
        for (auto* i : removeList) if (i->parent()) i->parent()->removeInst(i);
        return true;
    }
};
FunctionPassBase* createLoopDistribute() { return new LoopDistribute(); }

} }
