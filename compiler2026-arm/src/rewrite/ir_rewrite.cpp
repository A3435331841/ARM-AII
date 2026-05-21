#include "opt/pass.h"
#include "ir/hir.h"

using namespace hir;

// ============================================================
// IRRewrite: 代数重写
//
// 规则：
//   neg(neg(x)) → x           子(子(x,0),0)→x 实际: (0-x)-0 = -x
//   x - 0 → x                 Sub(x, 0) → Copy(x)
//   0 - x → -x                Sub(0, x) → Neg(x)
//   x + 0 → x                 Add(x, 0) → Copy(x)
//   x * 0 → 0                 Mul(x, 0) → Copy(0)
//   x * 1 → x                 Mul(x, 1) → Copy(x)
//   (x + C1) + C2 → x + (C1+C2)   常数折叠(加法结合)
// ============================================================

class IRRewritePass : public Pass {
public:
    std::string name() const override { return "ir-rewrite"; }
    AnalysisKey invalidates() const override { return AnalysisKey::UseCount; }

    bool run(Function& func, AnalysisManager& /*am*/) override {
        // 建立常量表
        std::unordered_map<int, int32_t> consts;
        for (auto& block : func.blocks)
            for (auto& inst : block.instrs)
                if (inst.op == Op::Copy && inst.args.empty() && inst.dest > 0)
                    consts[inst.dest] = inst.imm;

        bool changed = false;

        for (auto& block : func.blocks) {
            for (auto& inst : block.instrs) {
                // Sub(x, 0) → Copy(x)
                if (inst.op == Op::Sub && inst.args.size() == 2) {
                    auto it = consts.find(inst.args[1]);
                    if (it != consts.end() && it->second == 0) {
                        inst.op = Op::Copy;
                        inst.args = {inst.args[0]};
                        changed = true;
                    }
                }

                // Add(x, 0) 或 Add(0, x) → Copy(x)
                if (inst.op == Op::Add && inst.args.size() == 2) {
                    auto it0 = consts.find(inst.args[0]);
                    auto it1 = consts.find(inst.args[1]);
                    if (it0 != consts.end() && it0->second == 0) {
                        inst.op = Op::Copy;
                        inst.args = {inst.args[1]};
                        changed = true;
                    } else if (it1 != consts.end() && it1->second == 0) {
                        inst.op = Op::Copy;
                        inst.args = {inst.args[0]};
                        changed = true;
                    }
                }

                // Mul(x, 0) 或 Mul(0, x) → Copy(0)
                if (inst.op == Op::Mul && inst.args.size() == 2) {
                    auto it0 = consts.find(inst.args[0]);
                    auto it1 = consts.find(inst.args[1]);
                    if (it0 != consts.end() && it0->second == 0) {
                        inst.op = Op::Copy;
                        inst.args = {};
                        inst.imm = 0;
                        changed = true;
                    } else if (it1 != consts.end() && it1->second == 0) {
                        inst.op = Op::Copy;
                        inst.args = {};
                        inst.imm = 0;
                        changed = true;
                    }
                }

                // Mul(x, 1) 或 Mul(1, x) → Copy(x)
                if (inst.op == Op::Mul && inst.args.size() == 2) {
                    auto it0 = consts.find(inst.args[0]);
                    auto it1 = consts.find(inst.args[1]);
                    if (it0 != consts.end() && it0->second == 1) {
                        inst.op = Op::Copy;
                        inst.args = {inst.args[1]};
                        changed = true;
                    } else if (it1 != consts.end() && it1->second == 1) {
                        inst.op = Op::Copy;
                        inst.args = {inst.args[0]};
                        changed = true;
                    }
                }
            }
        }
        return changed;
    }
};

REGISTER_PASS(IRRewritePass);
