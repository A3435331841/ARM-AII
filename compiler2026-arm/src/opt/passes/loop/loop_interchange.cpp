#include "opt/pass.h"
#include "ir/hir.h"
#include "ir/loop_registry.h"

#include <algorithm>

using namespace hir;

namespace {

const Instr* findDef(const Function& func, int reg) {
    if (reg <= 0) return nullptr;
    for (const auto& block : func.blocks) {
        for (const auto& inst : block.instrs) {
            if (inst.dest == reg) return &inst;
        }
    }
    return nullptr;
}

const loop::CanonicalLoop* findLoopByHeader(const loop::LoopFunctionView& view, int header) {
    for (const auto& desc : view.loops) {
        if (desc.header == header) return &desc;
    }
    return nullptr;
}

bool isConstOneReg(const Function& func, int reg) {
    const auto* def = findDef(func, reg);
    return def &&
           (def->op == Op::Copy || def->op == Op::Add) &&
           def->args.empty() &&
           def->imm == 1;
}

bool isLoadFromLoopIndex(const Function& func, int reg, const loop::CanonicalLoop& loop) {
    const auto* def = findDef(func, reg);
    return def && def->op == Op::Load && def->args.size() == 1 && def->args[0] == loop.index_addr_reg;
}

bool exprUsesLoopIndex(const Function& func, int reg, const loop::CanonicalLoop& loop, int depth = 0) {
    if (reg <= 0 || depth > 8) return false;
    if (isLoadFromLoopIndex(func, reg, loop)) return true;

    const auto* def = findDef(func, reg);
    if (!def) return false;
    switch (def->op) {
        case Op::Copy:
            return def->args.size() == 1 &&
                   exprUsesLoopIndex(func, def->args[0], loop, depth + 1);
        case Op::Add:
        case Op::Sub:
        case Op::Mul:
            return def->args.size() == 2 &&
                   (exprUsesLoopIndex(func, def->args[0], loop, depth + 1) ||
                    exprUsesLoopIndex(func, def->args[1], loop, depth + 1));
        default:
            return false;
    }
}

bool gepIndexUsesBothLoops(const Function& func,
                           int addrReg,
                           const loop::CanonicalLoop& outer,
                           const loop::CanonicalLoop& inner) {
    const auto* gep = findDef(func, addrReg);
    if (!gep || gep->op != Op::GEP || gep->args.size() != 2) return false;
    return exprUsesLoopIndex(func, gep->args[1], outer) &&
           exprUsesLoopIndex(func, gep->args[1], inner);
}

struct IncrementPattern {
    int loadIndex = -1;
    int storeIndex = -1;
};

bool matchIndexIncrement(const Function& func,
                         const BasicBlock& block,
                         int addrReg,
                         const std::string& branchLabel,
                         IncrementPattern& pattern) {
    if (block.instrs.empty() || block.instrs.back().op != Op::Br ||
        block.instrs.back().label != branchLabel) {
        return false;
    }

    for (int ii = static_cast<int>(block.instrs.size()) - 2; ii >= 0; --ii) {
        const auto& inst = block.instrs[static_cast<size_t>(ii)];
        if (inst.op != Op::Store || inst.args.size() != 2 || inst.args[0] != addrReg) continue;

        const auto* addDef = findDef(func, inst.args[1]);
        if (!addDef || addDef->op != Op::Add || addDef->args.size() != 2) return false;

        auto matchesAdd = [&](int loadReg, int constReg) {
            const auto* loadDef = findDef(func, loadReg);
            if (!loadDef || loadDef->op != Op::Load || loadDef->args.size() != 1 || loadDef->args[0] != addrReg) {
                return false;
            }
            if (!isConstOneReg(func, constReg)) return false;
            return true;
        };

        int loadReg = -1;
        if (matchesAdd(addDef->args[0], addDef->args[1])) {
            loadReg = addDef->args[0];
        } else if (matchesAdd(addDef->args[1], addDef->args[0])) {
            loadReg = addDef->args[1];
        } else {
            return false;
        }

        for (size_t li = 0; li < block.instrs.size(); ++li) {
            const auto& maybeLoad = block.instrs[li];
            if (maybeLoad.dest == loadReg) {
                pattern.loadIndex = static_cast<int>(li);
                pattern.storeIndex = ii;
                return maybeLoad.op == Op::Load &&
                       maybeLoad.args.size() == 1 &&
                       maybeLoad.args[0] == addrReg;
            }
        }
        return false;
    }
    return false;
}

bool resetBlockMatches(const BasicBlock& block,
                       int addrReg,
                       int initReg,
                       const std::string& nextLabel) {
    if (block.instrs.empty() || block.instrs.back().op != Op::Br ||
        block.instrs.back().label != nextLabel) {
        return false;
    }

    bool sawResetStore = false;
    for (size_t ii = 0; ii + 1 < block.instrs.size(); ++ii) {
        const auto& inst = block.instrs[ii];
        if (inst.op == Op::Store && inst.args.size() == 2 && inst.args[0] == addrReg && inst.args[1] == initReg) {
            if (sawResetStore) return false;
            sawResetStore = true;
            continue;
        }
        switch (inst.op) {
            case Op::Copy:
            case Op::Add:
            case Op::Sub:
            case Op::Mul:
                break;
            default:
                return false;
        }
    }
    return sawResetStore;
}

bool bodySafeForInterchange(const Function& func,
                            const loop::CanonicalLoop& outer,
                            const loop::CanonicalLoop& inner,
                            const BasicBlock& block,
                            const IncrementPattern& increment) {
    if (increment.loadIndex < 0 || increment.storeIndex < 0) return false;
    if (block.instrs.empty() || block.instrs.back().op != Op::Br) return false;

    for (size_t ii = 0; ii + 1 < block.instrs.size(); ++ii) {
        if (static_cast<int>(ii) == increment.loadIndex || static_cast<int>(ii) == increment.storeIndex) continue;
        const auto& inst = block.instrs[ii];

        switch (inst.op) {
            case Op::Load:
                if (inst.args.size() != 1) return false;
                if (inst.args[0] == outer.index_addr_reg || inst.args[0] == inner.index_addr_reg) break;
                if (!gepIndexUsesBothLoops(func, inst.args[0], outer, inner)) return false;
                break;
            case Op::Store:
                if (inst.args.size() != 2) return false;
                if (inst.args[0] == outer.index_addr_reg || inst.args[0] == inner.index_addr_reg) return false;
                if (!gepIndexUsesBothLoops(func, inst.args[0], outer, inner)) return false;
                break;
            case Op::GEP:
                if (inst.args.size() != 2 || !gepIndexUsesBothLoops(func, inst.dest, outer, inner)) return false;
                break;
            case Op::Copy:
            case Op::Add:
            case Op::Sub:
            case Op::Mul:
                break;
            default:
                return false;
        }
    }
    return true;
}

struct InterchangeCandidate {
    const loop::CanonicalLoop* outer = nullptr;
    const loop::CanonicalLoop* inner = nullptr;
    IncrementPattern innerBodyIncrement;
    IncrementPattern outerLatchIncrement;
};

bool findInterchangeCandidate(const Function& func,
                              const loop::LoopFunctionView& view,
                              InterchangeCandidate& candidate) {
    for (const auto& inner : view.loops) {
        if (inner.parent_header < 0) continue;
        const auto* outer = findLoopByHeader(view, inner.parent_header);
        if (!outer) continue;
        if (!outer->is_counted || !inner.is_counted) continue;
        if (outer->step_imm != 1 || inner.step_imm != 1) continue;
        if (outer->preheader < 0 || outer->body_entry < 0 || outer->latch < 0 || outer->exit < 0) continue;
        if (inner.preheader < 0 || inner.header < 0 || inner.body_entry < 0 || inner.exit < 0) continue;
        if (outer->region_blocks.size() != 5 || inner.region_blocks.size() != 2) continue;
        if (outer->body_entry != inner.preheader) continue;
        if (outer->latch != inner.exit) continue;
        if (inner.body_entry != inner.latch) continue;

        const auto& outerHeader = func.blocks[outer->header];
        const auto& outerBody = func.blocks[outer->body_entry];
        const auto& innerHeader = func.blocks[inner.header];
        const auto& innerBody = func.blocks[inner.body_entry];
        const auto& outerLatch = func.blocks[outer->latch];

        if (outerHeader.instrs.empty() || outerHeader.instrs.back().op != Op::CondBr ||
            outerHeader.instrs.back().label != outerBody.label ||
            outerHeader.instrs.back().strVal != func.blocks[outer->exit].label) {
            continue;
        }
        if (innerHeader.instrs.empty() || innerHeader.instrs.back().op != Op::CondBr ||
            innerHeader.instrs.back().label != innerBody.label ||
            innerHeader.instrs.back().strVal != outerLatch.label) {
            continue;
        }
        if (!resetBlockMatches(outerBody, inner.index_addr_reg, inner.init_reg, innerHeader.label)) continue;

        IncrementPattern innerBodyIncrement;
        if (!matchIndexIncrement(func, innerBody, inner.index_addr_reg, innerHeader.label, innerBodyIncrement)) continue;

        IncrementPattern outerLatchIncrement;
        if (!matchIndexIncrement(func, outerLatch, outer->index_addr_reg, outerHeader.label, outerLatchIncrement)) continue;

        if (!bodySafeForInterchange(func, *outer, inner, innerBody, innerBodyIncrement)) continue;

        candidate.outer = outer;
        candidate.inner = &inner;
        candidate.innerBodyIncrement = innerBodyIncrement;
        candidate.outerLatchIncrement = outerLatchIncrement;
        return true;
    }
    return false;
}

} // namespace

