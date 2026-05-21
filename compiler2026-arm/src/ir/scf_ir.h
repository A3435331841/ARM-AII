#pragma once
#include <sstream>
#include <string>
#include <vector>
#include "ir/affine_ir.h"
#include "ir/layer_kind.h"

namespace scf {

inline constexpr ir::LayerKind kLayer = ir::LayerKind::SCF;

struct SCFRegion {
    int entry = -1;
    int exit = -1;
};

struct SCFFunctionView {
    hir::Function* function = nullptr;
    affine::AffineFunctionView* affine_view = nullptr;
    std::vector<SCFRegion> regions;
};

inline std::string dumpSCFView(const SCFFunctionView& view) {
    std::ostringstream out;
    out << "SCFFunctionView(";
    out << (view.function ? view.function->name : "<null>");
    out << ") regions=" << view.regions.size();
    for (const auto& region : view.regions) {
        out << "\n  region entry=" << region.entry
            << " exit=" << region.exit;
    }
    return out.str();
}

inline bool verifySCFView(const SCFFunctionView& view) {
    if (!view.function || !view.affine_view) return false;
    for (const auto& region : view.regions) {
        if (region.entry < -1 || region.exit < -1) return false;
    }
    return true;
}

} // namespace scf
