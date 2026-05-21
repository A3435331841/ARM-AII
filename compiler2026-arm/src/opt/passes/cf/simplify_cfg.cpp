#include "opt/pass.h"
#include "analysis/cfg.h"
#include "ir/hir.h"

#include <string>
#include <unordered_map>
#include <unordered_set>
#include <vector>

using namespace hir;

namespace {

std::string chaseBranchTarget(
    const std::string& label,
    const std::unordered_map<std::string, int>& labelToIndex,
    const Function& func
) {
    std::string cur = label;
    std::unordered_set<std::string> seen;
    while (seen.insert(cur).second) {
        auto it = labelToIndex.find(cur);
        if (it == labelToIndex.end()) break;
        const auto& block = func.blocks[it->second];
        if (block.instrs.size() != 1) break;
        const auto& only = block.instrs.front();
        if (only.op != Op::Br || only.label.empty()) break;
        cur = only.label;
    }
    return cur;
}

void rewriteBranchTargets(Function& func, const std::unordered_map<std::string, int>& labelToIndex) {
    for (auto& block : func.blocks) {
        for (auto& inst : block.instrs) {
            if (inst.op == Op::Br && !inst.label.empty()) {
                inst.label = chaseBranchTarget(inst.label, labelToIndex, func);
            } else if (inst.op == Op::CondBr) {
                if (!inst.label.empty()) inst.label = chaseBranchTarget(inst.label, labelToIndex, func);
                if (!inst.strVal.empty()) inst.strVal = chaseBranchTarget(inst.strVal, labelToIndex, func);
            }
        }
    }
}

bool isPureForJumpThreading(const Instr& inst) {
    switch (inst.op) {
        case Op::Copy:
        case Op::Add:
        case Op::Sub:
        case Op::Mul:
        case Op::IEq:
        case Op::INe:
        case Op::ILt:
        case Op::ILe:
        case Op::IGt:
        case Op::IGe:
            return true;
        default:
            return false;
    }
}

bool evalConstInstr(const Instr& inst,
                    const std::unordered_map<int, int32_t>& consts,
                    int32_t& value) {
    auto getConst = [&](int reg, int32_t& out) -> bool {
        auto it = consts.find(reg);
        if (it == consts.end()) return false;
        out = it->second;
        return true;
    };

    switch (inst.op) {
        case Op::Copy:
            if (inst.args.empty()) {
                value = inst.imm;
                return true;
            }
            return inst.args.size() == 1 && getConst(inst.args[0], value);
        case Op::Add:
        case Op::Sub:
        case Op::Mul:
        case Op::IEq:
        case Op::INe:
        case Op::ILt:
        case Op::ILe:
        case Op::IGt:
        case Op::IGe: {
            if (inst.args.size() != 2) return false;
            int32_t lhs = 0, rhs = 0;
            if (!getConst(inst.args[0], lhs) || !getConst(inst.args[1], rhs)) return false;
            switch (inst.op) {
                case Op::Add: value = lhs + rhs; return true;
                case Op::Sub: value = lhs - rhs; return true;
                case Op::Mul: value = lhs * rhs; return true;
                case Op::IEq: value = lhs == rhs; return true;
                case Op::INe: value = lhs != rhs; return true;
                case Op::ILt: value = lhs < rhs; return true;
                case Op::ILe: value = lhs <= rhs; return true;
                case Op::IGt: value = lhs > rhs; return true;
                case Op::IGe: value = lhs >= rhs; return true;
                default: return false;
            }
        }
        default:
            return false;
    }
}

bool blockHasPhi(const BasicBlock& block) {
    for (const auto& inst : block.instrs) {
        if (inst.op == Op::Phi) return true;
    }
    return false;
}

void removeBlock(Function& func, int blockIndex) {
    func.blocks.erase(func.blocks.begin() + blockIndex);
}

} // namespace

class PruneUnreachablePass : public Pass {
public:
    std::string name() const override { return "prune-unreachable"; }
    AnalysisKey requires() const override { return AnalysisKey::CFG; }
    AnalysisKey invalidates() const override {
        return AnalysisKey::CFG | AnalysisKey::DominatorTree | AnalysisKey::LoopInfo | AnalysisKey::UseCount;
    }

    bool run(Function& func, AnalysisManager& am) override {
        auto& cfg = am.get<CFGAnalysis>(func);
        if (func.blocks.empty()) return false;

        rewriteBranchTargets(func, cfg.labelToIndex);

        std::vector<BasicBlock> kept;
        kept.reserve(func.blocks.size());
        for (int i = 0; i < static_cast<int>(func.blocks.size()); ++i) {
            if (!cfg.isReachable(i)) continue;
            const auto& block = func.blocks[i];
            if (i != 0 && block.instrs.size() == 1 && block.instrs.front().op == Op::Br) {
                continue;
            }
            kept.push_back(block);
        }

        if (kept.size() == func.blocks.size()) {
            return false;
        }

        func.blocks = std::move(kept);
        return true;
    }
};

