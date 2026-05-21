#pragma once

#include "Common/Types.h"
#include <cstdint>
#include <string>

namespace sycc { namespace hir {

enum class HTyKind : uint8_t { Void, I1, I32, F32, Ptr, Array };

class HType {
public:
    static HType* getVoid();
    static HType* getI1();
    static HType* getI32();
    static HType* getF32();
    static HType* getPtr(HType* elem);
    static HType* getArray(HType* elem, i64 n);

    HTyKind kind() const { return kind_; }
    bool isVoid() const { return kind_ == HTyKind::Void; }
    bool isI1() const { return kind_ == HTyKind::I1; }
    bool isI32() const { return kind_ == HTyKind::I32; }
    bool isF32() const { return kind_ == HTyKind::F32; }
    bool isPtr() const { return kind_ == HTyKind::Ptr; }
    bool isArray() const { return kind_ == HTyKind::Array; }
    bool isInt() const { return kind_ == HTyKind::I1 || kind_ == HTyKind::I32; }
    HType* elem() const { return elem_; }
    i64 arrayLen() const { return arrLen_; }
    i64 sizeBytes() const;
    std::string str() const;

    HType(HTyKind k) : kind_(k) {}
    HType(HTyKind k, HType* e, i64 n) : kind_(k), elem_(e), arrLen_(n) {}

private:
    HTyKind kind_;
    HType* elem_ = nullptr;
    i64 arrLen_ = 0;
};

} } // namespace sycc::hir
