#pragma once

#include <type_traits>
#include <utility>

namespace sycc {

template <class T>
constexpr T&& forwardLike(std::remove_reference_t<T>& value) noexcept {
    return static_cast<T&&>(value);
}

} // namespace sycc
