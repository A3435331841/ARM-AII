#include "analysis/dependence.h"

#include "lowering/lower_hir_to_loop.h"
#include "lowering/lower_loop_to_affine.h"

namespace {

bool sameStrideClass(const affine::AffineAccess& lhs, const affine::AffineAccess& rhs) {
    if (lhs.stride_reg > 0 || rhs.stride_reg > 0) {
        return lhs.stride_reg == rhs.stride_reg && lhs.stride_reg > 0;
    }
    return lhs.stride == rhs.stride;
}

} // namespace

void DependenceAnalysis::analyze(hir::Function& func) {
    loop_view = lowering::lowerHIRToLoop(func);
    affine_view = lowering::lowerLoopToAffine(loop_view);
    edges.clear();

    for (size_t i = 0; i < affine_view.accesses.size(); ++i) {
        const auto& src = affine_view.accesses[i];
        if (!src.valid) continue;
        for (size_t j = i + 1; j < affine_view.accesses.size(); ++j) {
            const auto& dst = affine_view.accesses[j];
            if (!dst.valid) continue;
            if (src.loop_header != dst.loop_header) continue;

            DependenceEdge edge;
            edge.loop_header = src.loop_header;
            edge.src_addr_reg = src.addr_reg;
            edge.dst_addr_reg = dst.addr_reg;
            edge.src_base_reg = src.base_reg;
            edge.dst_base_reg = dst.base_reg;
            edge.same_base = src.base_reg == dst.base_reg;
            edge.same_index = src.index_reg == dst.index_reg;
            edge.same_stride_class = sameStrideClass(src, dst);
            edge.independent = !edge.same_base;

            if (edge.same_base && src.offset != dst.offset && !edge.same_index) {
                edge.independent = true;
            }
            edges.push_back(edge);
        }
    }
}
