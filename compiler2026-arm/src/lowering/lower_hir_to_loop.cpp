#include "lowering/lower_hir_to_loop.h"
#include "analysis/cfg.h"

#include <algorithm>
#include <unordered_map>
#include <unordered_set>

namespace lowering {

namespace {

struct NaturalLoop {
    int header = -1;
    std::vector<int> latches;
    std::unordered_set<int> blocks;
};

static std::vector<NaturalLoop> collectNaturalLoops(
    const hir::Function& func,
    const CFGAnalysis& cfg,
    const DominatorAnalysis& dom
) {
    std::unordered_map<int, NaturalLoop> merged;
    for (int tail = 0; tail < static_cast<int>(func.blocks.size()); ++tail) {
        if (!cfg.isReachable(tail)) continue;
        for (int header : cfg.succs[tail]) {
            if (header < 0 || header >= static_cast<int>(func.blocks.size()) || header == tail) continue;
            if (!cfg.isReachable(header)) continue;

            const bool dominatesTail = dom.dominates(header, tail);
            const bool orderedBackedge = header <= tail;
            if (!dominatesTail && !orderedBackedge) continue;

            auto& loop = merged[header];
            loop.header = header;
            if (std::find(loop.latches.begin(), loop.latches.end(), tail) == loop.latches.end()) {
                loop.latches.push_back(tail);
            }
            loop.blocks.insert(header);
            loop.blocks.insert(tail);

            std::vector<int> stack = {tail};
            while (!stack.empty()) {
                int cur = stack.back();
                stack.pop_back();
                for (int pred : cfg.preds[cur]) {
                    if (pred == header) {
                        loop.blocks.insert(pred);
                        continue;
                    }
                    if (!loop.blocks.insert(pred).second) continue;
                    stack.push_back(pred);
                }
            }
        }
    }

    std::vector<NaturalLoop> loops;
    loops.reserve(merged.size());
    for (auto& [header, loop] : merged) {
        (void)header;
        std::sort(loop.latches.begin(), loop.latches.end());
        loops.push_back(std::move(loop));
    }
    std::sort(loops.begin(), loops.end(), [](const NaturalLoop& lhs, const NaturalLoop& rhs) {
        return lhs.header < rhs.header;
    });
    return loops;
}

static bool isStrictSuperset(const std::vector<int>& outer, const std::vector<int>& inner) {
    return outer.size() > inner.size() &&
           std::includes(outer.begin(), outer.end(), inner.begin(), inner.end());
}

} // namespace

static const hir::Instr* findDef(const hir::Function& func, int reg) {
    if (reg <= 0) return nullptr;
    for (const auto& block : func.blocks) {
        for (const auto& instr : block.instrs) {
            if (instr.dest == reg) return &instr;
        }
    }
    return nullptr;
}

static bool isIntConstReg(const hir::Function& func, int reg, int32_t& value) {
    const auto* def = findDef(func, reg);
    if (!def) return false;
    if (def->op != hir::Op::Add || !def->args.empty()) return false;
    value = def->imm;
    return true;
}

static bool regIsLoadFromAddr(const hir::Function& func, int reg, int addrReg) {
    const auto* def = findDef(func, reg);
    return def && def->op == hir::Op::Load && def->args.size() == 1 && def->args[0] == addrReg;
}

static bool tryMarkCountedLoop(
    const hir::Function& func,
    const NaturalLoop& srcLoop,
    loop::CanonicalLoop& dstLoop
) {
    if (srcLoop.header < 0 || srcLoop.latches.size() != 1) return false;
    if (srcLoop.header >= static_cast<int>(func.blocks.size())) return false;
    const auto& header = func.blocks[srcLoop.header];
    if (header.instrs.empty()) return false;
    const auto& tail = header.instrs.back();
    if (tail.op != hir::Op::CondBr || tail.args.size() != 1) return false;

    const auto* cmp = findDef(func, tail.args[0]);
    if (!cmp || cmp->args.size() != 2) return false;
    if (cmp->op != hir::Op::ILt && cmp->op != hir::Op::ILe &&
        cmp->op != hir::Op::IGt && cmp->op != hir::Op::IGe) {
        return false;
    }

    int indexAddr = -1;
    int boundReg = -1;

    const auto* lhsDef = findDef(func, cmp->args[0]);
    const auto* rhsDef = findDef(func, cmp->args[1]);
    if (lhsDef && lhsDef->op == hir::Op::Load && lhsDef->args.size() == 1) {
        indexAddr = lhsDef->args[0];
        dstLoop.index_reg = cmp->args[0];
        boundReg = cmp->args[1];
    } else if (rhsDef && rhsDef->op == hir::Op::Load && rhsDef->args.size() == 1) {
        indexAddr = rhsDef->args[0];
        dstLoop.index_reg = cmp->args[1];
        boundReg = cmp->args[0];
    } else {
        return false;
    }

    if (indexAddr < 0) return false;
    dstLoop.index_addr_reg = indexAddr;
    dstLoop.bound_reg = boundReg;

    if (dstLoop.preheader < 0 || dstLoop.preheader >= static_cast<int>(func.blocks.size())) return false;
    const auto& preheader = func.blocks[dstLoop.preheader];
    int initReg = -1;
    for (auto it = preheader.instrs.rbegin(); it != preheader.instrs.rend(); ++it) {
        if (it->op == hir::Op::Store && it->args.size() == 2 && it->args[0] == indexAddr) {
            initReg = it->args[1];
            break;
        }
    }
    if (initReg < 0) return false;
    dstLoop.init_reg = initReg;

    int latchIdx = srcLoop.latches.front();
    if (latchIdx < 0 || latchIdx >= static_cast<int>(func.blocks.size())) return false;
    const auto& latch = func.blocks[latchIdx];
    int stepReg = -1;
    for (auto it = latch.instrs.rbegin(); it != latch.instrs.rend(); ++it) {
        if (it->op != hir::Op::Store || it->args.size() != 2 || it->args[0] != indexAddr) continue;
        const auto* update = findDef(func, it->args[1]);
        if (!update || update->args.size() != 2) return false;
        if (update->op != hir::Op::Add && update->op != hir::Op::Sub) return false;

        int32_t constVal = 0;
        if (regIsLoadFromAddr(func, update->args[0], indexAddr) &&
            isIntConstReg(func, update->args[1], constVal) &&
            update->op == hir::Op::Add && constVal > 0) {
            stepReg = update->args[1];
            dstLoop.step_imm = constVal;
            break;
        }
        if (regIsLoadFromAddr(func, update->args[1], indexAddr) &&
            isIntConstReg(func, update->args[0], constVal) &&
            update->op == hir::Op::Add && constVal > 0) {
            stepReg = update->args[0];
            dstLoop.step_imm = constVal;
            break;
        }
        return false;
    }
    if (stepReg < 0) return false;
    dstLoop.step_reg = stepReg;
    dstLoop.is_counted = true;

    int32_t initValue = 0;
    int32_t boundValue = 0;
    if (isIntConstReg(func, dstLoop.init_reg, initValue) &&
        isIntConstReg(func, dstLoop.bound_reg, boundValue) &&
        dstLoop.step_imm > 0) {
        switch (cmp->op) {
            case hir::Op::ILt:
                if (initValue <= boundValue) {
                    dstLoop.exact_trip_count = (boundValue - initValue + dstLoop.step_imm - 1) / dstLoop.step_imm;
                }
                break;
            case hir::Op::ILe:
                if (initValue <= boundValue) {
                    dstLoop.exact_trip_count = (boundValue - initValue) / dstLoop.step_imm + 1;
                }
                break;
            default:
                break;
        }
    }
    return true;
}

loop::LoopFunctionView lowerHIRToLoop(hir::Function& func) {
    loop::LoopFunctionView view;
    view.function = &func;

    CFGAnalysis cfg;
    cfg.analyze(func);

    DominatorAnalysis dom;
    dom.analyze(func, cfg);

    auto loops = collectNaturalLoops(func, cfg, dom);

    for (const auto& srcLoop : loops) {
        loop::CanonicalLoop dstLoop;
        dstLoop.header = srcLoop.header;
        dstLoop.latch_blocks = srcLoop.latches;
        dstLoop.backedge_count = static_cast<int>(srcLoop.latches.size());

        if (srcLoop.latches.size() == 1) {
            dstLoop.latch = srcLoop.latches.front();
        }

        std::vector<int> outsidePreds;
        for (int pred : cfg.preds[srcLoop.header]) {
            if (!srcLoop.blocks.count(pred)) outsidePreds.push_back(pred);
        }
        if (outsidePreds.size() == 1) {
            dstLoop.preheader = outsidePreds.front();
        }

        std::vector<int> exits;
        for (int block : srcLoop.blocks) {
            for (int succ : cfg.succs[block]) {
                if (!srcLoop.blocks.count(succ)) {
                    exits.push_back(succ);
                }
            }
        }
        std::sort(exits.begin(), exits.end());
        exits.erase(std::unique(exits.begin(), exits.end()), exits.end());
        dstLoop.exit_blocks = exits;
        if (exits.size() == 1) {
            dstLoop.exit = exits.front();
        }

        if (srcLoop.header >= 0 && srcLoop.header < static_cast<int>(cfg.succs.size())) {
            for (int succ : cfg.succs[srcLoop.header]) {
                if (srcLoop.blocks.count(succ) && succ != srcLoop.header) {
                    dstLoop.body_entry = succ;
                    break;
                }
            }
        }
        dstLoop.region_blocks.assign(srcLoop.blocks.begin(), srcLoop.blocks.end());
        std::sort(dstLoop.region_blocks.begin(), dstLoop.region_blocks.end());

        dstLoop.is_counted = false;
        tryMarkCountedLoop(func, srcLoop, dstLoop);

        for (int blockIndex : dstLoop.region_blocks) {
            if (blockIndex < 0 || blockIndex >= static_cast<int>(func.blocks.size())) continue;
            for (const auto& inst : func.blocks[blockIndex].instrs) {
                if (inst.op == hir::Op::Call || inst.op == hir::Op::SysYCall) {
                    dstLoop.has_call_side_effect = true;
                }
                if (inst.op == hir::Op::Store || inst.op == hir::Op::MemZero ||
                    inst.op == hir::Op::MemSet || inst.op == hir::Op::MemCopy) {
                    dstLoop.has_memory_write = true;
                }
            }
        }
        view.loops.push_back(dstLoop);
    }

    std::vector<int> parents(view.loops.size(), -1);
    for (size_t i = 0; i < view.loops.size(); ++i) {
        size_t bestParent = view.loops.size();
        for (size_t j = 0; j < view.loops.size(); ++j) {
            if (i == j) continue;
            if (!isStrictSuperset(view.loops[j].region_blocks, view.loops[i].region_blocks)) continue;
            if (bestParent == view.loops.size() ||
                view.loops[j].region_blocks.size() < view.loops[bestParent].region_blocks.size()) {
                bestParent = j;
            }
        }
        if (bestParent != view.loops.size()) {
            parents[i] = static_cast<int>(bestParent);
            view.loops[i].parent_header = view.loops[bestParent].header;
        }
    }

    std::vector<int> depths(view.loops.size(), 0);
    auto computeDepth = [&](auto&& self, size_t idx) -> int {
        if (depths[idx] > 0) return depths[idx];
        if (parents[idx] < 0) return depths[idx] = 1;
        return depths[idx] = self(self, static_cast<size_t>(parents[idx])) + 1;
    };
    for (size_t i = 0; i < view.loops.size(); ++i) {
        view.loops[i].depth = computeDepth(computeDepth, i);
    }

    return view;
}

} // namespace lowering
