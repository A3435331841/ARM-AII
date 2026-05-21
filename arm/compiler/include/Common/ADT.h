#pragma once
// Thin wrappers matching LLVM's SmallVector / StringRef / DenseMap interface
// but backed by std:: for simplicity. This lets us write plan-style code while
// keeping the v3 codebase self-contained.
#include <vector>
#include <string>
#include <string_view>
#include <unordered_map>
#include <unordered_set>
#include <utility>

namespace sycc {

template <class T, size_t = 4>
class SmallVector : public std::vector<T> {
public:
    using std::vector<T>::vector;
    using std::vector<T>::push_back;
    bool contains(const T& v) const {
        for (auto& x : *this) if (x == v) return true;
        return false;
    }
    void pushBack(const T& v) { this->push_back(v); }
    void pushBack(T&& v) { this->push_back(std::move(v)); }
};

using StringRef = std::string_view;

template <class K, class V>
using DenseMap = std::unordered_map<K, V>;

template <class K>
using DenseSet = std::unordered_set<K>;

} // namespace sycc
