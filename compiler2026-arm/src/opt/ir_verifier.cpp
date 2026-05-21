#include "opt/ir_verifier.h"

#include <unordered_map>
#include <unordered_set>

namespace verify {

namespace {

bool isTerminator(hir::Op op) {
    return op == hir::Op::Br || op == hir::Op::CondBr || op == hir::Op::Ret;
}

bool verifyUseDefAndPhi(const hir::Function& func) {
    std::unordered_set<int> defined;
    std::unordered_set<int> allDefined;
    for (int reg : func.paramRegs) {
        if (reg > 0) {
            defined.insert(reg);
            allDefined.insert(reg);
        }
    }

    std::unordered_map<std::string, int> label_to_index;
    for (int i = 0; i < static_cast<int>(func.blocks.size()); ++i) {
        const auto& label = func.blocks[i].label;
        if (label.empty()) return false;
        if (!label_to_index.emplace(label, i).second) return false;
        for (const auto& inst : func.blocks[i].instrs) {
            if (inst.dest > 0) allDefined.insert(inst.dest);
        }
    }

    for (const auto& block : func.blocks) {
        bool seen_terminator = false;
        for (size_t ii = 0; ii < block.instrs.size(); ++ii) {
            const auto& inst = block.instrs[ii];

            if (seen_terminator) return false;
            if (isTerminator(inst.op)) seen_terminator = true;

            if (inst.op == hir::Op::Phi) {
                if (inst.args.size() != inst.phi_labels.size()) return false;
                for (const auto& label : inst.phi_labels) {
                    if (!label_to_index.count(label)) return false;
                }
                for (int arg : inst.args) {
                    if (arg <= 0) continue;
                    if (!allDefined.count(arg)) return false;
                }
                if (inst.dest > 0) defined.insert(inst.dest);
                continue;
            }

            for (int arg : inst.args) {
                if (arg <= 0) continue;
                if (!defined.count(arg)) return false;
            }

            if (inst.op == hir::Op::Br) {
                if (inst.label.empty() || !label_to_index.count(inst.label)) return false;
            } else if (inst.op == hir::Op::CondBr) {
                if (inst.args.size() != 1) return false;
                if (inst.label.empty() || inst.strVal.empty()) return false;
                if (!label_to_index.count(inst.label) || !label_to_index.count(inst.strVal)) return false;
            }

            if (inst.dest > 0) defined.insert(inst.dest);
        }
    }

    return true;
}

} // namespace

bool verifyFunctionCFGShape(const hir::Function& func) {
    if (func.blocks.empty()) return false;
    for (const auto& block : func.blocks) {
        if (block.instrs.empty()) return false;
        if (!isTerminator(block.instrs.back().op)) return false;
    }
    return verifyUseDefAndPhi(func);
}

bool verifyModuleCFGShape(const hir::Module& mod) {
    for (const auto& func : mod.funcs) {
        if (!verifyFunctionCFGShape(func)) return false;
    }
    return true;
}

} // namespace verify
