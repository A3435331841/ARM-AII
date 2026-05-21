#include "analysis/analysis_manager.h"

void AnalysisManager::clearFunctionState() {
    current_func_ = nullptr;
    cache_.clear();
}

void AnalysisManager::invalidate(AnalysisKey keys) {
    if (keys == AnalysisKey::None) return;

    for (auto it = cache_.begin(); it != cache_.end();) {
        if (hasFlag(keys, it->first)) {
            it = cache_.erase(it);
        } else {
            ++it;
        }
    }
}

void AnalysisManager::touchFunction(hir::Function& func) {
    if (current_func_ == &func) return;
    current_func_ = &func;
    cache_.clear();
}
