#pragma once
#include <algorithm>
#include <cstdint>
#include <sstream>
#include <string>
#include <vector>
#include "ir/hir.h"
#include "ir/layer_kind.h"

// ============================================================
// Level 3: Loop Dialect — 显式循环
// ============================================================

namespace loop {

inline constexpr ir::LayerKind kLayer = ir::LayerKind::Loop;

struct CanonicalLoop {
    int header = -1;
    int preheader = -1;
    int latch = -1;
    int exit = -1;
    int body_entry = -1;
    int parent_header = -1;
    int depth = 1;
    int index_reg = -1;
    int index_addr_reg = -1;
    int init_reg = -1;
    int bound_reg = -1;
    int step_reg = -1;
    int step_imm = 0;
    int exact_trip_count = -1;
    int backedge_count = 0;
    bool is_counted = false;
    bool has_call_side_effect = false;
    bool has_memory_write = false;
    std::vector<int> latch_blocks;
    std::vector<int> exit_blocks;
    std::vector<int> region_blocks;
};

struct LoopFunctionView {
    hir::Function* function = nullptr;
    std::vector<CanonicalLoop> loops;
};

inline bool containsBlock(const CanonicalLoop& loop, int block) {
    return std::binary_search(loop.region_blocks.begin(), loop.region_blocks.end(), block);
}

inline std::string dumpLoopView(const LoopFunctionView& view) {
    std::ostringstream out;
    out << "LoopFunctionView(";
    out << (view.function ? view.function->name : "<null>");
    out << ") loops=" << view.loops.size();
    for (const auto& loop : view.loops) {
        out << "\n  loop header=" << loop.header
            << " depth=" << loop.depth
            << " parent=" << loop.parent_header
            << " preheader=" << loop.preheader
            << " latch=" << loop.latch
            << " latches=" << loop.latch_blocks.size()
            << " exit=" << loop.exit
            << " exits=" << loop.exit_blocks.size()
            << " blocks=" << loop.region_blocks.size()
            << " body_entry=" << loop.body_entry
            << " counted=" << (loop.is_counted ? "true" : "false");
        if (loop.is_counted) {
            out << " index_addr=" << loop.index_addr_reg
                << " step_imm=" << loop.step_imm
                << " trip=" << loop.exact_trip_count;
        }
        out << " writes=" << (loop.has_memory_write ? "true" : "false")
            << " calls=" << (loop.has_call_side_effect ? "true" : "false");
    }
    return out.str();
}

inline bool verifyLoopView(const LoopFunctionView& view) {
    if (!view.function) return false;
    const int blockCount = static_cast<int>(view.function->blocks.size());
    for (const auto& loop : view.loops) {
        if (loop.header < 0 || loop.header >= blockCount) return false;
        if (loop.depth <= 0) return false;
        if (loop.parent_header == loop.header) return false;
        if (loop.preheader >= blockCount || loop.latch >= blockCount ||
            loop.exit >= blockCount || loop.body_entry >= blockCount) {
            return false;
        }
        if (loop.body_entry < -1) return false;
        if (loop.backedge_count != static_cast<int>(loop.latch_blocks.size())) return false;
        if (loop.region_blocks.empty()) return false;
        if (!containsBlock(loop, loop.header)) return false;
        for (int block : loop.latch_blocks) {
            if (block < 0 || block >= blockCount) return false;
            if (!containsBlock(loop, block)) return false;
        }
        for (int block : loop.exit_blocks) {
            if (block < 0 || block >= blockCount) return false;
            if (containsBlock(loop, block)) return false;
        }
    }
    return true;
}

} // namespace loop
