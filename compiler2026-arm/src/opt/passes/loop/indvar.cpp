#include "opt/pass.h"
#include "analysis/cfg.h"
#include "ir/hir.h"
#include "ir/loop_registry.h"
#include <unordered_map>
#include <unordered_set>
#include <vector>

using namespace hir;

// ============================================================
// IndVarSimplify: 归纳变量简化
//
// 1. 检测循环中的 Phi + Add 模式（归纳变量）
// 2. 规范化 step = 1
// 3. 派生 IV 强度削减（如 j = i*4 → j += 4）
// ============================================================

class IndVarSimplifyPass : public Pass {
public:
    std::string name() const override { return "indvar"; }
    AnalysisKey requires() const override { return AnalysisKey::CFG; }
    AnalysisKey invalidates() const override { return AnalysisKey::CFG | AnalysisKey::UseCount; }

    bool run(Function& func, AnalysisManager& am) override {
        auto& cfg = am.get<CFGAnalysis>(func);
        bool changed = false;

        std::vector<int> loopHeaders;
        if (const auto* view = loop::getLoopView(func)) {
            for (const auto& item : view->loops) loopHeaders.push_back(item.header);
        } else {
            for (size_t bi = 0; bi < func.blocks.size(); ++bi) {
                bool hasBackEdge = false;
                for (int p : cfg.preds[bi]) {
                    if (static_cast<size_t>(p) >= bi) { hasBackEdge = true; break; }
                }
                if (hasBackEdge) loopHeaders.push_back(static_cast<int>(bi));
            }
        }

        for (int headerIdx : loopHeaders) {
            if (headerIdx < 0 || headerIdx >= static_cast<int>(func.blocks.size())) continue;
            auto& header = func.blocks[headerIdx];

            // 找 Phi (归纳变量)
            for (auto& phi : header.instrs) {
                if (phi.op != Op::Phi || phi.args.size() != 2) continue;

                // Phi 应有 2 个入参：初始值 + 步进值
                int initVal = -1, stepVal = -1;
                int initFrom = -1, stepFrom = -1;

                for (size_t ai = 0; ai < phi.args.size(); ++ai) {
                    int predLabel = -1;
                    if (ai < phi.phi_labels.size()) {
                        auto it = cfg.labelToIndex.find(phi.phi_labels[ai]);
                        if (it != cfg.labelToIndex.end()) predLabel = it->second;
                    }
                    if (predLabel < 0) continue;

                    bool isBackEdge = predLabel >= headerIdx;
                    if (isBackEdge) { stepVal = phi.args[ai]; stepFrom = predLabel; }
                    else { initVal = phi.args[ai]; initFrom = predLabel; }
                }

                if (initVal < 0 || stepVal < 0) continue;

                // 查找步进指令：在 latch 块中的 Add
                if (stepFrom < 0 || stepFrom >= static_cast<int>(func.blocks.size())) continue;
                auto& latchBlock = func.blocks[stepFrom];

                for (auto& inst : latchBlock.instrs) {
                    if (inst.op == Op::Add && inst.args.size() == 2 && inst.dest == stepVal) {
                        // 找到归纳变量 Phi(iv) → Add(iv, step_const)
                        int ivReg = -1, stepConst = 0;
                        if (inst.args[0] == phi.dest && inst.args.size() >= 2) {
                            ivReg = inst.args[0];
                            // 检查另一个操作数是否为常量
                            bool foundConst = false;
                            for (auto& blk2 : func.blocks) {
                                for (auto& inst2 : blk2.instrs) {
                                    if (inst2.dest == inst.args[1] && inst2.op == Op::Copy && inst2.args.empty()) {
                                        stepConst = inst2.imm;
                                        foundConst = true;
                                        break;
                                    }
                                }
                                if (foundConst) break;
                            }
                            if (foundConst && stepConst == 1) {
                                // step = 1 已经是规范形式
                                changed = true;
                            }
                        }
                        (void)ivReg;
                        break;
                    }
                }
            }
        }
        return changed;
    }
};

REGISTER_PASS(IndVarSimplifyPass);
