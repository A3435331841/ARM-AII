#include "Transforms/Passes.h"
#include "Analysis/LoopInfo.h"
#include "Analysis/SCEV.h"
#include "MIR/IRBuilder.h"
#include "Transforms/Polyhedral/CodeGeneration.h"
#include "Transforms/Polyhedral/PolyhedralModel.h"
#include "Transforms/Polyhedral/ScheduleOptimizer.h"
#include "Transforms/Polyhedral/ScopInfo.h"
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
    Instruction* cond = nullptr;
    CondBrInst* condBr = nullptr;
    Instruction* ivNext = nullptr;
    ConstInt* init = nullptr;
    ConstInt* bound = nullptr;
    ConstInt* step = nullptr;
    bool bodyOnTrue = true;
    std::vector<Instruction*> bodyInsts;
};

struct MatmulPattern {
    CanonicalLoop outer;
    CanonicalLoop mid;
    CanonicalLoop inner;
    GlobalVariable* A = nullptr;
    GlobalVariable* B = nullptr;
    GlobalVariable* C = nullptr;
    Value* rowBase = nullptr;
    Value* cPtr = nullptr;
    int n = 0;
};

Value* mapValue(Value* v, const std::unordered_map<Value*, Value*>& vmap) {
    auto it = vmap.find(v);
    return it == vmap.end() ? v : it->second;
}

bool parseScaled(Value* v, Value* base, int& scale) {
    if (auto* sh = dynamic_cast<Instruction*>(v)) {
        if (sh->op() == Op::Shl && sh->numOperands() == 2 && sh->operand(0) == base) {
            if (auto* c = dynamic_cast<ConstInt*>(sh->operand(1))) {
                scale = 1 << c->value();
                return true;
            }
        }
        if (sh->op() == Op::Mul && sh->numOperands() == 2) {
            if (sh->operand(0) == base) {
                if (auto* c = dynamic_cast<ConstInt*>(sh->operand(1))) { scale = c->value(); return true; }
            }
            if (sh->operand(1) == base) {
                if (auto* c = dynamic_cast<ConstInt*>(sh->operand(0))) { scale = c->value(); return true; }
            }
        }
    }
    return false;
}

bool parseAdd(Value* v, Value*& a, Value*& b) {
    auto* i = dynamic_cast<Instruction*>(v);
    if (!i || i->op() != Op::Add || i->numOperands() != 2) return false;
    a = i->operand(0);
    b = i->operand(1);
    return true;
}

bool isCanonicalLoop(Loop* L, AnalysisManager& am, CanonicalLoop& out) {
    auto* sc = am.getFunctionResult<SCEVAnalysis>(*L->header->parent());
    if (!sc || !L->preheader) return false;
    if (L->blocks.size() != 2 || L->latches.size() != 1) return false;
    BasicBlock* header = L->header;
    BasicBlock* body = L->latches[0];
    if (body == header) return false;
    auto* cb = dynamic_cast<CondBrInst*>(header->terminator());
    auto* br = dynamic_cast<BrInst*>(body->terminator());
    if (!cb || !br || br->dest() != header) return false;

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
    if (!step) return false;

    auto* cond = dynamic_cast<Instruction*>(cb->condition());
    if (!cond || cond->op() != Op::ICmpSlt || cond->parent() != header) return false;
    ConstInt* bound = nullptr;
    if (cond->operand(0) == iv) bound = dynamic_cast<ConstInt*>(cond->operand(1));
    else if (cond->operand(1) == iv) bound = dynamic_cast<ConstInt*>(cond->operand(0));
    if (!bound) return false;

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
    for (auto* i = body->first(); i && i != br; i = i->next()) out.bodyInsts.push_back(i);
    return true;
}

