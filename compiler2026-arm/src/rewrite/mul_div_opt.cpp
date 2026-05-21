#include "opt/pass.h"
#include "ir/hir.h"
#include <cstdint>

using namespace hir;

// ============================================================
// MulDivOpt: 常量除法/模数优化
// 将 sdiv x, const 标记为 SMul64RemConst(const)
// 将 srem x, const 标记为 SRem(const)
// codegen 负责生成 magic number 乘除序列
// ============================================================

class MulDivOptPass : public Pass {
public:
    std::string name() const override { return "mul-div-opt"; }
    AnalysisKey invalidates() const override { return AnalysisKey::UseCount; }

    bool run(Function& func, AnalysisManager& /*am*/) override {
        bool changed = false;

        // 先扫描所有 Copy imm 指令建立常量表
        std::unordered_map<int, int32_t> consts;
        for (auto& block : func.blocks)
            for (auto& inst : block.instrs)
                if (inst.op == Op::Copy && inst.args.empty() && inst.dest > 0)
                    consts[inst.dest] = inst.imm;

        for (auto& block : func.blocks) {
            for (auto& inst : block.instrs) {
                // sdiv x, const
                if (inst.op == Op::SDiv && inst.args.size() == 2) {
                    auto it = consts.find(inst.args[1]);
                    if (it == consts.end()) continue;
                    int32_t d = it->second;
                    if (d == 0 || d == INT32_MIN || d == 1 || d == -1) continue;

                    inst.op = Op::SMul64RemConst;
                    inst.imm = d;
                    changed = true;
                }

                // srem x, const
                if (inst.op == Op::SRem && inst.args.size() == 2) {
                    auto it = consts.find(inst.args[1]);
                    if (it == consts.end()) continue;
                    int32_t d = it->second;
                    if (d == 0) continue;

                    inst.imm = d;
                    changed = true;
                }
            }
        }
        return changed;
    }
};

REGISTER_PASS(MulDivOptPass);
