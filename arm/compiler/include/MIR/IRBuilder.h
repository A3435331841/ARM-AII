#pragma once
#include "MIR/MIR.h"
namespace sycc { namespace mir {

class IRBuilder {
public:
    IRBuilder() = default;
    explicit IRBuilder(BasicBlock* bb) : bb_(bb) {}
    void setInsertPoint(BasicBlock* bb) { bb_ = bb; insertBefore_ = nullptr; }
    void setInsertPoint(BasicBlock* bb, Instruction* before) { bb_ = bb; insertBefore_ = before; }
    BasicBlock* insertBlock() const { return bb_; }

    template <class T, class... Args>
    T* create(Args&&... args) {
        T* inst = new T(std::forward<Args>(args)...);
        bb_->parent()->trackInst(inst);
        if (insertBefore_) bb_->insertBefore(insertBefore_, inst);
        else bb_->append(inst);
        return inst;
    }

    Value* createAdd(Value* a, Value* b)  { return create<GenericInst>(Op::Add,  Type::getI32(), a, b); }
    Value* createSub(Value* a, Value* b)  { return create<GenericInst>(Op::Sub,  Type::getI32(), a, b); }
    Value* createMul(Value* a, Value* b)  { return create<GenericInst>(Op::Mul,  Type::getI32(), a, b); }
    Value* createSDiv(Value* a, Value* b) { return create<GenericInst>(Op::SDiv, Type::getI32(), a, b); }
    Value* createSRem(Value* a, Value* b) { return create<GenericInst>(Op::SRem, Type::getI32(), a, b); }
    Value* createShl(Value* a, Value* b)  { return create<GenericInst>(Op::Shl,  Type::getI32(), a, b); }
    Value* createAShr(Value* a, Value* b) { return create<GenericInst>(Op::AShr, Type::getI32(), a, b); }
    Value* createAnd(Value* a, Value* b)  { return create<GenericInst>(Op::And,  Type::getI32(), a, b); }
    Value* createOr(Value* a, Value* b)   { return create<GenericInst>(Op::Or,   Type::getI32(), a, b); }
    Value* createXor(Value* a, Value* b)  { return create<GenericInst>(Op::Xor,  Type::getI32(), a, b); }

    Value* createFAdd(Value* a, Value* b) { return create<GenericInst>(Op::FAdd, Type::getF32(), a, b); }
    Value* createFSub(Value* a, Value* b) { return create<GenericInst>(Op::FSub, Type::getF32(), a, b); }
    Value* createFMul(Value* a, Value* b) { return create<GenericInst>(Op::FMul, Type::getF32(), a, b); }
    Value* createFDiv(Value* a, Value* b) { return create<GenericInst>(Op::FDiv, Type::getF32(), a, b); }

    Value* createNeg(Value* a)  { return create<GenericInst>(Op::Neg,  Type::getI32(), a); }
    Value* createFNeg(Value* a) { return create<GenericInst>(Op::FNeg, Type::getF32(), a); }
    Value* createLNot(Value* a) { return create<GenericInst>(Op::LNot, Type::getI1(),  a); }

    Value* createICmp(Op cmp, Value* a, Value* b) { return create<GenericInst>(cmp, Type::getI1(), a, b); }
    Value* createFCmp(Op cmp, Value* a, Value* b) { return create<GenericInst>(cmp, Type::getI1(), a, b); }

    Value* createSIToFP(Value* v)          { return create<GenericInst>(Op::SIToFP, Type::getF32(), v); }
    Value* createFPToSI(Value* v)          { return create<GenericInst>(Op::FPToSI, Type::getI32(), v); }
    Value* createZExt(Value* v, Type* to)  { return create<GenericInst>(Op::ZExt,  to, v); }
    Value* createTrunc(Value* v, Type* to) { return create<GenericInst>(Op::Trunc, to, v); }
    Value* createBitCast(Value* v, Type* to) { return create<GenericInst>(Op::BitCast, to, v); }

    AllocaInst* createAlloca(Type* t) { return create<AllocaInst>(t); }
    LoadInst*   createLoad(Type* ret, Value* p) { return create<LoadInst>(ret, p); }
    StoreInst*  createStore(Value* v, Value* p) { return create<StoreInst>(v, p); }
    GEPInst*    createGEP(Type* srcTy, Value* base) { return create<GEPInst>(srcTy, base); }

    BrInst* createBr(BasicBlock* d) { return create<BrInst>(d); }
    CondBrInst* createCondBr(Value* c, BasicBlock* t, BasicBlock* f) { return create<CondBrInst>(c, t, f); }
    RetInst* createRetVoid() { return create<RetInst>((Value*)nullptr); }
    RetInst* createRet(Value* v) { return create<RetInst>(v); }
    PhiInst* createPhi(Type* t) { return create<PhiInst>(t); }
    SelectInst* createSelect(Type* t, Value* c, Value* a, Value* b) { return create<SelectInst>(t, c, a, b); }
    CallInst* createCall(Function* callee, Type* rt) { return create<CallInst>(callee, rt); }

private:
    BasicBlock* bb_ = nullptr;
    Instruction* insertBefore_ = nullptr;
};

} } // namespace sycc::mir
