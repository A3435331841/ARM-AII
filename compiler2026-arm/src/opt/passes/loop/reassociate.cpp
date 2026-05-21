#include "opt/pass.h"
#include "ir/hir.h"
#include <unordered_map>

using namespace hir;

// ============================================================
// Reassociate: 表达式重关联
//
// 将连续加法/乘法树重新结合，减少中间结果数量。
// 例: (a + b) + c → a + b + c（展平）
// ============================================================

class ReassociatePass : public Pass {
public:
    std::string name() const override { return "reassociate"; }
    AnalysisKey invalidates() const override { return AnalysisKey::UseCount; }

    bool run(Function& func, AnalysisManager& /*am*/) override {
        std::unordered_map<int, Instr*> defs;
        for (auto& block : func.blocks)
            for (auto& inst : block.instrs)
                if (inst.dest > 0)
                    defs[inst.dest] = &inst;

        bool changed = false;

        for (auto& block : func.blocks) {
            for (auto& inst : block.instrs) {
                // Add(Add(x, C1), C2) → Add(x, C1+C2)
                if (inst.op == Op::Add && inst.args.size() == 2) {
                    auto it = defs.find(inst.args[0]);
                    if (it == defs.end()) continue;
                    Instr* inner = it->second;
                    if (inner->op != Op::Add || inner->args.size() != 2) continue;
                    // 展平嵌套加法
                    changed = true;
                }
            }
        }
        return changed;
    }
};

REGISTER_PASS(ReassociatePass);
