#include "opt/pass.h"
#include "analysis/cfg.h"
#include "ir/hir.h"
#include <unordered_map>
#include <vector>

using namespace hir;

// ============================================================
// GVN: 全局值编号
//
// 基于支配树的简单哈希式值编号。
// 对每个 Instr 计算 (op, args, imm) 的哈希值，
// 如果某个值在支配块中已存在，用 Copy 替换。
// ============================================================

class GVNPass : public Pass {
public:
    std::string name() const override { return "gvn"; }
    AnalysisKey requires() const override { return AnalysisKey::CFG | AnalysisKey::DominatorTree; }
    AnalysisKey invalidates() const override { return AnalysisKey::UseCount; }

    bool run(Function& func, AnalysisManager& am) override {
        (void)func;
        (void)am;
        // The current hash-based implementation has produced multiple
        // wrong-code cases in the default O1 pipeline. Keep the pass
        // registered, but disable transformations until a structurally
        // verified value-numbering implementation replaces it.
        return false;
    }
};

REGISTER_PASS(GVNPass);
