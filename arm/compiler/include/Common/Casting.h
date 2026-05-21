#pragma once
// LLVM-style isa/cast/dyn_cast. Each participating class needs:
//   static bool classof(const Base*);
namespace sycc {
template<class T, class F> inline bool isa(const F* v) { return v && T::classof(v); }
template<class T, class F> inline T* cast(F* v) { return static_cast<T*>(v); }
template<class T, class F> inline const T* cast(const F* v) { return static_cast<const T*>(v); }
template<class T, class F> inline T* dyn_cast(F* v) {
    return (v && T::classof(v)) ? static_cast<T*>(v) : nullptr;
}
template<class T, class F> inline const T* dyn_cast(const F* v) {
    return (v && T::classof(v)) ? static_cast<const T*>(v) : nullptr;
}
} // namespace sycc
