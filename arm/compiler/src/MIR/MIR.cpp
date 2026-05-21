#include "MIR/MIR.h"
#include <algorithm>
#include <cstring>
#include <cstdio>
#include <unordered_map>

namespace sycc { namespace mir {

// ---- Type interning ----
namespace {
Type* gVoid=nullptr; Type* gI1=nullptr; Type* gI32=nullptr; Type* gF32=nullptr;
std::vector<std::unique_ptr<Type>> gOwned;
std::unordered_map<Type*, Type*> gPtrCache;
struct ArrKey { Type* e; i64 n;
    bool operator==(const ArrKey& o) const { return e == o.e && n == o.n; } };
struct ArrKeyHash { size_t operator()(const ArrKey& k) const noexcept {
    return std::hash<void*>()(k.e) ^ std::hash<i64>()(k.n); } };
std::unordered_map<ArrKey, Type*, ArrKeyHash> gArrCache;
Type* own(Type* t) { gOwned.emplace_back(t); return t; }
}

Type* Type::getVoid() { if (!gVoid) gVoid = own(new Type(TyKind::Void)); return gVoid; }
Type* Type::getI1()   { if (!gI1)   gI1   = own(new Type(TyKind::I1));   return gI1; }
Type* Type::getI32()  { if (!gI32)  gI32  = own(new Type(TyKind::I32));  return gI32; }
Type* Type::getF32()  { if (!gF32)  gF32  = own(new Type(TyKind::F32));  return gF32; }
Type* Type::getPtr(Type* p) {
    auto it = gPtrCache.find(p);
    if (it != gPtrCache.end()) return it->second;
    Type* t = own(new Type(TyKind::Ptr, p, 0));
    gPtrCache[p] = t;
    return t;
}
Type* Type::getArray(Type* e, i64 n) {
    ArrKey k{e, n};
    auto it = gArrCache.find(k);
    if (it != gArrCache.end()) return it->second;
    Type* t = own(new Type(TyKind::Array, e, n));
    gArrCache[k] = t;
    return t;
}

i64 Type::sizeBytes() const {
    switch (kind_) {
        case TyKind::Void: return 0;
        case TyKind::I1:   return 1;
        case TyKind::I32:  return 4;
        case TyKind::F32:  return 4;
        case TyKind::Ptr:  return 8;
        case TyKind::Array: return arrLen_ * pointee_->sizeBytes();
    }
    return 0;
}
std::string Type::str() const {
    switch (kind_) {
        case TyKind::Void: return "void";
        case TyKind::I1:   return "i1";
        case TyKind::I32:  return "i32";
        case TyKind::F32:  return "float";
        case TyKind::Ptr:  return pointee_->str() + "*";
        case TyKind::Array: return "[" + std::to_string(arrLen_) + " x " + pointee_->str() + "]";
    }
    return "?";
}

// ---- Value ----
void Value::addUser(User* u) { users_.push_back(u); }
void Value::removeUser(User* u) {
    auto it = std::find(users_.begin(), users_.end(), u);
    if (it != users_.end()) users_.erase(it);
}
void Value::replaceAllUsesWith(Value* other) {
    if (this == other) return;
    auto copy = users_;
    for (auto* u : copy) {
        for (unsigned i = 0; i < u->numOperands(); i++) {
            if (u->operand(i) == this) u->setOperand(i, other);
        }
    }
}
std::string Value::printName() const {
    if (!name_.empty()) return "%" + name_;
    char buf[24]; std::snprintf(buf, sizeof(buf), "%%_%p", (const void*)this);
    return buf;
}

// ---- Constants ----
namespace {
std::unordered_map<i32, std::unique_ptr<ConstInt>> gCI;
std::unique_ptr<ConstInt> gTrue, gFalse;
std::unordered_map<u32, std::unique_ptr<ConstFloat>> gCF;
std::unordered_map<Type*, std::unique_ptr<UndefValue>> gUndef;
std::vector<std::unique_ptr<ConstStringLit>> gStrs;
}
ConstInt* ConstInt::get(i32 v) {
    auto it = gCI.find(v);
    if (it != gCI.end()) return it->second.get();
    auto u = std::unique_ptr<ConstInt>(new ConstInt(v, Type::getI32()));
    auto* raw = u.get();
    gCI[v] = std::move(u);
    return raw;
}
ConstInt* ConstInt::getBool(bool v) {
    if (v) { if (!gTrue) gTrue.reset(new ConstInt(1, Type::getI1())); return gTrue.get(); }
    if (!gFalse) gFalse.reset(new ConstInt(0, Type::getI1()));
    return gFalse.get();
}
ConstFloat* ConstFloat::get(f32 v) {
    u32 b; std::memcpy(&b, &v, 4);
    auto it = gCF.find(b);
    if (it != gCF.end()) return it->second.get();
    auto u = std::unique_ptr<ConstFloat>(new ConstFloat(v));
    auto* raw = u.get();
    gCF[b] = std::move(u);
    return raw;
}
ConstStringLit* ConstStringLit::get(std::string s) {
    gStrs.emplace_back(new ConstStringLit(std::move(s)));
    return gStrs.back().get();
}
UndefValue* UndefValue::get(Type* t) {
    auto it = gUndef.find(t);
    if (it != gUndef.end()) return it->second.get();
    auto u = std::unique_ptr<UndefValue>(new UndefValue(t));
    auto* raw = u.get();
    gUndef[t] = std::move(u);
    return raw;
}

// ---- User ----
User::~User() {
    clearOperands();
}
void User::setOperand(unsigned i, Value* v) {
    if (operands_[i] == v) return;
    if (operands_[i]) operands_[i]->removeUser(this);
    operands_[i] = v;
    if (v) v->addUser(this);
}
void User::appendOperand(Value* v) {
    operands_.push_back(v);
    if (v) v->addUser(this);
}
void User::dropOperand(unsigned i) {
    if (operands_[i]) operands_[i]->removeUser(this);
    operands_.erase(operands_.begin() + i);
}
void User::clearOperands() {
    while (!operands_.empty()) dropOperand(operands_.size() - 1);
}
void User::abandonOperands() {
    operands_.clear();
}

// ---- Opcodes ----
const char* opName(Op o) {
    switch (o) {
#define C(X) case Op::X: return #X;
        C(Add) C(Sub) C(Mul) C(SDiv) C(SRem)
        C(FAdd) C(FSub) C(FMul) C(FDiv)
        C(Shl) C(AShr) C(LShr) C(And) C(Or) C(Xor)
        C(ICmpEq) C(ICmpNe) C(ICmpSlt) C(ICmpSle) C(ICmpSgt) C(ICmpSge)
        C(FCmpOeq) C(FCmpOne) C(FCmpOlt) C(FCmpOle) C(FCmpOgt) C(FCmpOge)
        C(SIToFP) C(FPToSI) C(ZExt) C(Trunc) C(BitCast)
        C(Alloca) C(Load) C(Store) C(GEP)
        C(Br) C(CondBr) C(Ret)
        C(Phi) C(Select) C(Call)
        C(Neg) C(FNeg) C(LNot)
        C(VLoad) C(VStore) C(VAdd) C(VSub) C(VMul) C(VFAdd) C(VFMul) C(VDup) C(VExtract)
#undef C
    }
    return "?";
}
bool opIsTerminator(Op o) {
    return o == Op::Br || o == Op::CondBr || o == Op::Ret;
}
bool opHasResult(Op o, Type* ty) {
    if (ty->isVoid()) return false;
    return true;
}
bool opHasSideEffect(Op o) {
    switch (o) {
        case Op::Store: case Op::Call: case Op::Alloca:
        case Op::VStore:
        case Op::Br: case Op::CondBr: case Op::Ret:
            return true;
        default: return false;
    }
}
bool opIsPureArith(Op o) {
    switch (o) {
        case Op::Add: case Op::Sub: case Op::Mul: case Op::SDiv: case Op::SRem:
        case Op::FAdd: case Op::FSub: case Op::FMul: case Op::FDiv:
        case Op::Shl: case Op::AShr: case Op::LShr:
        case Op::And: case Op::Or: case Op::Xor:
        case Op::Neg: case Op::FNeg: case Op::LNot:
        case Op::SIToFP: case Op::FPToSI: case Op::ZExt: case Op::Trunc: case Op::BitCast:
            return true;
        default: return false;
    }
}
bool opIsCompare(Op o) {
    return (o >= Op::ICmpEq && o <= Op::FCmpOge);
}

// ---- Instruction list ----
void BasicBlock::append(Instruction* i) {
    i->setParent(this);
    if (!first_) first_ = last_ = i;
    else { i->prev_ = last_; last_->next_ = i; last_ = i; }
}
void BasicBlock::prepend(Instruction* i) {
    i->setParent(this);
    if (!first_) first_ = last_ = i;
    else { i->next_ = first_; first_->prev_ = i; first_ = i; }
}
void BasicBlock::insertBefore(Instruction* before, Instruction* i) {
    i->setParent(this);
    if (!before) { append(i); return; }
    i->prev_ = before->prev_;
    i->next_ = before;
    if (before->prev_) before->prev_->next_ = i;
    else first_ = i;
    before->prev_ = i;
}
void BasicBlock::insertAfter(Instruction* after, Instruction* i) {
    i->setParent(this);
    if (!after) { prepend(i); return; }
    i->next_ = after->next_;
    i->prev_ = after;
    if (after->next_) after->next_->prev_ = i;
    else last_ = i;
    after->next_ = i;
}
void BasicBlock::removeInst(Instruction* i) {
    if (i->prev_) i->prev_->next_ = i->next_; else first_ = i->next_;
    if (i->next_) i->next_->prev_ = i->prev_; else last_ = i->prev_;
    i->prev_ = i->next_ = nullptr;
    i->setParent(nullptr);
}

SmallVector<BasicBlock*> BasicBlock::successors() const {
    SmallVector<BasicBlock*> r;
    auto* t = terminator();
    if (!t) return r;
    if (t->op() == Op::Br) {
        r.push_back(static_cast<BrInst*>(t)->dest());
    } else if (t->op() == Op::CondBr) {
        auto* cb = static_cast<CondBrInst*>(t);
        r.push_back(cb->trueDest());
        r.push_back(cb->falseDest());
    }
    return r;
}
SmallVector<BasicBlock*> BasicBlock::predecessors() const {
    SmallVector<BasicBlock*> r;
    if (!parent_) return r;
    for (auto& bb : parent_->blocks()) {
        for (auto* s : bb->successors()) if (s == this) { r.push_back(bb.get()); break; }
    }
    return r;
}

void Instruction::removeFromParent() { if (parent_) parent_->removeInst(this); }
void Instruction::eraseFromParent() { removeFromParent(); }

// ---- Phi / Branch / Ret helpers ----
void PhiInst::addIncoming(Value* v, BasicBlock* b) {
    appendOperand(v); appendOperand(b);
}
BasicBlock* PhiInst::incomingBlock(unsigned i) const {
    return static_cast<BasicBlock*>(operands_[2*i + 1]);
}
void PhiInst::removeIncoming(unsigned i) {
    dropOperand(2*i + 1); dropOperand(2*i);
}
CondBrInst::CondBrInst(Value* c, BasicBlock* t, BasicBlock* f)
    : Instruction(Op::CondBr, Type::getVoid()) {
    appendOperand(c); appendOperand(t); appendOperand(f);
}
BasicBlock* CondBrInst::trueDest() const { return static_cast<BasicBlock*>(operands_[1]); }
BasicBlock* CondBrInst::falseDest() const { return static_cast<BasicBlock*>(operands_[2]); }
void CondBrInst::setTrueDest(BasicBlock* b) { setOperand(1, b); }
void CondBrInst::setFalseDest(BasicBlock* b) { setOperand(2, b); }

BrInst::BrInst(BasicBlock* d) : Instruction(Op::Br, Type::getVoid()) { appendOperand(d); }
BasicBlock* BrInst::dest() const { return static_cast<BasicBlock*>(operands_[0]); }
void BrInst::setDest(BasicBlock* b) { setOperand(0, b); }

RetInst::RetInst(Value* v) : Instruction(Op::Ret, Type::getVoid()) { if (v) appendOperand(v); }
CallInst::CallInst(Function* c, Type* t) : Instruction(Op::Call, t), callee_(c) {}

// ---- GlobalVariable ----
GlobalVariable::GlobalVariable(Type* vt, std::string nm, bool isC, Module* p)
    : Value(ValKind::GlobalVar, Type::getPtr(vt)), valueType_(vt), isConst_(isC), parent_(p) {
    name_ = std::move(nm);
}

// ---- Function / Module ----
Function::~Function() {
    // Teardown does not need use-lists to stay coherent. Just abandon operand
    // arrays so later Instruction/User destructors do not walk across other
    // MIR objects that may already be in destruction.
    for (auto& inst : insts_) {
        if (inst) inst->abandonOperands();
    }
}

BasicBlock* Function::createBlock(std::string nm) {
    auto bb = std::make_unique<BasicBlock>(this, std::move(nm));
    auto* raw = bb.get();
    blocks_.push_back(std::move(bb));
    return raw;
}
BasicBlock* Function::createBlockFront(std::string nm) {
    auto bb = std::make_unique<BasicBlock>(this, std::move(nm));
    auto* raw = bb.get();
    blocks_.insert(blocks_.begin(), std::move(bb));
    return raw;
}
void Function::eraseBlock(BasicBlock* bb) {
    for (auto it = blocks_.begin(); it != blocks_.end(); ++it) {
        if (it->get() == bb) {
            blocks_.erase(it);
            return;
        }
    }
}
void Function::verify() const {
    for (auto& bb : blocks_) {
        int term = 0;
        for (auto* i = bb->first(); i; i = i->next()) {
            if (i->isTerminator()) term++;
        }
        if (term != 1) {
            fprintf(stderr, "verify(%s): bb %s has %d terminators\n",
                    name_.c_str(), bb->name().c_str(), term);
        }
    }
}
Function* Module::createFunction(std::string nm, Type* retTy) {
    auto f = std::make_unique<Function>(this, std::move(nm), retTy);
    auto* raw = f.get();
    funcs_.push_back(std::move(f));
    return raw;
}
Module::~Module() {
    // Destroy functions before globals so operand cleanup can still touch
    // GlobalVariable use-lists safely.
    funcs_.clear();
    globals_.clear();
}
Function* Module::getFunction(const std::string& n) const {
    for (auto& f : funcs_) if (f->name() == n) return f.get();
    return nullptr;
}
GlobalVariable* Module::createGlobal(std::string nm, Type* vt, bool isC) {
    auto g = std::make_unique<GlobalVariable>(vt, std::move(nm), isC, this);
    auto* raw = g.get();
    globals_.push_back(std::move(g));
    return raw;
}

} } // namespace sycc::mir
