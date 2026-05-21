#include "lowering/lower_loop_to_affine.h"

#include <algorithm>
#include <unordered_map>

namespace lowering {

namespace {

static const hir::Instr* findDef(const hir::Function& func, int reg) {
    if (reg <= 0) return nullptr;
    for (const auto& block : func.blocks) {
        for (const auto& instr : block.instrs) {
            if (instr.dest == reg) return &instr;
        }
    }
    return nullptr;
}

static std::unordered_map<int, int> buildDefBlocks(const hir::Function& func) {
    std::unordered_map<int, int> defBlocks;
    for (int bi = 0; bi < static_cast<int>(func.blocks.size()); ++bi) {
        for (const auto& instr : func.blocks[bi].instrs) {
            if (instr.dest > 0) defBlocks[instr.dest] = bi;
        }
    }
    return defBlocks;
}

static bool isIntConstReg(const hir::Function& func, int reg) {
    const auto* def = findDef(func, reg);
    return def && def->op == hir::Op::Add && def->args.empty();
}

static bool isInvariantReg(
    const hir::Function& func,
    const loop::CanonicalLoop& owningLoop,
    int reg,
    const std::unordered_map<int, int>& defBlocks
) {
    if (reg <= 0) return false;
    if (std::find(func.paramRegs.begin(), func.paramRegs.end(), reg) != func.paramRegs.end()) return true;
    auto it = defBlocks.find(reg);
    if (it == defBlocks.end()) return true;
    if (!loop::containsBlock(owningLoop, it->second)) return true;

    const auto* def = findDef(func, reg);
    if (!def) return false;
    if (def->op == hir::Op::Load && def->args.size() == 1) {
        return isInvariantReg(func, owningLoop, def->args[0], defBlocks);
    }
    return false;
}

static bool isAffineIndexForLoop(
    const hir::Function& func,
    const loop::CanonicalLoop& owningLoop,
    int reg,
    const std::unordered_map<int, int>& defBlocks,
    int depth = 0
) {
    if (reg <= 0 || depth > 8) return false;
    if (isIntConstReg(func, reg)) return true;
    if (isInvariantReg(func, owningLoop, reg, defBlocks)) return true;

    const auto* def = findDef(func, reg);
    if (!def) return false;

    switch (def->op) {
        case hir::Op::Load:
            return def->args.size() == 1 && def->args[0] == owningLoop.index_addr_reg;
        case hir::Op::Copy:
            if (def->args.empty()) return true;
            return def->args.size() == 1 &&
                   isAffineIndexForLoop(func, owningLoop, def->args[0], defBlocks, depth + 1);
        case hir::Op::Add:
        case hir::Op::Sub:
            return def->args.size() == 2 &&
                   isAffineIndexForLoop(func, owningLoop, def->args[0], defBlocks, depth + 1) &&
                   isAffineIndexForLoop(func, owningLoop, def->args[1], defBlocks, depth + 1);
        case hir::Op::Mul:
            return def->args.size() == 2 &&
                   ((isAffineIndexForLoop(func, owningLoop, def->args[0], defBlocks, depth + 1) &&
                     (isIntConstReg(func, def->args[1]) ||
                      isInvariantReg(func, owningLoop, def->args[1], defBlocks))) ||
                    (isAffineIndexForLoop(func, owningLoop, def->args[1], defBlocks, depth + 1) &&
                     (isIntConstReg(func, def->args[0]) ||
                      isInvariantReg(func, owningLoop, def->args[0], defBlocks))));
        default:
            return false;
    }
}

static int extractStrideRegForLoop(
    const hir::Function& func,
    const loop::CanonicalLoop& owningLoop,
    int reg,
    const std::unordered_map<int, int>& defBlocks
) {
    const auto* def = findDef(func, reg);
    if (!def || def->op != hir::Op::Mul || def->args.size() != 2) return -1;

    if (isAffineIndexForLoop(func, owningLoop, def->args[0], defBlocks) &&
        isInvariantReg(func, owningLoop, def->args[1], defBlocks)) {
        return def->args[1];
    }
    if (isAffineIndexForLoop(func, owningLoop, def->args[1], defBlocks) &&
        isInvariantReg(func, owningLoop, def->args[0], defBlocks)) {
        return def->args[0];
    }
    return -1;
}

static const loop::CanonicalLoop* findOwningLoop(const loop::LoopFunctionView& view, int blockIndex) {
    const loop::CanonicalLoop* best = nullptr;
    for (const auto& candidate : view.loops) {
        if (!loop::containsBlock(candidate, blockIndex)) continue;
        if (!best || candidate.depth > best->depth ||
            (candidate.depth == best->depth &&
             candidate.region_blocks.size() < best->region_blocks.size())) {
            best = &candidate;
        }
    }
    return best;
}

} // namespace

affine::AffineFunctionView lowerLoopToAffine(loop::LoopFunctionView& view) {
    affine::AffineFunctionView affineView;
    affineView.function = view.function;
    affineView.loop_view = &view;

    if (!view.function) {
        return affineView;
    }

    const auto defBlocks = buildDefBlocks(*view.function);

    for (int bi = 0; bi < static_cast<int>(view.function->blocks.size()); ++bi) {
        const auto* owningLoop = findOwningLoop(view, bi);
        if (!owningLoop) continue;

        const auto& block = view.function->blocks[bi];
        for (const auto& instr : block.instrs) {
            if (instr.op != hir::Op::GEP || instr.args.size() != 2) {
                continue;
            }
            if (!isAffineIndexForLoop(*view.function, *owningLoop, instr.args[1], defBlocks)) {
                continue;
            }

            affine::AffineAccess access;
            access.addr_reg = instr.dest;
            access.loop_header = owningLoop->header;
            access.block_index = bi;
            access.base_reg = instr.args[0];
            access.index_reg = instr.args[1];
            access.offset = instr.imm;
            access.stride = 1;
            access.stride_reg = extractStrideRegForLoop(*view.function, *owningLoop, instr.args[1], defBlocks);
            access.valid = true;
            affineView.accesses.push_back(access);
        }
    }

    return affineView;
}

} // namespace lowering
