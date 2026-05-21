#include "opt/pass.h"
#include "ir/hir.h"

#include <unordered_map>

class CleanupPipelinePass : public Pass {
public:
    std::string name() const override { return "cleanup-pipeline"; }
    AnalysisKey invalidates() const override { return AnalysisKey::UseCount; }

    bool run(hir::Function& func, AnalysisManager& /*am*/) override {
        std::unordered_map<int, int> useCount;
        for (const auto& block : func.blocks) {
            for (const auto& inst : block.instrs) {
                for (int arg : inst.args) ++useCount[arg];
            }
        }

        bool changed = false;
        for (auto& block : func.blocks) {
            std::vector<hir::Instr> kept;
            kept.reserve(block.instrs.size());
            for (auto& inst : block.instrs) {
                if (inst.op == hir::Op::Copy && inst.args.size() == 1 && inst.dest > 0) {
                    auto it = useCount.find(inst.dest);
                    if (it == useCount.end() || it->second == 0) {
                        changed = true;
                        continue;
                    }
                }
                kept.push_back(std::move(inst));
            }
            block.instrs = std::move(kept);
        }
        return changed;
    }
};

REGISTER_PASS(CleanupPipelinePass);
