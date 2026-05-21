#include "Transforms/Passes.h"
#include "Analysis/LoopInfo.h"
#include "Analysis/SCEV.h"
#include "MIR/IRBuilder.h"
#include "Parallel/ParallelLoopEmit.h"
#include <unordered_map>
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
    ConstInt* init = nullptr;
    ConstInt* bound = nullptr;
    ConstInt* step = nullptr;
    Instruction* ivNext = nullptr;
    std::vector<Instruction*> bodyInsts;
};

Value* remap(Value* v, const std::unordered_map<Value*, Value*>& vmap) {
    auto it = vmap.find(v);
    return it == vmap.end() ? v : it->second;
}

Instruction* cloneInst(Function& f, Instruction* i, const std::unordered_map<Value*, Value*>& vmap) {
    auto mapOp = [&](Value* v) { return remap(v, vmap); };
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
        default:
            if (i->numOperands() == 1) out = new GenericInst(i->op(), i->type(), mapOp(i->operand(0)));
            else if (i->numOperands() == 2) out = new GenericInst(i->op(), i->type(), mapOp(i->operand(0)), mapOp(i->operand(1)));
            break;
    }
    if (out) f.trackInst(out);
    return out;
}

bool parseLoop(Loop* L, AnalysisManager& am, CanonicalLoop& out) {
    auto* sc = am.getFunctionResult<SCEVAnalysis>(*L->header->parent());
    if (!sc || !L->preheader || L->children.size() != 0) return false;
    if (L->blocks.size() != 2 || L->latches.size() != 1) return false;
    BasicBlock* header = L->header;
    BasicBlock* body = L->latches[0];
    if (body == header) return false;
    auto* cb = dynamic_cast<CondBrInst*>(header->terminator());
    auto* br = dynamic_cast<BrInst*>(body->terminator());
    if (!cb || !br || br->dest() != header) return false;
    BasicBlock* exit = nullptr;
    if (cb->trueDest() == body && !L->blocks.count(cb->falseDest())) exit = cb->falseDest();
    else if (cb->falseDest() == body && !L->blocks.count(cb->trueDest())) exit = cb->trueDest();
    else return false;

    PhiInst* iv = nullptr;
    for (auto* i = header->first(); i; i = i->next()) {
        auto* phi = dynamic_cast<PhiInst*>(i);
        if (!phi) break;
        if (sc->isAffineIV(phi)) { iv = phi; break; }
    }
    if (!iv || iv->numIncoming() != 2) return false;

    ConstInt* init = nullptr;
    Value* stepVal = nullptr;
    for (unsigned k = 0; k < iv->numIncoming(); k++) {
        if (iv->incomingBlock(k) == L->preheader) init = dynamic_cast<ConstInt*>(iv->incomingValue(k));
        else if (iv->incomingBlock(k) == body) stepVal = iv->incomingValue(k);
    }
    if (!init || !stepVal) return false;
    auto* ivNext = dynamic_cast<Instruction*>(stepVal);
    if (!ivNext || ivNext->parent() != body || ivNext->op() != Op::Add) return false;
    ConstInt* step = nullptr;
    if (ivNext->operand(0) == iv) step = dynamic_cast<ConstInt*>(ivNext->operand(1));
    else if (ivNext->operand(1) == iv) step = dynamic_cast<ConstInt*>(ivNext->operand(0));
    if (!step || step->value() != 1) return false;

    auto* cond = dynamic_cast<Instruction*>(cb->condition());
    if (!cond || cond->op() != Op::ICmpSlt) return false;
    ConstInt* bound = nullptr;
    if (cond->operand(0) == iv) bound = dynamic_cast<ConstInt*>(cond->operand(1));
    else if (cond->operand(1) == iv) bound = dynamic_cast<ConstInt*>(cond->operand(0));
    if (!bound || bound->value() < 4096) return false;

    out.loop = L;
    out.preheader = L->preheader;
    out.header = header;
    out.body = body;
    out.exit = exit;
    out.iv = iv;
    out.init = init;
    out.bound = bound;
    out.step = step;
    out.ivNext = ivNext;
    out.bodyInsts.clear();
    for (auto* i = body->first(); i && i != br; i = i->next()) out.bodyInsts.push_back(i);
    return true;
}

