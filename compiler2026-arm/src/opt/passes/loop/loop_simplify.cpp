#include "opt/pass.h"
#include "analysis/cfg.h"
#include "ir/hir.h"
#include "lowering/lower_hir_to_loop.h"

#include <algorithm>
#include <unordered_set>

using namespace hir;

class LoopSimplifyPass : public Pass {
public:
    std::string name() const override { return "loop-simplify"; }
    AnalysisKey requires() const override { return AnalysisKey::CFG; }
    AnalysisKey invalidates() const override {
        return AnalysisKey::CFG | AnalysisKey::DominatorTree |
               AnalysisKey::LoopInfo | AnalysisKey::UseCount;
    }

    bool run(Function& func, AnalysisManager& am) override {
        (void)am;
        bool changed = false;

        while (true) {
            CFGAnalysis cfg;
            cfg.analyze(func);
            auto view = lowering::lowerHIRToLoop(func);
            bool changedThisRound = false;

            for (const auto& loopDesc : view.loops) {
                if (loopDesc.header < 0 ||
                    loopDesc.header >= static_cast<int>(func.blocks.size()))
                    continue;

                int headerIdx = loopDesc.header;
                const std::string& headerLabel = func.blocks[headerIdx].label;

                if (loopDesc.preheader >= 0) continue;

                std::unordered_set<int> loopBlocks(loopDesc.region_blocks.begin(),
                                                   loopDesc.region_blocks.end());

                std::vector<int> forwardPreds;
                for (int p : cfg.preds[headerIdx]) {
                    if (!loopBlocks.count(p))
                        forwardPreds.push_back(p);
                }

                if (forwardPreds.empty()) continue;

                if (forwardPreds.size() == 1) {
                    auto& predBlk = func.blocks[forwardPreds[0]];
                    if (!predBlk.instrs.empty() &&
                        predBlk.instrs.back().op == Op::Br &&
                        predBlk.instrs.back().label == headerLabel) {
                        continue;
                    }
                }

                std::string phLabel = headerLabel + "_ph";
                while (std::any_of(func.blocks.begin(), func.blocks.end(),
                                   [&](const BasicBlock& blk) { return blk.label == phLabel; })) {
                    phLabel += "_";
                }

                int nextReg = 1;
                for (const auto& blk : func.blocks) {
                    for (const auto& inst : blk.instrs) {
                        nextReg = std::max(nextReg, inst.dest + 1);
                        for (int a : inst.args)
                            nextReg = std::max(nextReg, a + 1);
                    }
                }
                for (int r : func.paramRegs)
                    nextReg = std::max(nextReg, r + 1);

                BasicBlock preheader;
                preheader.label = phLabel;

                Instr br;
                br.op = Op::Br;
                br.dest = -1;
                br.label = headerLabel;
                preheader.instrs.push_back(std::move(br));

                std::unordered_set<std::string> fwdLabels;
                for (int p : forwardPreds)
                    fwdLabels.insert(func.blocks[p].label);

                auto& headerBlock = func.blocks[headerIdx];
                for (auto& inst : headerBlock.instrs) {
                    if (inst.op != Op::Phi) continue;
                    if (inst.args.size() != inst.phi_labels.size()) continue;

                    std::vector<int> fwdArgs, bkArgs;
                    std::vector<std::string> fwdPhiLabels, bkPhiLabels;

                    for (size_t k = 0; k < inst.phi_labels.size(); ++k) {
                        if (fwdLabels.count(inst.phi_labels[k])) {
                            fwdArgs.push_back(inst.args[k]);
                            fwdPhiLabels.push_back(inst.phi_labels[k]);
                        } else {
                            bkArgs.push_back(inst.args[k]);
                            bkPhiLabels.push_back(inst.phi_labels[k]);
                        }
                    }

                    if (fwdArgs.empty()) continue;

                    int mergedReg;
                    if (fwdArgs.size() == 1) {
                        mergedReg = fwdArgs[0];
                    } else {
                        mergedReg = nextReg++;
                        Instr phiInPh;
                        phiInPh.op = Op::Phi;
                        phiInPh.dest = mergedReg;
                        phiInPh.args = fwdArgs;
                        phiInPh.phi_labels = fwdPhiLabels;
                        phiInPh.type = inst.type;
                        preheader.instrs.insert(preheader.instrs.end() - 1,
                                               std::move(phiInPh));
                    }

                    bkArgs.push_back(mergedReg);
                    bkPhiLabels.push_back(phLabel);
                    inst.args = bkArgs;
                    inst.phi_labels = bkPhiLabels;
                }

                for (int p : forwardPreds) {
                    for (auto& inst : func.blocks[p].instrs) {
                        if (inst.op == Op::Br && inst.label == headerLabel) {
                            inst.label = phLabel;
                        }
                        if (inst.op == Op::CondBr) {
                            if (inst.label == headerLabel)
                                inst.label = phLabel;
                            if (inst.strVal == headerLabel)
                                inst.strVal = phLabel;
                        }
                    }
                }

                func.blocks.insert(
                    func.blocks.begin() + headerIdx,
                    std::move(preheader));
                changed = true;
                changedThisRound = true;
                break;
            }

            if (!changedThisRound) {
                break;
            }
        }

        return changed;
    }
};

REGISTER_PASS(LoopSimplifyPass);
