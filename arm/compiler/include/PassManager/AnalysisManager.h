#pragma once

#include "PassManager/Pass.h"
#include "Common/ADT.h"
#include <memory>
#include <typeindex>
#include <unordered_map>

namespace sycc { namespace mir {

// ==========================================================================
// AnalysisManager — manages analysis instances and caches results.
// Supports PreservedAnalyses-based selective invalidation via ID→TI mapping.
// ==========================================================================
class AnalysisManager {
public:
    // --- Registration ---
    template <class A>
    void registerFunctionAnalysis(std::unique_ptr<A> a) {
        auto ti = std::type_index(typeid(A));
        fAnalyses_[ti] = std::move(a);
        idToTI_.emplace(A::ID, ti);
    }

    template <class A>
    void registerModuleAnalysis(std::unique_ptr<A> a) {
        auto ti = std::type_index(typeid(A));
        mAnalyses_[ti] = std::move(a);
        idToTI_.emplace(A::ID, ti);
    }

    template <class A>
    void registerAnalysis() {
        registerFunctionAnalysis<A>(std::make_unique<A>());
    }

    // --- Result retrieval ---
    template <class A>
    typename A::Result* getFunctionResult(Function& f) {
        auto key = std::make_pair(&f, std::type_index(typeid(A)));
        auto it = fCache_.find(key);
        if (it != fCache_.end())
            return reinterpret_cast<typename A::Result*>(it->second.get());
        auto itA = fAnalyses_.find(std::type_index(typeid(A)));
        if (itA == fAnalyses_.end()) return nullptr;
        auto result = itA->second->run(f, *this);
        auto* raw = result.get();
        fCache_[key] = result;
        return reinterpret_cast<typename A::Result*>(raw);
    }

    template <class A>
    typename A::Result* getModuleResult(Module& m) {
        auto key = std::type_index(typeid(A));
        auto it = mCache_.find(key);
        if (it != mCache_.end())
            return reinterpret_cast<typename A::Result*>(it->second.get());
        auto itA = mAnalyses_.find(key);
        if (itA == mAnalyses_.end()) return nullptr;
        auto result = itA->second->run(m, *this);
        auto* raw = result.get();
        mCache_[key] = result;
        return reinterpret_cast<typename A::Result*>(raw);
    }

    template <class A>
    typename A::Result& getResult(Function& f) {
        return *getFunctionResult<A>(f);
    }

    template <class A>
    typename A::Result& getResult(Module& m) {
        return *getModuleResult<A>(m);
    }

    // --- Invalidation ---
    void invalidateAll() { fCache_.clear(); mCache_.clear(); }

    void invalidateFunction(Function& f) {
        for (auto it = fCache_.begin(); it != fCache_.end();) {
            if (it->first.first == &f) it = fCache_.erase(it);
            else ++it;
        }
    }

    // Selective invalidation: only invalidate analyses NOT in preserved set.
    void invalidate(const PreservedAnalyses& pa) {
        if (pa.isAll()) return;

        // Collect type_indices of preserved analyses.
        DenseSet<TI> preservedTI;
        for (auto& [id, ti] : idToTI_) {
            if (pa.isPreservedID(id))
                preservedTI.insert(ti);
        }

        // Evict function cache entries whose analysis is NOT preserved.
        for (auto it = fCache_.begin(); it != fCache_.end();) {
            if (preservedTI.count(it->first.second) == 0)
                it = fCache_.erase(it);
            else
                ++it;
        }
        // Evict module cache entries whose analysis is NOT preserved.
        for (auto it = mCache_.begin(); it != mCache_.end();) {
            if (preservedTI.count(it->first) == 0)
                it = mCache_.erase(it);
            else
                ++it;
        }
    }

private:
    using TI = std::type_index;

    DenseMap<TI, std::unique_ptr<FunctionAnalysisBase>> fAnalyses_;
    DenseMap<TI, std::unique_ptr<ModuleAnalysisBase>> mAnalyses_;

    // Maps analysis ID (void*) → type_index for selective invalidation.
    std::unordered_map<const void*, TI> idToTI_;

    struct PairHash {
        size_t operator()(const std::pair<Function*, TI>& p) const noexcept {
            return std::hash<Function*>()(p.first) ^ p.second.hash_code();
        }
    };

    std::unordered_map<std::pair<Function*, TI>, std::shared_ptr<void>, PairHash> fCache_;
    std::unordered_map<TI, std::shared_ptr<void>> mCache_;
};

} } // namespace sycc::mir