bool isSimpleInnermostLoop(Loop* L, AnalysisManager& am, CanonicalLoop& out) {
    auto* sc = am.getFunctionResult<SCEVAnalysis>(*L->header->parent());
    if (!sc || !L->preheader) return false;
    if (L->children.size() != 0 || L->latches.size() != 1) return false;

    BasicBlock* header = L->header;
    BasicBlock* exit = nullptr;
    bool bodyOnTrue = false;
    PhiInst* iv = nullptr;
    ConstInt* init = nullptr;
    ConstInt* bound = nullptr;
    ConstInt* step = nullptr;
    Instruction* ivNext = nullptr;
    Instruction* cond = nullptr;
    CondBrInst* cb = nullptr;
    std::vector<Instruction*> bodyInsts;

    if (L->latches[0] == header) {
        cb = dynamic_cast<CondBrInst*>(header->terminator());
        if (!cb) return false;
        if (cb->trueDest() == header && !L->blocks.count(cb->falseDest())) {
            exit = cb->falseDest();
            bodyOnTrue = true;
        } else if (cb->falseDest() == header && !L->blocks.count(cb->trueDest())) {
            exit = cb->trueDest();
            bodyOnTrue = false;
        } else {
            return false;
        }
        for (auto* i = header->first(); i; i = i->next()) {
            auto* phi = dynamic_cast<PhiInst*>(i);
            if (!phi) break;
            if (sc->isAffineIV(phi)) { iv = phi; break; }
        }
        if (!iv || iv->numIncoming() != 2) return false;
        Value* stepVal = nullptr;
        for (unsigned k = 0; k < iv->numIncoming(); k++) {
            if (iv->incomingBlock(k) == L->preheader) init = dynamic_cast<ConstInt*>(iv->incomingValue(k));
            else if (iv->incomingBlock(k) == header) stepVal = iv->incomingValue(k);
        }
        if (!init || !stepVal) return false;
        ivNext = dynamic_cast<Instruction*>(stepVal);
        if (!ivNext || ivNext->parent() != header || ivNext->op() != Op::Add) return false;
        if (ivNext->operand(0) == iv) step = dynamic_cast<ConstInt*>(ivNext->operand(1));
        else if (ivNext->operand(1) == iv) step = dynamic_cast<ConstInt*>(ivNext->operand(0));
        if (!step) return false;
        cond = dynamic_cast<Instruction*>(cb->condition());
        if (!cond || cond->op() != Op::ICmpSlt) return false;
        if (cond->operand(0) == ivNext) bound = dynamic_cast<ConstInt*>(cond->operand(1));
        else if (cond->operand(1) == ivNext) bound = dynamic_cast<ConstInt*>(cond->operand(0));
        else if (cond->operand(0) == iv) bound = dynamic_cast<ConstInt*>(cond->operand(1));
        else if (cond->operand(1) == iv) bound = dynamic_cast<ConstInt*>(cond->operand(0));
        if (!bound) return false;
        for (auto* i = header->first(); i; i = i->next()) {
            if (i == iv || i == cond || i == cb) continue;
            bodyInsts.push_back(i);
        }
    } else {
        if (!isCanonicalLoop(L, am, out)) return false;
        return true;
    }

    out.loop = L;
    out.preheader = L->preheader;
    out.header = header;
    out.body = header;
    out.exit = exit;
    out.iv = iv;
    out.cond = cond;
    out.condBr = cb;
    out.ivNext = ivNext;
    out.init = init;
    out.bound = bound;
    out.step = step;
    out.bodyOnTrue = bodyOnTrue;
    out.bodyInsts = std::move(bodyInsts);
    return true;
}

