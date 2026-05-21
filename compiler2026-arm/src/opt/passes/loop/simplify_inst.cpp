#include "opt/pass.h"
#include "ir/hir.h"

#include <unordered_map>

using namespace hir;

class SimplifyInstPass : public Pass {
public:
    std::string name() const override { return "simplify-inst"; }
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
                if (inst.op == Op::Sub && inst.args.size() == 2) {
                    auto rhs = consts.find(inst.args[1]);
                    if (rhs != consts.end() && rhs->second == 0) {
                        inst.op = Op::Copy;
                        inst.args = {inst.args[0]};
                        changed = true;
                    }
                } else if (inst.op == Op::Mul && inst.args.size() == 2) {
                    auto lhs = consts.find(inst.args[0]);
                    auto rhs = consts.find(inst.args[1]);
                    if (lhs != consts.end() && lhs->second == 2) {
                        inst.op = Op::Add;
                        inst.args = {inst.args[1], inst.args[1]};
                        changed = true;
                    } else if (rhs != consts.end() && rhs->second == 2) {
                        inst.op = Op::Add;
                        inst.args = {inst.args[0], inst.args[0]};
                        changed = true;
                    }
                }
            }
        }
        return changed;
    }
};

REGISTER_PASS(SimplifyInstPass);
