#pragma once

#include "MIR/MIRUser.h"

namespace sycc { namespace mir {

class BasicBlock;
class Function;

enum class Op : u8 {
    Add, Sub, Mul, SDiv, SRem,
    FAdd, FSub, FMul, FDiv,
    Shl, AShr, LShr, And, Or, Xor,
    ICmpEq, ICmpNe, ICmpSlt, ICmpSle, ICmpSgt, ICmpSge,
    FCmpOeq, FCmpOne, FCmpOlt, FCmpOle, FCmpOgt, FCmpOge,
    SIToFP, FPToSI, ZExt, Trunc, BitCast,
    Alloca, Load, Store, GEP,
    Br, CondBr, Ret,
    Phi, Select,
    Call,
    Neg, FNeg, LNot,
    VLoad, VStore, VAdd, VSub, VMul, VFAdd, VFMul, VDup, VExtract
};

const char* opName(Op o);
bool opIsTerminator(Op o);
bool opHasResult(Op o, Type* ty);
bool opHasSideEffect(Op o);
bool opIsPureArith(Op o);
bool opIsCompare(Op o);

struct SourceLoc {
    int line = 0;
    int col = 0;
    bool valid() const { return line > 0; }
};

class Instruction : public User {
public:
    Op op() const { return op_; }
    BasicBlock* parent() const { return parent_; }
    void setParent(BasicBlock* bb) { parent_ = bb; }
    Instruction* next() const { return next_; }
    Instruction* prev() const { return prev_; }
    bool isTerminator() const { return opIsTerminator(op_); }
    bool hasResult() const { return !type()->isVoid(); }
    void removeFromParent();
    void eraseFromParent();

    SourceLoc loc() const { return loc_; }
    void setLoc(SourceLoc l) { loc_ = l; }
    void setLoc(int line, int col) { loc_ = {line, col}; }

    static bool classof(const Value* v) { return v->vkind() == ValKind::Instruction; }

protected:
    Instruction(Op op, Type* resultTy) : User(ValKind::Instruction, resultTy), op_(op) {}
    Op op_;
    BasicBlock* parent_ = nullptr;
    Instruction* prev_ = nullptr;
    Instruction* next_ = nullptr;
    SourceLoc loc_;
    friend class BasicBlock;
};

class PhiInst : public Instruction {
public:
    explicit PhiInst(Type* t) : Instruction(Op::Phi, t) {}
    void addIncoming(Value* v, BasicBlock* b);
    unsigned numIncoming() const { return operands_.size() / 2; }
    Value* incomingValue(unsigned i) const { return operands_[2 * i]; }
    BasicBlock* incomingBlock(unsigned i) const;
    void setIncomingValue(unsigned i, Value* v) { setOperand(2 * i, v); }
    void removeIncoming(unsigned i);
};

class AllocaInst : public Instruction {
public:
    explicit AllocaInst(Type* allocated)
        : Instruction(Op::Alloca, Type::getPtr(allocated)), allocated_(allocated) {}
    Type* allocatedType() const { return allocated_; }

private:
    Type* allocated_;
};

class LoadInst : public Instruction {
public:
    LoadInst(Type* retTy, Value* ptr) : Instruction(Op::Load, retTy) { appendOperand(ptr); }
    Value* pointer() const { return operand(0); }
};

class StoreInst : public Instruction {
public:
    StoreInst(Value* val, Value* ptr) : Instruction(Op::Store, Type::getVoid()) {
        appendOperand(val);
        appendOperand(ptr);
    }
    Value* value() const { return operand(0); }
    Value* pointer() const { return operand(1); }
};

class GEPInst : public Instruction {
public:
    GEPInst(Type* sourceTy, Value* base)
        : Instruction(Op::GEP, Type::getPtr(sourceTy)), sourceTy_(sourceTy) {
        appendOperand(base);
    }
    Type* sourceType() const { return sourceTy_; }
    Value* base() const { return operand(0); }
    void addIndex(Value* idx) { appendOperand(idx); }
    unsigned numIndices() const { return numOperands() - 1; }
    Value* index(unsigned i) const { return operand(1 + i); }

private:
    Type* sourceTy_;
};

class CallInst : public Instruction {
public:
    CallInst(Function* callee, Type* retTy);
    Function* callee() const { return callee_; }
    void addArg(Value* v) { appendOperand(v); }
    unsigned numArgs() const { return numOperands(); }
    Value* arg(unsigned i) const { return operand(i); }

private:
    Function* callee_;
};

class CondBrInst : public Instruction {
public:
    CondBrInst(Value* cond, BasicBlock* t, BasicBlock* f);
    Value* condition() const { return operand(0); }
    BasicBlock* trueDest() const;
    BasicBlock* falseDest() const;
    void setTrueDest(BasicBlock* b);
    void setFalseDest(BasicBlock* b);
};

class BrInst : public Instruction {
public:
    explicit BrInst(BasicBlock* dest);
    BasicBlock* dest() const;
    void setDest(BasicBlock* b);
};

class RetInst : public Instruction {
public:
    explicit RetInst(Value* v);
    bool hasValue() const { return numOperands() == 1; }
    Value* value() const { return operand(0); }
};

class SelectInst : public Instruction {
public:
    SelectInst(Type* t, Value* cond, Value* a, Value* b) : Instruction(Op::Select, t) {
        appendOperand(cond);
        appendOperand(a);
        appendOperand(b);
    }
    Value* cond() const { return operand(0); }
    Value* trueVal() const { return operand(1); }
    Value* falseVal() const { return operand(2); }
};

class GenericInst : public Instruction {
public:
    GenericInst(Op op, Type* resultTy, Value* a) : Instruction(op, resultTy) { appendOperand(a); }
    GenericInst(Op op, Type* resultTy, Value* a, Value* b) : Instruction(op, resultTy) {
        appendOperand(a);
        appendOperand(b);
    }
};

} } // namespace sycc::mir
