#include "Transforms/Machine/PeepholeOptimizer.h"

namespace sycc { namespace lir {

bool PeepholeOptimizer::run(LFunction& function) const {
    bool changed = false;
    for (auto& block : function.blocks) {
        changed = foldMove(*block) || changed;
        changed = foldCompareBranch(*block) || changed;
        changed = foldAddressMode(*block) || changed;
    }
    return changed;
}

bool PeepholeOptimizer::foldMove(LBlock& block) const {
    bool changed = false;
    for (auto it = block.insts.begin(); it != block.insts.end();) {
        bool erase = false;
        if ((it->op == LOp::MOV || it->op == LOp::PSEUDO_COPY) && it->defs.size() == 1 && it->uses.size() == 1
            && it->uses[0].kind == LOperand::Reg) {
            const LReg& dst = it->defs[0];
            const LReg& src = it->uses[0].reg;
            erase = dst.isPhys == src.isPhys && dst.isVirtual == src.isVirtual
                    && dst.id == src.id && dst.physName == src.physName;
        }
        if (erase) {
            it = block.insts.erase(it);
            changed = true;
        } else {
            ++it;
        }
    }
    return changed;
}

bool PeepholeOptimizer::foldCompareBranch(LBlock& block) const {
    bool changed = false;
    for (size_t i = 0; i + 1 < block.insts.size();) {
        auto& cmp = block.insts[i];
        auto& br = block.insts[i + 1];
        if (cmp.op == LOp::CMP_imm && cmp.uses.size() == 2 && cmp.uses[1].kind == LOperand::Imm
            && cmp.uses[1].imm == 0 && br.op == LOp::BCOND && br.uses.size() == 2
            && br.uses[0].kind == LOperand::CondCode && br.uses[1].kind == LOperand::Label) {
            LInst repl;
            if (br.uses[0].cond == "eq") repl.op = LOp::CBZ;
            else if (br.uses[0].cond == "ne") repl.op = LOp::CBNZ;
            else { ++i; continue; }
            repl.uses.push_back(cmp.uses[0]);
            repl.uses.push_back(br.uses[1]);
            block.insts[i + 1] = repl;
            block.insts.erase(block.insts.begin() + static_cast<long>(i));
            changed = true;
            continue;
        }
        ++i;
    }
    return changed;
}

bool PeepholeOptimizer::foldAddressMode(LBlock& block) const {
    bool changed = false;
    for (auto& inst : block.insts) {
        if (inst.op == LOp::ADD_imm && inst.uses.size() == 2
            && inst.uses[1].kind == LOperand::Imm && inst.uses[1].imm == 0) {
            inst.op = LOp::PSEUDO_COPY;
            inst.uses.resize(1);
            changed = true;
        }
    }
    return changed;
}

} } // namespace sycc::lir
