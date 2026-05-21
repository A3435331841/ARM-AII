#include "opt/pass.h"
#include "analysis/cfg.h"
#include "ir/hir.h"
#include <unordered_map>
#include <unordered_set>
#include <vector>
#include <algorithm>

using namespace hir;

// ============================================================
// Mem2Reg: Alloca/Load/Store → SSA Phi
// ============================================================

class Mem2RegPass : public Pass {
public:
    std::string name() const override { return "mem2reg"; }
    AnalysisKey requires() const override { return AnalysisKey::CFG | AnalysisKey::DominatorTree; }
    AnalysisKey invalidates() const override { return AnalysisKey::CFG | AnalysisKey::UseCount; }

    bool run(Function& func, AnalysisManager& am) override {
        auto& cfg = am.get<CFGAnalysis>(func);

        // 1. 收集候选 Alloca
        std::unordered_map<int, bool> candidate;
        std::vector<int> order;
        for (auto& blk : func.blocks)
            for (auto& inst : blk.instrs)
                if (inst.op == Op::Alloca && inst.dest > 0) {
                    candidate[inst.dest] = true;
                    order.push_back(inst.dest);
                }

        auto reject = [&](int reg) {
            auto it = candidate.find(reg);
            if (it != candidate.end()) it->second = false;
        };
        for (auto& blk : func.blocks)
            for (auto& inst : blk.instrs)
                for (size_t ai = 0; ai < inst.args.size(); ++ai) {
                    int arg = inst.args[ai];
                    if (!candidate.count(arg)) continue;
                    bool allowed = false;
                    if (inst.op == Op::Load && ai == 0) allowed = true;
                    else if (inst.op == Op::Store && ai == 0) allowed = true;
                    if (!allowed) reject(arg);
                }

        std::vector<int> candidates;
        for (int reg : order)
            if (candidate.count(reg) && candidate[reg]) candidates.push_back(reg);
        if (candidates.empty()) return false;

        // 2. 单块提升
        bool changed = false;
        for (int allocaReg : candidates) {
            int blockIdx = -1;
            for (size_t bi = 0; bi < func.blocks.size(); ++bi)
                for (auto& inst : func.blocks[bi].instrs)
                    for (int a : inst.args)
                        if (a == allocaReg) { blockIdx = static_cast<int>(bi); break; }

            if (blockIdx < 0) continue;

            auto& block = func.blocks[blockIdx];
            int curVal = -1;
            std::vector<size_t> toErase;
            bool ok = false;
            for (size_t ii = 0; ii < block.instrs.size(); ++ii) {
                auto& inst = block.instrs[ii];
                if (inst.op == Op::Store && !inst.args.empty() && inst.args[0] == allocaReg) {
                    curVal = inst.args[1];
                    toErase.push_back(ii);
                } else if (inst.op == Op::Load && !inst.args.empty() && inst.args[0] == allocaReg) {
                    if (curVal < 0) { ok = false; break; }
                    inst.op = Op::Copy;
                    inst.args = {curVal};
                    ok = true;
                }
            }
            if (ok) {
                for (auto it = toErase.rbegin(); it != toErase.rend(); ++it)
                    block.instrs.erase(block.instrs.begin() + *it);
                changed = true;
            }
        }
        return changed;
    }
};

REGISTER_PASS(Mem2RegPass);

// ============================================================
// Phi 简化
// ============================================================

class SimplifyPhiPass : public Pass {
public:
    std::string name() const override { return "simplify-phi"; }
    AnalysisKey invalidates() const override { return AnalysisKey::UseCount; }

    bool run(Function& func, AnalysisManager& am) override {
        bool changed = false;
        for (auto& block : func.blocks) {
            for (auto& inst : block.instrs) {
                if (inst.op != Op::Phi) continue;
                int val = -1;
                bool single = true;
                for (int a : inst.args) {
                    if (a < 0) continue;
                    if (a == inst.dest) continue;
                    if (val < 0) val = a;
                    else if (val != a) { single = false; break; }
                }
                if (single && val >= 0) {
                    inst.op = Op::Copy;
                    inst.args = {val};
                    changed = true;
                }
            }
        }
        return changed;
    }
};

REGISTER_PASS(SimplifyPhiPass);

// ============================================================
// 死 Phi 消除
// ============================================================

class DeadPhiElimPass : public Pass {
public:
    std::string name() const override { return "dead-phi"; }
    AnalysisKey invalidates() const override { return AnalysisKey::UseCount; }

    bool run(Function& func, AnalysisManager& am) override {
        std::unordered_map<int, int> useCount;
        for (auto& blk : func.blocks)
            for (auto& inst : blk.instrs)
                for (int a : inst.args) useCount[a]++;

        bool changed = false;
        for (auto& block : func.blocks) {
            auto it = block.instrs.begin();
            while (it != block.instrs.end()) {
                if (it->op == Op::Phi && useCount[it->dest] == 0) {
                    it = block.instrs.erase(it);
                    changed = true;
                } else ++it;
            }
        }
        return changed;
    }
};

REGISTER_PASS(DeadPhiElimPass);

// ============================================================
// Phi → Copy Lower
// ============================================================

class LowerPhiPass : public Pass {
public:
    std::string name() const override { return "lower-phi"; }
    AnalysisKey requires() const override { return AnalysisKey::CFG; }
    AnalysisKey invalidates() const override { return AnalysisKey::CFG | AnalysisKey::UseCount; }

    bool run(Function& func, AnalysisManager& am) override {
        auto& cfg = am.get<CFGAnalysis>(func);
        bool changed = false;

        for (size_t bi = 0; bi < func.blocks.size(); ++bi) {
            auto& block = func.blocks[bi];
            std::vector<Instr> phis;
            for (auto it = block.instrs.begin(); it != block.instrs.end(); ) {
                if (it->op == Op::Phi) {
                    phis.push_back(std::move(*it));
                    it = block.instrs.erase(it);
                } else ++it;
            }
            if (phis.empty()) continue;

            for (auto& phi : phis) {
                for (size_t i = 0; i < phi.args.size() && i < phi.phi_labels.size(); ++i) {
                    int predReg = phi.args[i];
                    if (predReg < 0) continue;
                    auto lbIt = cfg.labelToIndex.find(phi.phi_labels[i]);
                    if (lbIt == cfg.labelToIndex.end()) continue;
                    auto& predBlock = func.blocks[lbIt->second];
                    // 在终结指令前插入 Copy
                    Instr copy;
                    copy.op = Op::Copy;
                    copy.dest = phi.dest;
                    copy.args = {predReg};
                    predBlock.instrs.insert(predBlock.instrs.end() - 1, std::move(copy));
                }
            }
            changed = true;
        }
        return changed;
    }
};

REGISTER_PASS(LowerPhiPass);
