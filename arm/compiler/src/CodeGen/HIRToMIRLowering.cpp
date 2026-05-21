#include "CodeGen/HIRToMIRLowering.h"

#include "MIR/IRBuilder.h"
#include "HIR/HIRBuilder.h"
#include <unordered_map>
#include <vector>
#include <cstdio>
#include <cstdlib>

namespace sycc { namespace codegen {

namespace {
using namespace hir;

class Lowerer {
public:
    explicit Lowerer(HModule& hm) : hm_(hm) {}
    std::unique_ptr<mir::Module> run(const std::string& name) {
        m_ = std::make_unique<mir::Module>(name);
        for (auto* f : hm_.functions) declareFunc(*f);
        for (auto* g : hm_.globals) emitGlobal(*g);
        for (auto* f : hm_.functions) {
            if (!f->isRuntime && f->body) emitBody(*f);
        }
        return std::move(m_);
    }

private:
    HModule& hm_;
    std::unique_ptr<mir::Module> m_;
    mir::Function* curF_ = nullptr;
    mir::BasicBlock* curBB_ = nullptr;
    mir::Function* memsetFn_ = nullptr;
    mir::Value* retSlot_ = nullptr;
    mir::BasicBlock* retBB_ = nullptr;
    std::vector<std::pair<mir::BasicBlock*, mir::BasicBlock*>> loopStack_;
    std::unordered_map<HVar*, mir::Value*> vmap_;
    std::unordered_map<HFunction*, mir::Function*> fmap_;
    std::unordered_map<std::string, mir::Function*> fByName_;
    int stringCounter_ = 0;
    int curLine_ = 0, curCol_ = 0;

    void setCurLoc(HStmt* s) {
        if (s && s->line > 0) { curLine_ = s->line; curCol_ = s->col; }
    }
    void setCurLoc(HExpr* e) {
        if (e && e->line > 0) { curLine_ = e->line; curCol_ = e->col; }
    }
    void tagLastInst() {
        if (curBB_ && curBB_->last() && curLine_ > 0)
            curBB_->last()->setLoc(curLine_, curCol_);
    }

    mir::Type* lowerTy(HType* t) {
        switch (t->kind()) {
            case HTyKind::Void:  return mir::Type::getVoid();
            case HTyKind::I1:    return mir::Type::getI1();
            case HTyKind::I32:   return mir::Type::getI32();
            case HTyKind::F32:   return mir::Type::getF32();
            case HTyKind::Ptr:   return mir::Type::getPtr(lowerTy(t->elem()));
            case HTyKind::Array: return mir::Type::getArray(lowerTy(t->elem()), t->arrayLen());
        }
        return mir::Type::getVoid();
    }

    void declareFunc(HFunction& f) {
        auto* mf = m_->createFunction(f.name, lowerTy(f.retType));
        for (auto* p : f.params) {
            if (p->isArray()) mf->addArg(mir::Type::getPtr(lowerTy(p->type->isArray() ? p->type->elem() : p->type)));
            else mf->addArg(lowerTy(p->type));
        }
        fmap_[&f] = mf;
        fByName_[f.name] = mf;
    }

    void emitGlobal(HVar& g) {
        auto* gv = m_->createGlobal(g.name, lowerTy(g.type), g.isConst);
        if (g.type->isArray()) {
            if (g.type->elem()->isF32()) gv->setFloatInit(g.floatInit);
            else gv->setIntInit(g.intInit);
        } else if (g.type->isF32()) {
            gv->setFloatInit(g.floatInit);
        } else {
            gv->setIntInit(g.intInit);
        }
        gv->setHasNonZeroInit(g.hasNonZeroInit);
        vmap_[&g] = gv;
    }

    void emitBody(HFunction& f) {
        curF_ = fmap_[&f];
        retSlot_ = nullptr;
        retBB_ = nullptr;
        auto* entry = curF_->createBlock("entry");
        curBB_ = entry;
        mir::IRBuilder b(entry);
        if (!f.retType->isVoid()) {
            retSlot_ = b.createAlloca(lowerTy(f.retType));
        }
        retBB_ = curF_->createBlock("return");

        for (size_t i = 0; i < f.params.size(); i++) {
            auto* p = f.params[i];
            mir::Type* argT = curF_->args()[i]->type();
            auto* slot = b.createAlloca(argT);
            b.createStore(curF_->args()[i].get(), slot);
            vmap_[p] = slot;
        }
        lowerStmt(f.body);
        if (!curBB_->terminator()) mir::IRBuilder(curBB_).createBr(retBB_);
        mir::IRBuilder rb(retBB_);
        if (f.retType->isVoid()) rb.createRetVoid();
        else {
            auto* v = rb.createLoad(lowerTy(f.retType), retSlot_);
            rb.createRet(v);
        }
    }

