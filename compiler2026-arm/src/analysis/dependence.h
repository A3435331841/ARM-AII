#pragma once

#include "analysis/analysis_manager.h"
#include "ir/affine_ir.h"

#include <sstream>
#include <string>
#include <vector>

struct DependenceEdge {
    int loop_header = -1;
    int src_addr_reg = -1;
    int dst_addr_reg = -1;
    int src_base_reg = -1;
    int dst_base_reg = -1;
    bool same_base = false;
    bool same_index = false;
    bool same_stride_class = false;
    bool independent = false;
};

struct DependenceAnalysis : public AnalysisResult {
    loop::LoopFunctionView loop_view;
    affine::AffineFunctionView affine_view;
    std::vector<DependenceEdge> edges;

    static AnalysisKey key() { return AnalysisKey::Dependence; }
    void analyze(hir::Function& func);
};

inline std::string dumpDependenceAnalysis(const hir::Function& func, const DependenceAnalysis& dep) {
    std::ostringstream out;
    out << "DependenceAnalysis(" << func.name << ") edges=" << dep.edges.size();
    for (const auto& edge : dep.edges) {
        out << "\n  edge loop=" << edge.loop_header
            << " src=" << edge.src_addr_reg
            << " dst=" << edge.dst_addr_reg
            << " src_base=" << edge.src_base_reg
            << " dst_base=" << edge.dst_base_reg
            << " same_base=" << (edge.same_base ? "true" : "false")
            << " same_index=" << (edge.same_index ? "true" : "false")
            << " same_stride_class=" << (edge.same_stride_class ? "true" : "false")
            << " independent=" << (edge.independent ? "true" : "false");
    }
    return out.str();
}
