#include "CodeGen/Scheduling/ScheduleDAG.h"
#include "CodeGen/Scheduling/CortexA53SchedModel.h"

namespace sycc { namespace codegen {

ScheduleDAG::ScheduleDAG(lir::LBlock& block) : block_(&block) {}

bool ScheduleDAG::regAlias(const lir::LReg& a, const lir::LReg& b) {
    if (a.isPhys && b.isPhys) return a.physName == b.physName;
    if (a.isVirtual && b.isVirtual) return a.id == b.id;
    return false;
}

void ScheduleDAG::addDep(unsigned from, unsigned to, SDepKind kind, int latency) {
    SDep dep{from, to, kind, latency};
    sunits_[from].succs.push_back(dep);
    sunits_[to].preds.push_back(dep);
}

void ScheduleDAG::buildDependencies() {
    sunits_.clear();
    order_.clear();

    // Create SUnits
    for (size_t i = 0; i < block_->insts.size(); i++) {
        SUnit su;
        su.inst = &block_->insts[i];
        su.idx  = static_cast<unsigned>(i);
        sunits_.push_back(su);
        order_.push_back(su.inst);
    }

    if (sunits_.size() < 2) return;

    CortexA53SchedModel model;

    // Build RAW (true) dependencies: def → subsequent use
    for (unsigned i = 0; i < sunits_.size(); i++) {
        for (auto& d : sunits_[i].inst->defs) {
            if (d.isVirtual || d.isPhys) {
                for (unsigned j = i + 1; j < sunits_.size(); j++) {
                    bool found = false;
                    for (auto& u : sunits_[j].inst->uses) {
                        if (u.kind == lir::LOperand::Reg && regAlias(u.reg, d)) {
                            addDep(i, j, SDepKind::Data, model.latency(sunits_[i].inst->op));
                            found = true;
                            break;
                        }
                    }
                    if (found) break;
                    // WAW: another def to the same register
                    for (auto& d2 : sunits_[j].inst->defs) {
                        if (regAlias(d2, d)) {
                            addDep(i, j, SDepKind::Output, 0);
                            found = true;
                            break;
                        }
                    }
                    if (found) break;
                }
            }
        }
    }

    // Build WAR (anti) dependencies: use → later def that clobbers the reg
    for (unsigned i = 0; i < sunits_.size(); i++) {
        for (auto& u : sunits_[i].inst->uses) {
            if (u.kind != lir::LOperand::Reg) continue;
            for (unsigned j = i + 1; j < sunits_.size(); j++) {
                for (auto& d : sunits_[j].inst->defs) {
                    if (regAlias(d, u.reg)) {
                        addDep(i, j, SDepKind::Anti, 0);
                        goto nextUse;
                    }
                }
            }
            nextUse:;
        }
    }

    // Build memory dependencies: sequential order for loads/stores/calls
    int lastMem = -1;
    for (unsigned i = 0; i < sunits_.size(); i++) {
        auto op = sunits_[i].inst->op;
        bool isMem = (op == lir::LOp::LDR_imm || op == lir::LOp::LDR_reg ||
                      op == lir::LOp::LDRB_imm || op == lir::LOp::STR_imm ||
                      op == lir::LOp::STR_reg || op == lir::LOp::STRB_imm ||
                      op == lir::LOp::BL);
        if (isMem) {
            if (lastMem >= 0)
                addDep(static_cast<unsigned>(lastMem), i, SDepKind::Memory, 0);
            lastMem = static_cast<int>(i);
        }
    }

    // Build control dependencies: branches/returns must come after everything
    for (unsigned i = 0; i < sunits_.size(); i++) {
        auto op = sunits_[i].inst->op;
        bool isTerm = (op == lir::LOp::B || op == lir::LOp::BCOND ||
                       op == lir::LOp::CBZ || op == lir::LOp::CBNZ ||
                       op == lir::LOp::RET || op == lir::LOp::BL);
        if (isTerm) {
            for (unsigned j = 0; j < i; j++) {
                auto op2 = sunits_[j].inst->op;
                bool isTerm2 = (op2 == lir::LOp::B || op2 == lir::LOp::BCOND ||
                                op2 == lir::LOp::CBZ || op2 == lir::LOp::CBNZ ||
                                op2 == lir::LOp::RET || op2 == lir::LOp::BL);
                if (!isTerm2)
                    addDep(j, i, SDepKind::Control, 0);
            }
        }
    }
}

} } // namespace sycc::codegen