    void lowerStmt(HStmt* s) {
        if (!s) return;
        setCurLoc(s);
        if (curBB_ && curBB_->terminator()) {
            curBB_ = curF_->createBlock("dead");
        }
        switch (s->kind) {
            case HStmtKind::Block:
                for (auto* c : s->stmts) lowerStmt(c);
                return;
            case HStmtKind::Decl: return lowerDecl(s);
            case HStmtKind::Assign: return lowerAssign(s);
            case HStmtKind::ExprStmt:
                if (s->rhs) lowerExpr(s->rhs);
                return;
            case HStmtKind::If: return lowerIf(s);
            case HStmtKind::While: return lowerWhile(s);
            case HStmtKind::Break:
                if (!loopStack_.empty()) mir::IRBuilder(curBB_).createBr(loopStack_.back().second);
                return;
            case HStmtKind::Continue:
                if (!loopStack_.empty()) mir::IRBuilder(curBB_).createBr(loopStack_.back().first);
                return;
            case HStmtKind::Return: {
                mir::IRBuilder b(curBB_);
                if (s->retValue) {
                    mir::Value* v = lowerExpr(s->retValue);
                    v = castTo(v, curF_->returnType());
                    b.createStore(v, retSlot_);
                }
                b.createBr(retBB_);
                return;
            }
            case HStmtKind::AffineFor:
                return lowerAffineFor(s);
            case HStmtKind::AffineLoad:
                return lowerAffineLoad(s);
            case HStmtKind::AffineStore:
                return lowerAffineStore(s);
            }
        }

    void lowerDecl(HStmt* s) {
        HVar* v = s->decl;
        mir::Type* storeTy = lowerTy(v->type);
        mir::IRBuilder b(curBB_);
        auto* slot = b.createAlloca(storeTy);
        vmap_[v] = slot;
        if (v->isArray()) {
            i64 total = v->totalElems();
            const i64 kInline = 16;
            if (total > kInline) {
                if (!memsetFn_) memsetFn_ = fByName_["memset"];
                if (memsetFn_) {
                    auto* call = b.createCall(memsetFn_, memsetFn_->returnType());
                    call->addArg(slot);
                    call->addArg(mir::ConstInt::get(0));
                    call->addArg(mir::ConstInt::get(static_cast<i32>(total * 4)));
                }
            }
            mir::Type* elemT = lowerTy(v->type->elem());
            for (i64 i = 0; i < total; i++) {
                HExpr* ex = (i < static_cast<i64>(v->slotInit.size())) ? v->slotInit[i] : nullptr;
                mir::Value* val;
                bool skipIfZero = (total > kInline);
                if (!ex) {
                    if (skipIfZero) continue;
                    val = elemT->isF32() ? static_cast<mir::Value*>(mir::ConstFloat::get(0.0f))
                                         : static_cast<mir::Value*>(mir::ConstInt::get(0));
                } else {
                    val = lowerExpr(ex);
                    val = castTo(val, elemT);
                    if (skipIfZero) {
                        auto* ci = dynamic_cast<mir::ConstInt*>(val);
                        auto* cf = dynamic_cast<mir::ConstFloat*>(val);
                        if (ci && ci->value() == 0) continue;
                        if (cf && cf->value() == 0.0f) continue;
                    }
                }
                mir::IRBuilder bi(curBB_);
                auto* gep = bi.createGEP(elemT, slot);
                gep->addIndex(mir::ConstInt::get(static_cast<i32>(i)));
                bi.createStore(val, gep);
            }
        } else if (s->declInit) {
            mir::Value* iv = lowerExpr(s->declInit);
            iv = castTo(iv, storeTy);
            mir::IRBuilder(curBB_).createStore(iv, slot);
        }
    }

