#include "HIR/HIRType.h"
#include "Common/Debug.h"
#include <unordered_map>

namespace sycc { namespace hir {

namespace {
std::unordered_map<HType*, HType*> gPtrCache;
std::unordered_map<std::string, HType*> gArrCache;
}

HType* HType::getVoid() { static HType t(HTyKind::Void); return &t; }
HType* HType::getI1()   { static HType t(HTyKind::I1); return &t; }
HType* HType::getI32()  { static HType t(HTyKind::I32); return &t; }
HType* HType::getF32()  { static HType t(HTyKind::F32); return &t; }
HType* HType::getPtr(HType* e) {
    auto it = gPtrCache.find(e);
    if (it != gPtrCache.end()) return it->second;
    HType* t = new HType(HTyKind::Ptr, e, 0);
    gPtrCache[e] = t;
    return t;
}
HType* HType::getArray(HType* e, i64 n) {
    char buf[64]; std::snprintf(buf, sizeof(buf), "%p:%lld", (void*)e, (long long)n);
    std::string k = buf;
    auto it = gArrCache.find(k);
    if (it != gArrCache.end()) return it->second;
    HType* t = new HType(HTyKind::Array, e, n);
    gArrCache[k] = t;
    return t;
}
i64 HType::sizeBytes() const {
    switch (kind_) {
        case HTyKind::Void: return 0;
        case HTyKind::I1: return 1;
        case HTyKind::I32: return 4;
        case HTyKind::F32: return 4;
        case HTyKind::Ptr: return 8;
        case HTyKind::Array: return elem_->sizeBytes() * arrLen_;
    }
    return 0;
}
std::string HType::str() const {
    switch (kind_) {
        case HTyKind::Void: return "void";
        case HTyKind::I1: return "i1";
        case HTyKind::I32: return "i32";
        case HTyKind::F32: return "float";
        case HTyKind::Ptr: return elem_->str() + "*";
        case HTyKind::Array: return "[" + std::to_string(arrLen_) + " x " + elem_->str() + "]";
    }
    return "?";
}

} } // namespace sycc::hir
