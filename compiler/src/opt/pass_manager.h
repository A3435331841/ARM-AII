#pragma once
#include "../hir/hir.h"
#include <unordered_map>
#include <unordered_set>

namespace opt {

struct CFGAnalysis {
    std::unordered_map<std::string, int> label_to_index;
    std::vector<std::vector<int>> successors;
    std::vector<std::vector<int>> predecessors;
    std::vector<std::unordered_set<int>> dominators;
    std::vector<int> immediate_dominator;
    std::vector<std::vector<int>> dominance_frontier;
    std::vector<int> mem2reg_candidates;
};

struct AffineExprPreview {
    int reg = -1;
    int iv_coeff = 0;
    int invariant_terms = 0;
    int32_t const_offset = 0;
};

struct LoopSCEVPreview {
    int header_idx = -1;
    int preheader_idx = -1;
    int latch_idx = -1;
    int body_entry_idx = -1;
    int exit_idx = -1;
    int index_phi_reg = -1;
    int32_t step_imm = 0;
    bool has_call = false;
    bool has_unknown_store = false;
    std::vector<int> region_blocks;
    std::vector<AffineExprPreview> affine_values;
};

CFGAnalysis analyzeFunctionCFG(const hir::Function& func);
std::vector<LoopSCEVPreview> previewLoopSCEVForTesting(const hir::Function& func);
hir::Function previewMem2RegForTesting(hir::Function func);
hir::Function previewPhiLoweringForTesting(hir::Function func);

class PassManager {
public:
    void runO1(hir::Module& module);
};

} // namespace opt
