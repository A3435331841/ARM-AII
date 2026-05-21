#pragma once

#include "Common/Types.h"
#include <string>

namespace sycc { namespace mir {

enum class TyKind : u8 { Void, I1, I32, F32, Ptr, Array };

class Type {
public:
    static Type* getVoid();
    static Type* getI1();
    static Type* getI32();
    static Type* getF32();
    static Type* getPtr(Type* pointee);
    static Type* getArray(Type* elem, i64 n);

    TyKind kind() const { return kind_; }
    bool isVoid() const { return kind_ == TyKind::Void; }
    bool isI1() const { return kind_ == TyKind::I1; }
    bool isI32() const { return kind_ == TyKind::I32; }
    bool isF32() const { return kind_ == TyKind::F32; }
    bool isPtr() const { return kind_ == TyKind::Ptr; }
    bool isArray() const { return kind_ == TyKind::Array; }
    bool isInt() const { return kind_ == TyKind::I1 || kind_ == TyKind::I32; }
    bool isFloat() const { return kind_ == TyKind::F32; }
    Type* pointee() const { return pointee_; }
    Type* elem() const { return pointee_; }
    i64 arrayLen() const { return arrLen_; }
    i64 sizeBytes() const;
    std::string str() const;

private:
    Type(TyKind k) : kind_(k) {}
    Type(TyKind k, Type* s, i64 n) : kind_(k), pointee_(s), arrLen_(n) {}
    TyKind kind_;
    Type* pointee_ = nullptr;
    i64 arrLen_ = 0;
};

} } // namespace sycc::mir