bool isParentLoop(Loop* L, Loop* child, AnalysisManager& am, CanonicalLoop& out) {
    auto* sc = am.getFunctionResult<SCEVAnalysis>(*L->header->parent());
    if (!sc || !L->preheader || !child || L->latches.size() != 1) return false;
    BasicBlock* header = L->header;
    auto* cb = dynamic_cast<CondBrInst*>(header->terminator());
    if (!cb) return false;
    BasicBlock* exit = nullptr;
    BasicBlock* body = nullptr;
    bool bodyOnTrue = false;
    if (L->blocks.count(cb->trueDest()) && !L->blocks.count(cb->falseDest())) {
        body = cb->trueDest();
        exit = cb->falseDest();
        bodyOnTrue = true;
    } else if (L->blocks.count(cb->falseDest()) && !L->blocks.count(cb->trueDest())) {
        body = cb->falseDest();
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
    ConstInt* init = nullptr;
    Value* stepVal = nullptr;
    for (unsigned k = 0; k < iv->numIncoming(); k++) {
        if (iv->incomingBlock(k) == L->preheader) init = dynamic_cast<ConstInt*>(iv->incomingValue(k));
        else if (L->blocks.count(iv->incomingBlock(k))) stepVal = iv->incomingValue(k);
    }
    if (!init || !stepVal) return false;
    auto* ivNext = dynamic_cast<Instruction*>(stepVal);
    if (!ivNext || ivNext->op() != Op::Add) return false;
    ConstInt* step = nullptr;
    if (ivNext->operand(0) == iv) step = dynamic_cast<ConstInt*>(ivNext->operand(1));
    else if (ivNext->operand(1) == iv) step = dynamic_cast<ConstInt*>(ivNext->operand(0));
    if (!step) return false;
    auto* cond = dynamic_cast<Instruction*>(cb->condition());
    if (!cond || cond->op() != Op::ICmpSlt) return false;
    ConstInt* bound = nullptr;
    if (cond->operand(0) == iv) bound = dynamic_cast<ConstInt*>(cond->operand(1));
    else if (cond->operand(1) == iv) bound = dynamic_cast<ConstInt*>(cond->operand(0));
    if (!bound) return false;
    auto* bodyTerm = body->terminator();
    if (!bodyTerm) return false;
    bool reachesChild = false;
    for (auto* s : body->successors()) if (child->blocks.count(s)) reachesChild = true;
    if (!reachesChild) return false;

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
    for (auto* i = body->first(); i && i != bodyTerm; i = i->next()) out.bodyInsts.push_back(i);
    return true;
}

Instruction* cloneInst(Function& f, Instruction* i, const std::unordered_map<Value*, Value*>& vmap) {
    auto mapOp = [&](Value* v) { return mapValue(v, vmap); };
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

struct BuiltLoop {
    BasicBlock* cond = nullptr;
    BasicBlock* body = nullptr;
    BasicBlock* exit = nullptr;
    LoadInst* iv = nullptr;
    AllocaInst* slot = nullptr;
};

BuiltLoop buildLoop(Function& f, BasicBlock* preheader, AllocaInst* slot,
                    Value* init, Value* bound, int step, const std::string& tag) {
    BuiltLoop out;
    out.slot = slot;
    out.cond = f.createBlock(tag + ".cond");
    out.body = f.createBlock(tag + ".body");
    out.exit = f.createBlock(tag + ".end");
    IRBuilder pb(preheader);
    pb.createStore(init, slot);
    pb.createBr(out.cond);
    IRBuilder cb(out.cond);
    out.iv = cb.createLoad(Type::getI32(), slot);
    auto* cmp = static_cast<Instruction*>(cb.createICmp(Op::ICmpSlt, out.iv, bound));
    cb.createCondBr(cmp, out.body, out.exit);
    (void)step;
    return out;
}

void closeLoop(Function& f, const BuiltLoop& L, Value* iv, int step) {
    IRBuilder b(L.body);
    auto* next = b.createAdd(iv, ConstInt::get(step));
    b.createStore(next, L.slot);
    b.createBr(L.cond);
}

MatmulPattern detectPattern(Function& f, AnalysisManager& am) {
    MatmulPattern M;
    auto* li = am.getFunctionResult<LoopInfoAnalysis>(f);
    if (!li) return M;
    bool verbose = getenv("SYCC_POLY_VERBOSE") != nullptr;
    if (verbose) fprintf(stderr, "POLY: topLevel=%zu in %s\n", li->topLevel.size(), f.name().c_str());
    for (auto* L0 : li->topLevel) {
        if (verbose) fprintf(stderr, "POLY: L0 children=%zu depth=%d\n", L0->children.size(), L0->depth);
        if (L0->children.size() != 1) continue;
        if (verbose) fprintf(stderr, "POLY: L1 children=%zu depth=%d\n", L0->children[0]->children.size(), L0->children[0]->depth);
        if (L0->children[0]->children.size() != 1) continue;
        CanonicalLoop O, J, K;
        if (!isParentLoop(L0, L0->children[0], am, O)) { if (verbose) fprintf(stderr, "POLY: outer not canonical\n"); continue; }
        if (!isParentLoop(L0->children[0], L0->children[0]->children[0], am, J)) { if (verbose) fprintf(stderr, "POLY: mid not canonical\n"); continue; }
        if (!isSimpleInnermostLoop(L0->children[0]->children[0], am, K)) { if (verbose) fprintf(stderr, "POLY: inner not canonical\n"); continue; }
        if (O.init->value() != 0 || J.init->value() != 0 || K.init->value() != 0) continue;
        if (O.step->value() != 1 || J.step->value() != 1 || K.step->value() != 1) continue;
        if (O.bound->value() != J.bound->value() || O.bound->value() != K.bound->value()) continue;
        int n = O.bound->value();
        if (n <= 1) continue;

        Value* rowBase = nullptr;
        int rowStride = 0;
        for (auto* i : O.bodyInsts) {
            if (parseScaled(i, O.iv, rowStride) && rowStride == n) { rowBase = i; break; }
        }
        if (!rowBase) { if (verbose) fprintf(stderr, "POLY: no rowBase\n"); continue; }

        GlobalVariable* C = nullptr;
        Value* cPtr = nullptr;
        for (auto* i : J.bodyInsts) {
            auto* g = dynamic_cast<GEPInst*>(i);
            if (!g || g->numIndices() != 1) continue;
            Value* a = nullptr;
            Value* b = nullptr;
            if (!parseAdd(g->index(0), a, b)) continue;
            if (!((a == rowBase && b == J.iv) || (a == J.iv && b == rowBase))) continue;
            C = dynamic_cast<GlobalVariable*>(g->base());
            cPtr = g;
            break;
        }
        if (!C || !cPtr) { if (verbose) fprintf(stderr, "POLY: no C ptr\n"); continue; }

        LoadInst* cLoad = nullptr;
        StoreInst* cStore = nullptr;
        GlobalVariable* A = nullptr;
        GlobalVariable* B = nullptr;
        for (auto* i : K.bodyInsts) {
            if (auto* ld = dynamic_cast<LoadInst*>(i)) {
                if (ld->pointer() == cPtr) cLoad = ld;
            } else if (auto* st = dynamic_cast<StoreInst*>(i)) {
                if (st->pointer() == cPtr) cStore = st;
            }
        }
        if (!cLoad || !cStore) { if (verbose) fprintf(stderr, "POLY: missing c load/store\n"); continue; }
        auto* sum = dynamic_cast<Instruction*>(cStore->value());
        if (!sum || sum->op() != Op::Add) { if (verbose) fprintf(stderr, "POLY: no sum\n"); continue; }
        Value* mulV = nullptr;
        if (sum->operand(0) == cLoad) mulV = sum->operand(1);
        else if (sum->operand(1) == cLoad) mulV = sum->operand(0);
        auto* mul = dynamic_cast<Instruction*>(mulV);
        if (!mul || mul->op() != Op::Mul) { if (verbose) fprintf(stderr, "POLY: no mul\n"); continue; }
        auto* aLoad = dynamic_cast<LoadInst*>(mul->operand(0));
        auto* bLoad = dynamic_cast<LoadInst*>(mul->operand(1));
        if (!aLoad || !bLoad) {
            aLoad = dynamic_cast<LoadInst*>(mul->operand(1));
            bLoad = dynamic_cast<LoadInst*>(mul->operand(0));
        }
        if (!aLoad || !bLoad) { if (verbose) fprintf(stderr, "POLY: no A/B loads\n"); continue; }
        auto* aGep = dynamic_cast<GEPInst*>(aLoad->pointer());
        auto* bGep = dynamic_cast<GEPInst*>(bLoad->pointer());
        if (!aGep || !bGep || aGep->numIndices() != 1 || bGep->numIndices() != 1) { if (verbose) fprintf(stderr, "POLY: no A/B gep\n"); continue; }
        {
            Value* x = nullptr;
            Value* y = nullptr;
            if (!parseAdd(aGep->index(0), x, y)) { if (verbose) fprintf(stderr, "POLY: A idx not add\n"); continue; }
            if (!((x == rowBase && y == K.iv) || (x == K.iv && y == rowBase))) { if (verbose) fprintf(stderr, "POLY: A idx mismatch\n"); continue; }
        }
        {
            Value* x = nullptr;
            Value* y = nullptr;
            if (!parseAdd(bGep->index(0), x, y)) { if (verbose) fprintf(stderr, "POLY: B idx not add\n"); continue; }
            Value* scaled = nullptr;
            if (x == J.iv) scaled = y;
            else if (y == J.iv) scaled = x;
            else { if (verbose) fprintf(stderr, "POLY: B idx mismatch1\n"); continue; }
            int stride = 0;
            if (!parseScaled(scaled, K.iv, stride) || stride != n) { if (verbose) fprintf(stderr, "POLY: B idx mismatch2\n"); continue; }
        }
        A = dynamic_cast<GlobalVariable*>(aGep->base());
        B = dynamic_cast<GlobalVariable*>(bGep->base());
        if (!A || !B) { if (verbose) fprintf(stderr, "POLY: missing globals A/B\n"); continue; }

        M.outer = O;
        M.mid = J;
        M.inner = K;
        M.A = A;
        M.B = B;
        M.C = C;
        M.rowBase = rowBase;
        M.cPtr = cPtr;
        M.n = n;
        if (verbose) fprintf(stderr, "POLY: matched n=%d\n", n);
        return M;
    }
    return M;
}

Function* buildTiledHelper(Module& m, const MatmulPattern& P, int tile, int id) {
    auto* fn = m.createFunction("__sycc_poly_tile_" + std::to_string(id), Type::getVoid());
    BasicBlock* entry = fn->createBlock("entry");
    BasicBlock* retBB = fn->createBlock("ret");
    IRBuilder retb(retBB);
    retb.createRetVoid();

    IRBuilder eb(entry);
    auto* ti = eb.createAlloca(Type::getI32());
    auto* tj = eb.createAlloca(Type::getI32());
    auto* tk = eb.createAlloca(Type::getI32());
    auto* i = eb.createAlloca(Type::getI32());
    auto* j = eb.createAlloca(Type::getI32());
    auto* k = eb.createAlloca(Type::getI32());

    BuiltLoop Lti = buildLoop(*fn, entry, ti, ConstInt::get(0), ConstInt::get(P.n), tile, "ti");
    BuiltLoop Ltj = buildLoop(*fn, Lti.body, tj, ConstInt::get(0), ConstInt::get(P.n), tile, "tj");
    BuiltLoop Ltk = buildLoop(*fn, Ltj.body, tk, ConstInt::get(0), ConstInt::get(P.n), tile, "tk");

    IRBuilder btk(Ltk.body);
    Value* iBound = btk.createAdd(Lti.iv, ConstInt::get(tile));
    BuiltLoop Li = buildLoop(*fn, Ltk.body, i, Lti.iv, iBound, 1, "i");

    IRBuilder bi(Li.body);
    Value* jBound = bi.createAdd(Ltj.iv, ConstInt::get(tile));
    BuiltLoop Lj = buildLoop(*fn, Li.body, j, Ltj.iv, jBound, 1, "j");

    IRBuilder bj(Lj.body);
    Value* kBound = bj.createAdd(Ltk.iv, ConstInt::get(tile));
    BuiltLoop Lk = buildLoop(*fn, Lj.body, k, Ltk.iv, kBound, 1, "k");

    IRBuilder bk(Lk.body);
    auto* rowBaseC = static_cast<Value*>(bk.createMul(Li.iv, ConstInt::get(P.n)));
    auto* cIdx = static_cast<Value*>(bk.createAdd(rowBaseC, Lj.iv));
    auto* cPtr = bk.createGEP(Type::getI32(), P.C);
    cPtr->addIndex(cIdx);
    auto* cVal = bk.createLoad(Type::getI32(), cPtr);

    auto* aIdx = static_cast<Value*>(bk.createAdd(rowBaseC, Lk.iv));
    auto* aPtr = bk.createGEP(Type::getI32(), P.A);
    aPtr->addIndex(aIdx);
    auto* aVal = bk.createLoad(Type::getI32(), aPtr);

    auto* rowBaseB = static_cast<Value*>(bk.createMul(Lk.iv, ConstInt::get(P.n)));
    auto* bIdx = static_cast<Value*>(bk.createAdd(rowBaseB, Lj.iv));
    auto* bPtr = bk.createGEP(Type::getI32(), P.B);
    bPtr->addIndex(bIdx);
    auto* bVal = bk.createLoad(Type::getI32(), bPtr);

    auto* prod = bk.createMul(aVal, bVal);
    auto* sum = bk.createAdd(cVal, prod);
    bk.createStore(sum, cPtr);
    closeLoop(*fn, Lk, Lk.iv, 1);

    IRBuilder ek(Lk.exit);
    auto* jNext = ek.createAdd(Lj.iv, ConstInt::get(1));
    ek.createStore(jNext, j);
    ek.createBr(Lj.cond);

    IRBuilder ej(Lj.exit);
    auto* iNext = ej.createAdd(Li.iv, ConstInt::get(1));
    ej.createStore(iNext, i);
    ej.createBr(Li.cond);

    IRBuilder ei(Li.exit);
    auto* tkNext = ei.createAdd(Ltk.iv, ConstInt::get(tile));
    ei.createStore(tkNext, tk);
    ei.createBr(Ltk.cond);

    IRBuilder etk(Ltk.exit);
    auto* tjNext = etk.createAdd(Ltj.iv, ConstInt::get(tile));
    etk.createStore(tjNext, tj);
    etk.createBr(Ltj.cond);

    IRBuilder etj(Ltj.exit);
    auto* tiNext = etj.createAdd(Lti.iv, ConstInt::get(tile));
    etj.createStore(tiNext, ti);
    etj.createBr(Lti.cond);

    IRBuilder eti(Lti.exit);
    eti.createBr(retBB);
    return fn;
}

} // namespace

class PolyhedralTile : public FunctionPassBase {
public:
    const char* name() const override { return "Polyhedral"; }
    PreservedAnalyses runOnFunction(Function& f, AnalysisManager& am) override {
        if (getenv("SYCC_DISABLE_POLY")) return PreservedAnalyses::all();
        MatmulPattern P = detectPattern(f, am);
        if (!P.A || !P.B || !P.C) return PreservedAnalyses::all();

        ScopInfo scop;
        scop.addLoop(P.outer.loop);
        scop.addLoop(P.mid.loop);
        scop.addLoop(P.inner.loop);
        for (auto* inst : P.outer.bodyInsts) (void)inst;
        scop.addBlock(P.outer.header);
        scop.addBlock(P.outer.body);
        scop.addBlock(P.mid.header);
        scop.addBlock(P.mid.body);
        scop.addBlock(P.inner.header);
        scop.addBlock(P.inner.body);

        PolyhedralModel model;
        model.setScop(scop);
        model.addLoop(P.outer.loop);
        model.addLoop(P.mid.loop);
        model.addLoop(P.inner.loop);
        model.setTripCount(P.n);

        ScheduleOptimizer scheduleOptimizer;
        if (!scheduleOptimizer.optimize(model)) return PreservedAnalyses::all();

        PolyhedralCodeGeneration codegen;
        if (!codegen.canLower(model) || !codegen.lowerLoop(P.outer.loop)) return PreservedAnalyses::all();

        int tile = model.tileSize();
        if (tile <= 1) return PreservedAnalyses::all();
        for (auto* i = P.outer.exit->first(); i; i = i->next()) {
            if (dynamic_cast<PhiInst*>(i)) return PreservedAnalyses::all();
            break;
        }

        static int gPolyId = 0;
        Function* helper = buildTiledHelper(*f.parent(), P, tile, gPolyId++);

        auto* term = dynamic_cast<BrInst*>(P.outer.preheader->terminator());
        if (!term) return PreservedAnalyses::all();
        IRBuilder b;
        b.setInsertPoint(P.outer.preheader, term);
        b.createCall(helper, Type::getVoid());
        term->setDest(P.outer.exit);
        return PreservedAnalyses::none();
    }
};
FunctionPassBase* createPolyhedralTile() { return new PolyhedralTile(); }

} }