    void lowerAssign(HStmt* s) {
        mir::Value* addr = lowerAddr(s->lhs);
        mir::Value* val = lowerExpr(s->rhs);
        mir::Type* targetElemTy = addr->type()->pointee();
        val = castTo(val, targetElemTy);
        mir::IRBuilder(curBB_).createStore(val, addr);
    }

    void lowerIf(HStmt* s) {
        auto* thenBB = curF_->createBlock("if.then");
        auto* endBB = curF_->createBlock("if.end");
        mir::BasicBlock* elseBB = s->elseBr ? curF_->createBlock("if.else") : endBB;
        lowerCond(s->cond, thenBB, elseBB);
        curBB_ = thenBB;
        lowerStmt(s->thenBr);
        if (!curBB_->terminator()) mir::IRBuilder(curBB_).createBr(endBB);
        if (s->elseBr) {
            curBB_ = elseBB;
            lowerStmt(s->elseBr);
            if (!curBB_->terminator()) mir::IRBuilder(curBB_).createBr(endBB);
        }
        curBB_ = endBB;
    }

    void lowerWhile(HStmt* s) {
        if (tryLowerZeroFillWhile(s)) return;
        auto* condBB = curF_->createBlock("while.cond");
        auto* bodyBB = curF_->createBlock("while.body");
        auto* endBB = curF_->createBlock("while.end");
        mir::IRBuilder(curBB_).createBr(condBB);
        curBB_ = condBB;
        lowerCond(s->cond, bodyBB, endBB);
        loopStack_.emplace_back(condBB, endBB);
        curBB_ = bodyBB;
        lowerStmt(s->body);
        if (!curBB_->terminator()) mir::IRBuilder(curBB_).createBr(condBB);
        loopStack_.pop_back();
        curBB_ = endBB;
    }

    bool isLoadOfVar(HExpr* e, HVar* v) const {
        return e && e->kind == HExprKind::Load && e->address && e->address->kind == HExprKind::ArrayAddr
               && e->address->var == v && e->address->indices.empty();
    }

    bool isIntConst(HExpr* e, i32 value) const {
        return e && e->kind == HExprKind::IntLit && e->constInt == value;
    }

    bool matchLessThanVarCond(HExpr* e, HVar*& lhsVar, HExpr*& rhsExpr) const {
        if (!e || e->kind != HExprKind::Binary || e->binOp != HBinOp::ILt) return false;
        if (!isLoadOfVar(e->lhs, e->lhs->address->var)) return false;
        lhsVar = e->lhs->address->var;
        rhsExpr = e->rhs;
        return true;
    }

    bool isIncrementStore(HStmt* s, HVar* v) const {
        if (!s || s->kind != HStmtKind::Assign) return false;
        if (!s->lhs || s->lhs->kind != HExprKind::ArrayAddr || s->lhs->var != v || !s->lhs->indices.empty()) return false;
        if (!s->rhs || s->rhs->kind != HExprKind::Binary || s->rhs->binOp != HBinOp::Add) return false;
        return isLoadOfVar(s->rhs->lhs, v) && isIntConst(s->rhs->rhs, 1);
    }

