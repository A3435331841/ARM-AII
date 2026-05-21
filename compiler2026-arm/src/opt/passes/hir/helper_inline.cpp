#include "opt/pass.h"
#include "opt/phase4_trace.h"
#include "ir/hir.h"

#include <unordered_map>
#include <unordered_set>
#include <vector>

using namespace hir;

namespace {

struct TinyHelperSummary {
    std::vector<Instr> body;
    std::unordered_map<int, size_t> paramIndexByAlloca;
    int returnReg = -1;
};

int computeMaxRegister(const Function& func) {
    int maxReg = 0;
    for (int reg : func.paramRegs) maxReg = std::max(maxReg, reg);
    for (const auto& block : func.blocks) {
        for (const auto& instr : block.instrs) {
            maxReg = std::max(maxReg, instr.dest);
            for (int arg : instr.args) maxReg = std::max(maxReg, arg);
        }
    }
    return maxReg;
}

bool isTinyHelperPureScalarOp(Op op) {
    switch (op) {
        case Op::Add:
        case Op::Sub:
        case Op::Mul:
        case Op::Copy:
            return true;
        default:
            return false;
    }
}

bool summarizeTinyHelper(const Function& func, TinyHelperSummary& summary) {
    if (func.blocks.size() != 1) return false;
    const auto& block = func.blocks.front();
    if (block.instrs.empty()) return false;
    if (block.instrs.back().op != Op::Ret || block.instrs.back().args.size() != 1) return false;

    std::unordered_set<int> availableRegs;
    for (size_t i = 0; i < block.instrs.size(); ++i) {
        const auto& instr = block.instrs[i];
        if (instr.op == Op::Alloca && summary.paramIndexByAlloca.size() < func.paramRegs.size()) {
            summary.paramIndexByAlloca[instr.dest] = summary.paramIndexByAlloca.size();
        }
    }
    summary.returnReg = block.instrs.back().args[0];

    for (size_t idx = 0; idx + 1 < block.instrs.size(); ++idx) {
        const Instr& instr = block.instrs[idx];
        if (instr.op == Op::Alloca) {
            continue;
        }
        if (instr.op == Op::Call || instr.op == Op::SysYCall || instr.op == Op::CondBr || instr.op == Op::Br) {
            return false;
        }
        if (instr.op == Op::Store) {
            if (instr.args.size() != 2) return false;
            if (summary.paramIndexByAlloca.count(instr.args[0])) {
                summary.body.push_back(instr);
                availableRegs.insert(instr.args[1]);
                continue;
            }
            return false;
        }
        if (instr.op == Op::Load) {
            if (instr.args.size() != 1) return false;
            if (!summary.paramIndexByAlloca.count(instr.args[0])) return false;
            summary.body.push_back(instr);
            availableRegs.insert(instr.dest);
            continue;
        }
        if (!isTinyHelperPureScalarOp(instr.op)) return false;
        if (instr.dest <= 0) return false;
        for (int arg : instr.args) {
            if (!availableRegs.count(arg)) return false;
        }
        summary.body.push_back(instr);
        availableRegs.insert(instr.dest);
    }

    return availableRegs.count(summary.returnReg) != 0;
}

std::unordered_map<std::string, TinyHelperSummary> collectTinyHelpers(const Module& mod) {
    std::unordered_map<std::string, TinyHelperSummary> helpers;
    for (const auto& func : mod.funcs) {
        TinyHelperSummary summary;
        if (summarizeTinyHelper(func, summary)) {
            helpers.emplace(func.name, std::move(summary));
        }
    }
    return helpers;
}

bool inlineTinyHelperCallInto(
    const Instr& call,
    const TinyHelperSummary& summary,
    std::vector<Instr>& rewritten,
    int& nextReg
) {
    if (call.op != Op::Call) return false;
    if (call.args.size() != summary.paramIndexByAlloca.size()) return false;

    std::unordered_map<int, int> valueMap;
    for (const auto& [allocaReg, paramIndex] : summary.paramIndexByAlloca) {
        valueMap[allocaReg] = call.args[paramIndex];
    }

    for (const auto& instr : summary.body) {
        Instr cloned = instr;
        if (instr.op == Op::Load) {
            auto it = summary.paramIndexByAlloca.find(instr.args[0]);
            if (it == summary.paramIndexByAlloca.end()) return false;
            Instr copy;
            copy.op = Op::Copy;
            copy.dest = (instr.dest == summary.returnReg && call.dest > 0) ? call.dest : nextReg++;
            auto current = valueMap.find(instr.args[0]);
            copy.args = {current != valueMap.end() ? current->second : call.args[it->second]};
            copy.type = instr.type;
            rewritten.push_back(std::move(copy));
            valueMap[instr.dest] = rewritten.back().dest;
            continue;
        }
        if (instr.op == Op::Store && instr.args.size() == 2) {
            auto addrIt = summary.paramIndexByAlloca.find(instr.args[0]);
            if (addrIt == summary.paramIndexByAlloca.end()) return false;
            auto valueIt = valueMap.find(instr.args[1]);
            valueMap[instr.args[0]] = valueIt != valueMap.end() ? valueIt->second : instr.args[1];
            continue;
        }
        if (instr.dest > 0) {
            cloned.dest = (instr.dest == summary.returnReg && call.dest > 0) ? call.dest : nextReg++;
            valueMap[instr.dest] = cloned.dest;
        }
        for (int& arg : cloned.args) {
            auto it = valueMap.find(arg);
            if (it != valueMap.end()) arg = it->second;
        }
        rewritten.push_back(std::move(cloned));
    }

    return true;
}

bool inlineTinyHelperCallsInFunction(
    Function& func,
    const std::unordered_map<std::string, TinyHelperSummary>& helpers
) {
    bool changed = false;
    int nextReg = computeMaxRegister(func) + 1;

    for (auto& block : func.blocks) {
        std::vector<Instr> rewritten;
        rewritten.reserve(block.instrs.size());
        for (const auto& instr : block.instrs) {
            if (instr.op == Op::Call) {
                auto it = helpers.find(instr.funcName);
                if (it != helpers.end() && inlineTinyHelperCallInto(instr, it->second, rewritten, nextReg)) {
                    phase4_trace::noteHelperInlineHit();
                    changed = true;
                    continue;
                }
            }
            rewritten.push_back(instr);
        }
        block.instrs = std::move(rewritten);
    }

    return changed;
}

} // namespace

class TinyHelperInlinePass : public Pass {
public:
    std::string name() const override { return "tiny-helper-inline"; }
    AnalysisKey invalidates() const override { return AnalysisKey::CFG | AnalysisKey::UseCount; }

    bool run(Module& mod, AnalysisManager& /*am*/) override {
        const auto helpers = collectTinyHelpers(mod);
        if (helpers.empty()) return false;

        bool changed = false;
        for (auto& func : mod.funcs) {
            if (helpers.count(func.name)) continue;
            changed = inlineTinyHelperCallsInFunction(func, helpers) || changed;
        }
        return changed;
    }
};

REGISTER_PASS(TinyHelperInlinePass);