class LoopInterchangePass : public Pass {
public:
    std::string name() const override { return "loop-interchange"; }
    AnalysisKey requires() const override { return AnalysisKey::CFG; }
    AnalysisKey invalidates() const override {
        return AnalysisKey::CFG | AnalysisKey::LoopInfo | AnalysisKey::UseCount;
    }

    bool run(Function& func, AnalysisManager& /*am*/) override {
        const auto* view = loop::getLoopView(func);
        if (!view) return false;

        InterchangeCandidate candidate;
        if (!findInterchangeCandidate(func, *view, candidate)) return false;

        const auto& outer = *candidate.outer;
        const auto& inner = *candidate.inner;

        auto& entry = func.blocks[outer.preheader];
        auto& outerHeader = func.blocks[outer.header];
        auto& outerBody = func.blocks[outer.body_entry];
        auto& innerHeader = func.blocks[inner.header];
        auto& innerBody = func.blocks[inner.body_entry];
        auto& outerLatch = func.blocks[outer.latch];
        auto& exit = func.blocks[outer.exit];

        if (entry.instrs.empty() || entry.instrs.back().op != Op::Br ||
            entry.instrs.back().label != outerHeader.label) {
            return false;
        }

        entry.instrs.back().label = innerHeader.label;

        outerHeader.instrs.back().label = innerBody.label;
        outerHeader.instrs.back().strVal = outerLatch.label;

        innerHeader.instrs.back().label = outerBody.label;
        innerHeader.instrs.back().strVal = exit.label;

        for (auto& inst : outerBody.instrs) {
            if (inst.op == Op::Store && inst.args.size() == 2 && inst.args[0] == inner.index_addr_reg) {
                inst.args[0] = outer.index_addr_reg;
                inst.args[1] = outer.init_reg;
                break;
            }
        }
        outerBody.instrs.back().label = outerHeader.label;

        innerBody.instrs[static_cast<size_t>(candidate.innerBodyIncrement.loadIndex)].args[0] = outer.index_addr_reg;
        innerBody.instrs[static_cast<size_t>(candidate.innerBodyIncrement.storeIndex)].args[0] = outer.index_addr_reg;
        innerBody.instrs.back().label = outerHeader.label;

        outerLatch.instrs[static_cast<size_t>(candidate.outerLatchIncrement.loadIndex)].args[0] = inner.index_addr_reg;
        outerLatch.instrs[static_cast<size_t>(candidate.outerLatchIncrement.storeIndex)].args[0] = inner.index_addr_reg;
        outerLatch.instrs.back().label = innerHeader.label;

        return true;
    }
};

REGISTER_PASS(LoopInterchangePass);