    bool tryLowerZeroFillWhile(HStmt* s) {
        if (!s || s->kind != HStmtKind::While) return false;
        if (!s->body || s->body->kind != HStmtKind::Block) return false;
        if (s->body->stmts.size() != 3) return false;

        HVar* outerVar = nullptr;
        HExpr* outerBound = nullptr;
        if (!matchLessThanVarCond(s->cond, outerVar, outerBound)) return false;

        HStmt* initInner = s->body->stmts[0];
        HStmt* innerWhile = s->body->stmts[1];
        HStmt* incOuter = s->body->stmts[2];

        if (!initInner || initInner->kind != HStmtKind::Assign) return false;
        if (!initInner->lhs || initInner->lhs->kind != HExprKind::ArrayAddr || !initInner->lhs->indices.empty()) return false;
        HVar* innerVar = initInner->lhs->var;
        if (!isIntConst(initInner->rhs, 0)) return false;
        if (!isIncrementStore(incOuter, outerVar)) return false;

        if (!innerWhile || innerWhile->kind != HStmtKind::While || !innerWhile->body || innerWhile->body->kind != HStmtKind::Block) return false;
        if (innerWhile->body->stmts.size() != 2) return false;

        HVar* condInnerVar = nullptr;
        HExpr* innerBound = nullptr;
        if (!matchLessThanVarCond(innerWhile->cond, condInnerVar, innerBound)) return false;
        if (condInnerVar != innerVar) return false;

        HStmt* zeroStore = innerWhile->body->stmts[0];
        HStmt* incInner = innerWhile->body->stmts[1];
        if (!isIncrementStore(incInner, innerVar)) return false;
        if (!zeroStore || zeroStore->kind != HStmtKind::Assign) return false;
        if (!isIntConst(zeroStore->rhs, 0)) return false;
        if (!zeroStore->lhs || zeroStore->lhs->kind != HExprKind::ArrayAddr) return false;

        HExpr* addr = zeroStore->lhs;
        HVar* buffer = addr->var;
        if (!buffer || addr->indices.size() != 2) return false;
        if (!isLoadOfVar(addr->indices[0], outerVar)) return false;
        if (!isLoadOfVar(addr->indices[1], innerVar)) return false;

        mir::IRBuilder pre(curBB_);
        auto* condBB = curF_->createBlock("while.cond");
        auto* bodyBB = curF_->createBlock("while.body");
        auto* endBB = curF_->createBlock("while.end");
        pre.createBr(condBB);

        curBB_ = condBB;
        lowerCond(s->cond, bodyBB, endBB);

        curBB_ = bodyBB;
        mir::IRBuilder b(curBB_);
        mir::Value* base = vmap_[buffer];
        mir::Type* elemTy = lowerTy(buffer->type->isArray() ? buffer->type->elem() : buffer->type);
        if (buffer->firstDimEmpty) {
            base = b.createLoad(mir::Type::getPtr(elemTy), base);
        }

        mir::Value* outerIdx = castTo(lowerExpr(addr->indices[0]), mir::Type::getI32());
        i64 rowStrideElems = 1;
        if (buffer->firstDimEmpty) {
            for (auto d : buffer->dims) rowStrideElems *= d;
        } else if (buffer->dims.size() >= 2) {
            for (size_t i = 1; i < buffer->dims.size(); i++) rowStrideElems *= buffer->dims[i];
        }
        mir::Value* flat = outerIdx;
        if (rowStrideElems != 1) {
            flat = b.createMul(outerIdx, mir::ConstInt::get(static_cast<i32>(rowStrideElems)));
        }
        auto* rowPtr = b.createGEP(elemTy, base);
        rowPtr->addIndex(flat);

        mir::Value* byteCount = castTo(lowerExpr(innerBound), mir::Type::getI32());
        i64 elemSize = elemTy->sizeBytes();
        if (elemSize != 1) {
            byteCount = b.createMul(byteCount, mir::ConstInt::get(static_cast<i32>(elemSize)));
        }

        if (!memsetFn_) memsetFn_ = fByName_["memset"];
        if (memsetFn_) {
            auto* call = b.createCall(memsetFn_, memsetFn_->returnType());
            call->addArg(rowPtr);
            call->addArg(mir::ConstInt::get(0));
            call->addArg(byteCount);
        }

        lowerStmt(incOuter);
        if (!curBB_->terminator()) {
            mir::IRBuilder(curBB_).createBr(condBB);
        }
        curBB_ = endBB;
        return true;
    }

    void lowerCond(HExpr* e, mir::BasicBlock* tBB, mir::BasicBlock* fBB) {
        if (e->kind == HExprKind::Binary) {
            if (e->binOp == HBinOp::LAnd) {
                auto* rhsBB = curF_->createBlock("land.rhs");
                lowerCond(e->lhs, rhsBB, fBB);
                curBB_ = rhsBB;
                lowerCond(e->rhs, tBB, fBB);
                return;
            }
            if (e->binOp == HBinOp::LOr) {
                auto* rhsBB = curF_->createBlock("lor.rhs");
                lowerCond(e->lhs, tBB, rhsBB);
                curBB_ = rhsBB;
                lowerCond(e->rhs, tBB, fBB);
                return;
            }
        }
        if (e->kind == HExprKind::Unary && e->unOp == HUnOp::LNot) {
            lowerCond(e->operand, fBB, tBB);
            return;
        }
        mir::Value* v = lowerExpr(e);
        mir::Value* cv = toBool(v);
        mir::IRBuilder(curBB_).createCondBr(cv, tBB, fBB);
    }

