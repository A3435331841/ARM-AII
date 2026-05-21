#pragma once
#include <cstddef>
#include <cstdint>
#include <cstdlib>
#include <new>
#include <vector>

namespace sycc {

// Simple bump allocator for nodes that outlive the compiler's pass-by-pass
// execution. Allocations are freed en masse when the allocator is destroyed.
class BumpAllocator {
public:
    BumpAllocator(size_t initSize = 16 * 1024) { grow(initSize); }
    ~BumpAllocator() {
        for (auto& c : chunks_) std::free(c.base);
    }
    BumpAllocator(const BumpAllocator&) = delete;
    BumpAllocator& operator=(const BumpAllocator&) = delete;

    void* allocate(size_t n, size_t align = 8) {
        if (chunks_.empty() || chunks_.back().used + align + n > chunks_.back().size) {
            grow(std::max<size_t>(n * 2, 64 * 1024));
        }
        auto& c = chunks_.back();
        size_t aligned = (c.used + align - 1) & ~(align - 1);
        void* p = c.base + aligned;
        c.used = aligned + n;
        return p;
    }

    template<class T, class... Args>
    T* create(Args&&... args) {
        void* p = allocate(sizeof(T), alignof(T));
        return new (p) T(std::forward<Args>(args)...);
    }

private:
    struct Chunk { uint8_t* base = nullptr; size_t used = 0; size_t size = 0; };
    std::vector<Chunk> chunks_;
    void grow(size_t s) {
        Chunk c; c.size = s; c.used = 0;
        c.base = static_cast<uint8_t*>(std::malloc(s));
        chunks_.push_back(c);
    }
};

} // namespace sycc
