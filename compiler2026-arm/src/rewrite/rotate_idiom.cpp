#include "opt/pass.h"
#include "ir/hir.h"

#include <unordered_map>

using namespace hir;

class RotateIdiomPass : public Pass {
public:
    std::string name() const override { return "rotate-idiom"; }
    AnalysisKey invalidates() const override { return AnalysisKey::UseCount; }

    bool run(Function& func, AnalysisManager& /*am*/) override {
        std::unordered_map<int, int32_t> consts;
        for (auto& block : func.blocks) {
            for (auto& inst : block.instrs) {
                if ((inst.op == Op::Copy || inst.op == Op::Add) && inst.args.empty() && inst.dest > 0) {
                    consts[inst.dest] = inst.imm;
                }
            }
        }

        bool changed = false;
        for (auto& block : func.blocks) {
            for (auto& inst : block.instrs) {
                if (inst.op == Op::Mul && inst.args.size() == 2) {
                    auto it = consts.find(inst.args[1]);
                    if (it != consts.end() && (it->second == 2 || it->second == 4 || it->second == 8)) {
                        inst.op = Op::ShiftRemAdd;
                        inst.imm = (it->second == 2 ? 1 : it->second == 4 ? 2 : 3);
                        changed = true;
                    }
                }
            }
        }
        return changed;
    }
};

REGISTER_PASS(RotateIdiomPass);