    mir::Value* toBool(mir::Value* v) {
        mir::IRBuilder b(curBB_);
        if (v->type()->isI1()) return v;
        if (v->type()->isI32()) return b.createICmp(mir::Op::ICmpNe, v, mir::ConstInt::get(0));
        if (v->type()->isF32()) return b.createFCmp(mir::Op::FCmpOne, v, mir::ConstFloat::get(0.0f));
        return v;
    }

    mir::Value* castTo(mir::Value* v, mir::Type* to) {
        if (v->type() == to) return v;
        mir::IRBuilder b(curBB_);
        if (to->isF32()) {
            if (v->type()->isI1()) v = b.createZExt(v, mir::Type::getI32());
            if (v->type()->isInt()) return b.createSIToFP(v);
            return v;
        }
        if (to->isI32()) {
            if (v->type()->isI1()) return b.createZExt(v, mir::Type::getI32());
            if (v->type()->isF32()) return b.createFPToSI(v);
            return v;
        }
        if (to->isI1()) return toBool(v);
        if (to->isPtr()) return v;
        return v;
    }

    mir::Value* lowerAddr(HExpr* e) {
        if (e->kind == HExprKind::ArrayAddr) {
            HVar* v = e->var;
            mir::Value* base = vmap_[v];
            mir::Type* elemTy = lowerTy(v->type->isArray() ? v->type->elem() : v->type);
            mir::IRBuilder b(curBB_);
            if (v->firstDimEmpty) {
                base = b.createLoad(mir::Type::getPtr(elemTy), base);
            }
            if (e->indices.empty()) return base;

            std::vector<i64> strides;
            if (v->firstDimEmpty) {
                i64 total = 1; for (auto d : v->dims) total *= d;
                strides.push_back(total);
                for (size_t k = 0; k < v->dims.size(); k++) {
                    i64 s = 1;
                    for (size_t j = k + 1; j < v->dims.size(); j++) s *= v->dims[j];
                    strides.push_back(s);
                }
            } else {
                for (size_t k = 0; k < v->dims.size(); k++) {
                    i64 s = 1;
                    for (size_t j = k + 1; j < v->dims.size(); j++) s *= v->dims[j];
                    strides.push_back(s);
                }
            }
            mir::Value* flat = nullptr;
            for (size_t k = 0; k < e->indices.size(); k++) {
                mir::Value* idx = lowerExpr(e->indices[k]);
                idx = castTo(idx, mir::Type::getI32());
                i64 s = (k < strides.size()) ? strides[k] : 1;
                mir::Value* c = (s == 1) ? idx : b.createMul(idx, mir::ConstInt::get(static_cast<i32>(s)));
                flat = flat ? b.createAdd(flat, c) : c;
            }
            if (!flat) flat = mir::ConstInt::get(0);
            auto* gep = b.createGEP(elemTy, base);
            gep->addIndex(flat);
            return gep;
        }
        std::fprintf(stderr, "lowerAddr: unexpected kind\n");
        std::exit(1);
    }

