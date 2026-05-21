#pragma once

#include "Common/ADT.h"
#include "MIR/MIRType.h"
#include <memory>
#include <string>
#include <vector>

namespace sycc { namespace mir {

class User;
class Function;
class Module;
class BasicBlock;

enum class ValKind : u8 {
    ConstInt, ConstFloat, ConstStringLit, Undef,
    Argument, GlobalVar, BasicBlock, Instruction
};

class Value {
public:
    ValKind vkind() const { return vkind_; }
    Type* type() const { return type_; }
    const std::string& name() const { return name_; }
    void setName(std::string n) { name_ = std::move(n); }
    const SmallVector<User*>& users() const { return users_; }
    void addUser(User* u);
    void removeUser(User* u);
    void replaceAllUsesWith(Value* other);
    std::string printName() const;

protected:
    Value(ValKind vk, Type* t) : vkind_(vk), type_(t) {}
    virtual ~Value() = default;
    ValKind vkind_;
    Type* type_;
    std::string name_;
    SmallVector<User*> users_;
    friend class Module;
};

class ConstInt : public Value {
public:
    i32 value() const { return val_; }
    static ConstInt* get(i32 v);
    static ConstInt* getBool(bool v);
    static bool classof(const Value* v) { return v->vkind() == ValKind::ConstInt; }

private:
    ConstInt(i32 v, Type* t) : Value(ValKind::ConstInt, t), val_(v) {}
    i32 val_;
};

class ConstFloat : public Value {
public:
    f32 value() const { return val_; }
    static ConstFloat* get(f32 v);
    static bool classof(const Value* v) { return v->vkind() == ValKind::ConstFloat; }

private:
    ConstFloat(f32 v) : Value(ValKind::ConstFloat, Type::getF32()), val_(v) {}
    f32 val_;
};

class ConstStringLit : public Value {
public:
    const std::string& str() const { return str_; }
    static ConstStringLit* get(std::string s);
    static bool classof(const Value* v) { return v->vkind() == ValKind::ConstStringLit; }

private:
    ConstStringLit(std::string s)
        : Value(ValKind::ConstStringLit, Type::getPtr(Type::getI1())),
          str_(std::move(s)) {}
    std::string str_;
};

class UndefValue : public Value {
public:
    static UndefValue* get(Type* t);
    static bool classof(const Value* v) { return v->vkind() == ValKind::Undef; }

private:
    UndefValue(Type* t) : Value(ValKind::Undef, t) {}
};

class Argument : public Value {
public:
    Argument(Type* t, Function* p, unsigned idx)
        : Value(ValKind::Argument, t), parent_(p), index_(idx) {}
    Function* parent() const { return parent_; }
    unsigned index() const { return index_; }
    static bool classof(const Value* v) { return v->vkind() == ValKind::Argument; }

private:
    Function* parent_;
    unsigned index_;
};

class GlobalVariable : public Value {
public:
    GlobalVariable(Type* valueType, std::string name, bool isConst, Module* parent);
    Type* valueType() const { return valueType_; }
    bool isConst() const { return isConst_; }
    Module* parent() const { return parent_; }
    void setIntInit(std::vector<i32> v) { intInit_ = std::move(v); hasInit_ = true; }
    void setFloatInit(std::vector<f32> v) { floatInit_ = std::move(v); hasInit_ = true; }
    bool hasInit() const { return hasInit_; }
    bool hasNonZeroInit() const { return hasNonZero_; }
    void setHasNonZeroInit(bool b) { hasNonZero_ = b; }
    const std::vector<i32>& intInit() const { return intInit_; }
    const std::vector<f32>& floatInit() const { return floatInit_; }
    bool isSymbolOnly() const { return isSymbolOnly_; }
    void setSymbolOnly(bool b) { isSymbolOnly_ = b; }
    bool isStringLiteral() const { return isStringLit_; }
    void setStringLiteral(std::string s) { isStringLit_ = true; stringLit_ = std::move(s); }
    const std::string& stringLit() const { return stringLit_; }
    static bool classof(const Value* v) { return v->vkind() == ValKind::GlobalVar; }

private:
    Type* valueType_;
    bool isConst_;
    Module* parent_;
    bool hasInit_ = false;
    bool hasNonZero_ = false;
    bool isSymbolOnly_ = false;
    bool isStringLit_ = false;
    std::vector<i32> intInit_;
    std::vector<f32> floatInit_;
    std::string stringLit_;
};

} } // namespace sycc::mir