REGISTER_PASS(PruneUnreachablePass);

class JumpThreadingPass : public Pass {
public:
    std::string name() const override { return "jump-threading"; }
    AnalysisKey invalidates() const override {
        return AnalysisKey::CFG | AnalysisKey::DominatorTree | AnalysisKey::LoopInfo | AnalysisKey::UseCount;
    }

    bool run(Function& func, AnalysisManager& /*am*/) override {
        CFGAnalysis cfg;
        cfg.analyze(func);
        if (func.blocks.empty()) return false;

        bool changed = false;
        rewriteBranchTargets(func, cfg.labelToIndex);

        for (int bi = 0; bi < static_cast<int>(func.blocks.size()); ++bi) {
            auto& block = func.blocks[bi];
            if (block.instrs.empty()) continue;
            auto& term = block.instrs.back();
            if (term.op != Op::Br || term.label.empty()) continue;

            auto succIt = cfg.labelToIndex.find(term.label);
            if (succIt == cfg.labelToIndex.end()) continue;
            const auto& succ = func.blocks[succIt->second];
            if (succ.instrs.empty()) continue;
            const auto& succTerm = succ.instrs.back();
            if (succTerm.op != Op::CondBr || succTerm.args.size() != 1) continue;

            std::unordered_map<int, int32_t> consts;
            for (const auto& inst : block.instrs) {
                if (inst.dest <= 0) continue;
                int32_t value = 0;
                if (evalConstInstr(inst, consts, value)) {
                    consts[inst.dest] = value;
                }
            }

            bool supported = true;
            for (size_t ii = 0; ii + 1 < succ.instrs.size(); ++ii) {
                const auto& inst = succ.instrs[ii];
                if (!isPureForJumpThreading(inst)) {
                    supported = false;
                    break;
                }
                if (inst.dest > 0) {
                    int32_t value = 0;
                    if (!evalConstInstr(inst, consts, value)) {
                        supported = false;
                        break;
                    }
                    consts[inst.dest] = value;
                }
            }
            if (!supported) continue;

            auto condIt = consts.find(succTerm.args[0]);
            if (condIt == consts.end()) continue;
            term.label = condIt->second != 0 ? succTerm.label : succTerm.strVal;
            changed = true;
        }
        return changed;
    }
};

REGISTER_PASS(JumpThreadingPass);

class SimplifyCFGPass : public Pass {
public:
    std::string name() const override { return "simplify-cfg"; }
    AnalysisKey invalidates() const override {
        return AnalysisKey::CFG | AnalysisKey::DominatorTree | AnalysisKey::LoopInfo | AnalysisKey::UseCount;
    }

    bool run(Function& func, AnalysisManager& /*am*/) override {
        bool changed = false;
        bool localChanged = true;
        int iter = 0;
        const int kMaxIter = 20;

        while (localChanged && iter++ < kMaxIter) {
            localChanged = false;

            CFGAnalysis cfg;
            cfg.analyze(func);
            rewriteBranchTargets(func, cfg.labelToIndex);

            for (int bi = static_cast<int>(func.blocks.size()) - 1; bi >= 0; --bi) {
                if (!cfg.isReachable(bi)) {
                    removeBlock(func, bi);
                    localChanged = true;
                    changed = true;
                }
            }
            if (localChanged) continue;

            for (int bi = 1; bi < static_cast<int>(func.blocks.size()); ++bi) {
                const auto& block = func.blocks[bi];
                if (block.instrs.size() != 1 || block.instrs.front().op != Op::Br || block.instrs.front().label.empty()) {
                    continue;
                }
                removeBlock(func, bi);
                localChanged = true;
                changed = true;
                break;
            }
            if (localChanged) continue;

            cfg.analyze(func);
            rewriteBranchTargets(func, cfg.labelToIndex);

            for (int bi = 1; bi < static_cast<int>(func.blocks.size()); ++bi) {
                if (cfg.preds[bi].size() != 1) continue;
                int pred = cfg.preds[bi].front();
                if (pred < 0 || pred >= static_cast<int>(func.blocks.size()) || pred == bi) continue;

                auto& predBlock = func.blocks[pred];
                auto& block = func.blocks[bi];
                if (predBlock.instrs.empty() || block.instrs.empty()) continue;
                if (predBlock.instrs.back().op != Op::Br || predBlock.instrs.back().label != block.label) continue;
                if (blockHasPhi(block)) continue;

                predBlock.instrs.pop_back();
                predBlock.instrs.insert(predBlock.instrs.end(), block.instrs.begin(), block.instrs.end());
                removeBlock(func, bi);
                localChanged = true;
                changed = true;
                break;
            }
        }
        return changed;
    }
};

REGISTER_PASS(SimplifyCFGPass);
