#pragma once

#include "opt/pass.h"
#include "ir/hir.h"

#include <map>
#include <memory>
#include <utility>

class AnalysisResult {
public:
    virtual ~AnalysisResult() = default;
};

class AnalysisManager {
public:
    AnalysisManager() = default;

    void clearFunctionState();
    void invalidate(AnalysisKey keys);

    template<typename T>
    T& get(hir::Function& func) {
        touchFunction(func);
        auto key = T::key();
        auto it = cache_.find(key);
        if (it == cache_.end()) {
            auto result = std::make_unique<T>();
            result->analyze(func);
            auto* raw = result.get();
            cache_[key] = std::move(result);
            return *raw;
        }
        return *static_cast<T*>(it->second.get());
    }

    template<typename T, typename Dep1>
    T& getWithDep(hir::Function& func, Dep1& dep1) {
        touchFunction(func);
        auto key = T::key();
        auto it = cache_.find(key);
        if (it == cache_.end()) {
            auto result = std::make_unique<T>();
            result->analyze(func, dep1);
            auto* raw = result.get();
            cache_[key] = std::move(result);
            return *raw;
        }
        return *static_cast<T*>(it->second.get());
    }

    template<typename T, typename Dep1, typename Dep2>
    T& getWithDep(hir::Function& func, Dep1& dep1, Dep2& dep2) {
        touchFunction(func);
        auto key = T::key();
        auto it = cache_.find(key);
        if (it == cache_.end()) {
            auto result = std::make_unique<T>();
            result->analyze(func, dep1, dep2);
            auto* raw = result.get();
            cache_[key] = std::move(result);
            return *raw;
        }
        return *static_cast<T*>(it->second.get());
    }

private:
    void touchFunction(hir::Function& func);

    hir::Function* current_func_ = nullptr;
    std::map<AnalysisKey, std::unique_ptr<AnalysisResult>> cache_;
};