bool isParallelSafe(const CanonicalLoop& L) {
    for (auto* i : L.bodyInsts) {
        if (i == L.ivNext) continue;
        if (dynamic_cast<CallInst*>(i)) return false;
        if (auto* g = dynamic_cast<GEPInst*>(i)) {
            if (g->numIndices() != 1) return false;
            if (g->index(0) != L.iv) return false;
            if (!dynamic_cast<GlobalVariable*>(g->base())) return false;
        } else if (auto* ld = dynamic_cast<LoadInst*>(i)) {
            if (!dynamic_cast<GEPInst*>(ld->pointer())) return false;
        } else if (auto* st = dynamic_cast<StoreInst*>(i)) {
            if (!dynamic_cast<GEPInst*>(st->pointer())) return false;
        } else if (auto* gi = dynamic_cast<GenericInst*>(i)) {
            switch (gi->op()) {
                case Op::Add: case Op::Sub: case Op::Mul:
                case Op::Shl: case Op::AShr: case Op::LShr:
                case Op::And: case Op::Or: case Op::Xor:
                case Op::FAdd: case Op::FSub: case Op::FMul: case Op::FDiv:
                    break;
                default:
                    return false;
            }
        } else {
            return false;
        }
    }
    return true;
}

Function* getOrCreateSpawnDecl(Module& m) {
    if (auto* f = m.getFunction("_sycc_spawn_parallel")) return f;
    auto* f = m.createFunction("_sycc_spawn_parallel", Type::getVoid());
    f->addArg(Type::getPtr(Type::getI32()));
    f->addArg(Type::getI32());
    return f;
}

Function* buildParallelHelper(Module& m, const CanonicalLoop& L, int id) {
    auto* fn = m.createFunction("__sycc_par_" + std::to_string(id), Type::getVoid());
    fn->addArg(Type::getI32()); // tid
    fn->addArg(Type::getI32()); // ntasks

    BasicBlock* entry = fn->createBlock("entry");
    BasicBlock* retBB = fn->createBlock("ret");
    IRBuilder retb(retBB);
    retb.createRetVoid();

    IRBuilder eb(entry);
    auto* iSlot = eb.createAlloca(Type::getI32());
    auto* mul0 = eb.createMul(fn->args()[0].get(), L.bound);
    auto* begin = eb.createSDiv(mul0, fn->args()[1].get());
    auto* tidNext = eb.createAdd(fn->args()[0].get(), ConstInt::get(1));
    auto* mul1 = eb.createMul(tidNext, L.bound);
    auto* end = eb.createSDiv(mul1, fn->args()[1].get());
    eb.createStore(begin, iSlot);

    BasicBlock* cond = fn->createBlock("cond");
    BasicBlock* body = fn->createBlock("body");
    eb.createBr(cond);

    IRBuilder cb(cond);
    auto* iv = cb.createLoad(Type::getI32(), iSlot);
    auto* cmp = cb.createICmp(Op::ICmpSlt, iv, end);
    cb.createCondBr(cmp, body, retBB);

    std::unordered_map<Value*, Value*> vmap;
    vmap[L.iv] = iv;
    for (auto* i : L.bodyInsts) {
        if (i == L.ivNext) continue;
        auto* clone = cloneInst(*fn, i, vmap);
        if (!clone) return nullptr;
        body->append(clone);
        if (clone->hasResult()) vmap[i] = clone;
    }
    IRBuilder bb(body);
    auto* next = bb.createAdd(iv, ConstInt::get(1));
    bb.createStore(next, iSlot);
    bb.createBr(cond);
    return fn;
}

} // namespace

class AutoParallelReal : public FunctionPassBase {
public:
    const char* name() const override { return "AutoParallel"; }
    PreservedAnalyses runOnFunction(Function& f, AnalysisManager& am) override {
        sycc::ParallelLoopEmit parallelLoopEmit;
        if (!parallelLoopEmit.enabled()) return PreservedAnalyses::all();
        auto* li = am.getFunctionResult<LoopInfoAnalysis>(f);
        if (!li) return PreservedAnalyses::all();
        for (auto* L : li->topLevel) {
            CanonicalLoop CL;
            if (!parseLoop(L, am, CL)) continue;
            if (!parallelLoopEmit.shouldParallelizeTripCount(CL.bound->value())) continue;
            if (!isParallelSafe(CL)) continue;
            auto* term = dynamic_cast<BrInst*>(CL.preheader->terminator());
            if (!term) continue;
            for (auto* i = CL.exit->first(); i; i = i->next()) {
                if (dynamic_cast<PhiInst*>(i)) { term = nullptr; break; }
                break;
            }
            if (!term) continue;

            static int gParId = 0;
            Function* helper = buildParallelHelper(*f.parent(), CL, gParId++);
            if (!helper) continue;
            auto* sym = f.parent()->createGlobal(helper->name(), Type::getI32(), true);
            sym->setSymbolOnly(true);
            auto* spawn = getOrCreateSpawnDecl(*f.parent());

            IRBuilder b;
            b.setInsertPoint(CL.preheader, term);
            auto* call = b.createCall(spawn, Type::getVoid());
            call->addArg(sym);
            call->addArg(ConstInt::get(parallelLoopEmit.workerCount()));
            term->setDest(CL.exit);
            return PreservedAnalyses::none();
        }
        return PreservedAnalyses::all();
    }
};
FunctionPassBase* createAutoParallelReal() { return new AutoParallelReal(); }

} }
