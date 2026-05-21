#include "ir/loop_registry.h"

#include <unordered_map>

namespace loop {

static std::unordered_map<const hir::Function*, LoopFunctionView>& registry() {
    static std::unordered_map<const hir::Function*, LoopFunctionView> views;
    return views;
}

void setLoopView(hir::Function& func, const LoopFunctionView& view) {
    auto copy = view;
    copy.function = &func;
    registry()[&func] = std::move(copy);
}

const LoopFunctionView* getLoopView(const hir::Function& func) {
    auto it = registry().find(&func);
    if (it == registry().end()) return nullptr;
    return &it->second;
}

void clearLoopView(const hir::Function& func) {
    registry().erase(&func);
}

} // namespace loop