    mir::Value* buildBinaryValue(HExpr* e, mir::Value* l, mir::Value* r) {
        mir::IRBuilder b(curBB_);
        switch (e->binOp) {
            case HBinOp::Add: return b.createAdd(l, r);
            case HBinOp::Sub: return b.createSub(l, r);
            case HBinOp::Mul: return b.createMul(l, r);
            case HBinOp::SDiv: return b.createSDiv(l, r);
            case HBinOp::SRem: return b.createSRem(l, r);
            case HBinOp::FAdd: return b.createFAdd(l, r);
            case HBinOp::FSub: return b.createFSub(l, r);
            case HBinOp::FMul: return b.createFMul(l, r);
            case HBinOp::FDiv: return b.createFDiv(l, r);
            case HBinOp::ILt: return b.createICmp(mir::Op::ICmpSlt, l, r);
            case HBinOp::ILe: return b.createICmp(mir::Op::ICmpSle, l, r);
            case HBinOp::IGt: return b.createICmp(mir::Op::ICmpSgt, l, r);
            case HBinOp::IGe: return b.createICmp(mir::Op::ICmpSge, l, r);
            case HBinOp::IEq: return b.createICmp(mir::Op::ICmpEq, l, r);
            case HBinOp::INe: return b.createICmp(mir::Op::ICmpNe, l, r);
            case HBinOp::FLt: return b.createFCmp(mir::Op::FCmpOlt, l, r);
            case HBinOp::FLe: return b.createFCmp(mir::Op::FCmpOle, l, r);
            case HBinOp::FGt: return b.createFCmp(mir::Op::FCmpOgt, l, r);
            case HBinOp::FGe: return b.createFCmp(mir::Op::FCmpOge, l, r);
            case HBinOp::FEq: return b.createFCmp(mir::Op::FCmpOeq, l, r);
            case HBinOp::FNe: return b.createFCmp(mir::Op::FCmpOne, l, r);
            case HBinOp::LAnd: return b.createAnd(toBool(l), toBool(r));
            case HBinOp::LOr: return b.createOr(toBool(l), toBool(r));
        }
        return l;
    }

    mir::Value* lowerExpr(HExpr* e) {
        switch (e->kind) {
            case HExprKind::IntLit:   return mir::ConstInt::get(e->constInt);
            case HExprKind::FloatLit: return mir::ConstFloat::get(e->constFloat);
            case HExprKind::StringLit: {
                char buf[32]; std::snprintf(buf, sizeof(buf), ".LC.%d", stringCounter_++);
                auto* gv = m_->createGlobal(buf,
                    mir::Type::getArray(mir::Type::getI1(), static_cast<i64>(e->stringVal.size()) + 1), true);
                gv->setStringLiteral(e->stringVal);
                gv->setHasNonZeroInit(true);
                return gv;
            }
            case HExprKind::ArrayAddr: {
                HVar* v = e->var;
                mir::Value* addr = lowerAddr(e);
                size_t totalDims = v->dims.size() + (v->firstDimEmpty ? 1 : 0);
                bool partial = v->isArray() && (e->indices.size() < totalDims);
                if (partial) return addr;
                if (v->isArray()) {
                    auto* ld = new mir::LoadInst(v->type->isArray() ? lowerTy(v->type->elem()) : lowerTy(v->type), addr);
                    curF_->trackInst(ld);
                    curBB_->append(ld);
                    return ld;
                }
                auto* ld = new mir::LoadInst(lowerTy(v->type), addr);
                curF_->trackInst(ld);
                curBB_->append(ld);
                return ld;
            }
            case HExprKind::Load: {
                auto* ld = new mir::LoadInst(lowerTy(e->type), lowerAddr(e->address));
                curF_->trackInst(ld);
                curBB_->append(ld);
                return ld;
            }
            case HExprKind::Unary: {
                mir::Value* op = lowerExpr(e->operand);
                mir::IRBuilder b(curBB_);
                switch (e->unOp) {
                    case HUnOp::INeg: return b.createNeg(op);
                    case HUnOp::FNeg: return b.createFNeg(op);
                    case HUnOp::LNot: return b.createLNot(toBool(op));
                }
                return op;
            }
            case HExprKind::Binary: {
                std::vector<HExpr*> spine;
                HExpr* cur = e;
                while (cur && cur->kind == HExprKind::Binary) {
                    spine.push_back(cur);
                    cur = cur->lhs;
                }
                mir::Value* acc = lowerExpr(cur);
                for (auto it = spine.rbegin(); it != spine.rend(); ++it) {
                    HExpr* node = *it;
                    mir::Value* rhs = lowerExpr(node->rhs);
                    acc = buildBinaryValue(node, acc, rhs);
                }
                return acc;
            }
            case HExprKind::Call: {
                auto* callee = e->callee ? fmap_[e->callee] : fByName_[e->calleeName];
                auto* call = new mir::CallInst(callee, lowerTy(e->type));
                curF_->trackInst(call);
                for (size_t i = 0; i < e->args.size(); i++) {
                    mir::Value* arg = lowerExpr(e->args[i]);
                    if (callee && i < callee->args().size()) {
                        arg = castTo(arg, callee->args()[i]->type());
                    }
                    call->addArg(arg);
                }
                curBB_->append(call);
                return call;
            }
            case HExprKind::Cast:
                return castTo(lowerExpr(e->operand), lowerTy(e->type));
            case HExprKind::SelectBool:
                return toBool(lowerExpr(e->operand));
            case HExprKind::VarRef: {
                auto it = vmap_.find(e->var);
                if (it != vmap_.end()) {
                    auto* ld = new mir::LoadInst(lowerTy(e->type), it->second);
                    curF_->trackInst(ld);
                    curBB_->append(ld);
                    return ld;
                }
                return mir::ConstInt::get(0);
            }
        }
        return nullptr;
    }

