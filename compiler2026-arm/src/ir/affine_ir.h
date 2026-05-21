#pragma once
#include <sstream>
#include <string>
#include <vector>
#include "ir/layer_kind.h"
#include "ir/loop_ir.h"

namespace affine {

inline constexpr ir::LayerKind kLayer = ir::LayerKind::Affine;

struct AffineAccess {
    int addr_reg = -1;
    int loop_header = -1;
    int block_index = -1;
    int base_reg = -1;
    int index_reg = -1;
    int stride = 0;
    int stride_reg = -1;
    int offset = 0;
    bool valid = false;
};

struct AffineFunctionView {
    hir::Function* function = nullptr;
    loop::LoopFunctionView* loop_view = nullptr;
    std::vector<AffineAccess> accesses;
};

inline std::string dumpAffineView(const AffineFunctionView& view) {
    std::ostringstream out;
    out << "AffineFunctionView(";
    out << (view.function ? view.function->name : "<null>");
    out << ") accesses=" << view.accesses.size();
    for (const auto& access : view.accesses) {
        out << "\n  access addr=" << access.addr_reg
            << " loop=" << access.loop_header
            << " block=" << access.block_index
            << " base=" << access.base_reg
            << " index=" << access.index_reg
            << " stride=" << access.stride
            << " stride_reg=" << access.stride_reg
            << " offset=" << access.offset
            << " valid=" << (access.valid ? "true" : "false");
    }
    return out.str();
}

inline bool verifyAffineView(const AffineFunctionView& view) {
    if (!view.function || !view.loop_view) return false;
    for (const auto& access : view.accesses) {
        if (!access.valid) continue;
        if (access.addr_reg <= 0 || access.base_reg < 0 || access.loop_header < 0 || access.block_index < 0) {
            return false;
        }
        bool foundLoop = false;
        for (const auto& loop : view.loop_view->loops) {
            if (loop.header != access.loop_header) continue;
            foundLoop = true;
            if (!loop::containsBlock(loop, access.block_index)) return false;
            break;
        }
        if (!foundLoop) return false;
    }
    return true;
}

} // namespace affine