    void lowerAffineFor(HStmt* s) {
        // Lower affine.for to a regular counted loop: for i = lb to ub step step.
        // Create loop header, body, and latch blocks.
        mir::IRBuilder b(curBB_);
        auto* preheader = curBB_;
        auto* header = curF_->createBlock("affine.hdr");
        auto* body = curF_->createBlock("affine.body");
        auto* latch = curF_->createBlock("affine.latch");
        auto* exit = curF_->createBlock("affine.exit");

        // Init loop var in preheader
        mir::Value* iv = b.createStore(mir::ConstInt::get(static_cast<i32>(s->lowerBound)),
                                       vmap_[s->loopVar]);
        b.createBr(header);

        // Header: check condition i < ub
        auto* ivLd = new mir::LoadInst(lowerTy(s->loopVar->type), vmap_[s->loopVar]);
        curF_->trackInst(ivLd);
        header->append(ivLd);
        mir::Value* bound = mir::ConstInt::get(static_cast<i32>(s->upperBound));
        auto* cmp = b.createICmp(mir::Op::ICmpSlt, ivLd, bound);
        b.createCondBr(cmp, body, exit);

        // Body: execute loop body statements, then branch to latch
        curBB_ = body;
        lowerStmt(s->body);
        if (!curBB_->terminator())
            mir::IRBuilder(curBB_).createBr(latch);

        // Latch: increment loop var i += step
        {
            mir::IRBuilder lb(latch);
            auto* ivLd2 = new mir::LoadInst(lowerTy(s->loopVar->type), vmap_[s->loopVar]);
            curF_->trackInst(ivLd2);
            latch->append(ivLd2);
            auto* inc = lb.createAdd(ivLd2, mir::ConstInt::get(static_cast<i32>(s->step)));
            lb.createStore(inc, vmap_[s->loopVar]);
            lb.createBr(header);
        }

        curBB_ = exit;
    }

    void lowerAffineLoad(HStmt* s) {
        // Lower to a GEP + Load using the affine access map.
        mir::Value* base = vmap_[s->buffer];
        // Compute address from access indices via simple GEP chain.
        mir::Value* addr = base;
        if (!s->accessIndices.empty()) {
            mir::IRBuilder b(curBB_);
            mir::Type* elemTy = lowerTy(s->buffer->type->elem());
            auto* gep = b.createGEP(elemTy, base);
            for (auto* idx : s->accessIndices) gep->addIndex(lowerExpr(idx));
            addr = gep;
        }
        auto* ld = new mir::LoadInst(lowerTy(s->lhs->type), addr);
        curF_->trackInst(ld);
        curBB_->append(ld);
        vmap_[s->lhs->var] = ld;
    }

    void lowerAffineStore(HStmt* s) {
        // Lower to a GEP + Store using the affine access map.
        mir::Value* base = vmap_[s->buffer];
        mir::Value* addr = base;
        if (!s->accessIndices.empty()) {
            mir::IRBuilder b(curBB_);
            mir::Type* elemTy = lowerTy(s->buffer->type->elem());
            auto* gep = b.createGEP(elemTy, base);
            for (auto* idx : s->accessIndices) gep->addIndex(lowerExpr(idx));
            addr = gep;
        }
        mir::Value* val = lowerExpr(s->storedValue);
        auto* st = new mir::StoreInst(val, addr);
        curF_->trackInst(st);
        curBB_->append(st);
    }
};

} // namespace

std::unique_ptr<mir::Module> HIRToMIRLowering::lower(hir::HModule& module,
                                                     const std::string& moduleName) const {
    Lowerer lowerer(module);
    return lowerer.run(moduleName);
}

} } // namespace sycc::codegen
