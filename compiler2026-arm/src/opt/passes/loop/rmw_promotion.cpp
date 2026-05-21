#include "opt/pass.h"
#include "opt/phase4_trace.h"
#include "ir/hir.h"
#include "ir/loop_registry.h"

#include <algorithm>
#include <unordered_map>
#include <unordered_set>

using namespace hir;

namespace {

const Instr* findDef(const Function& func, int reg, int* blockIndex = nullptr, int* instIndex = nullptr) {
    if (reg <= 0) return nullptr;
    for (int bi = 0; bi < static_cast<int>(func.blocks.size()); ++bi) {
        const auto& block = func.blocks[bi];
        for (int ii = 0; ii < static_cast<int>(block.instrs.size()); ++ii) {
            if (block.instrs[ii].dest != reg) continue;
            if (blockIndex) *blockIndex = bi;
            if (instIndex) *instIndex = ii;
            return &block.instrs[ii];
        }
    }
    return nullptr;
}

bool isAllocaAddress(const Function& func, int reg) {
    const auto* def = findDef(func, reg);
    return def && def->op == Op::Alloca;
}

bool blockHasBarrier(const BasicBlock& block) {
    for (const auto& inst : block.instrs) {
        if (inst.op == Op::Call || inst.op == Op::SysYCall ||
            inst.op == Op::MemZero || inst.op == Op::MemSet || inst.op == Op::MemCopy) {
            return true;
        }
    }
    return false;
}

bool usesRegisterTransitively(const Function& func, int reg, int needle, std::unordered_set<int>& seen) {
    if (reg <= 0) return false;
    if (reg == needle) return true;
    if (!seen.insert(reg).second) return false;

    const auto* def = findDef(func, reg);
    if (!def) return false;
    for (int arg : def->args) {
        if (usesRegisterTransitively(func, arg, needle, seen)) return true;
    }
    return false;
}

bool usesRegisterTransitively(const Function& func, int reg, int needle) {
    std::unordered_set<int> seen;
    return usesRegisterTransitively(func, reg, needle, seen);
}

int nextVirtualReg(const Function& func) {
    int next = 1;
    for (int reg : func.paramRegs) next = std::max(next, reg + 1);
    for (const auto& block : func.blocks) {
        for (const auto& inst : block.instrs) {
            next = std::max(next, inst.dest + 1);
            for (int arg : inst.args) next = std::max(next, arg + 1);
        }
    }
    return next;
}

struct RMWCandidate {
    int addrReg = -1;
    int loadReg = -1;
    int newValueReg = -1;
    int loadIndex = -1;
    int storeIndex = -1;
};

bool findRMWCandidate(const Function& func, const loop::CanonicalLoop& loop, RMWCandidate& candidate) {
    if (loop.body_entry < 0 || loop.body_entry >= static_cast<int>(func.blocks.size())) return false;
    if (loop.body_entry != loop.latch) return false;
    if (loop.region_blocks.size() != 2) return false;
    if (loop.exit_blocks.size() != 1) return false;
    if (blockHasBarrier(func.blocks[loop.body_entry])) return false;

    const auto& body = func.blocks[loop.body_entry];
    if (body.instrs.empty() || body.instrs.back().op != Op::Br) return false;
    for (int ii = 0; ii < static_cast<int>(body.instrs.size()); ++ii) {
        const auto& inst = body.instrs[ii];
        if (inst.op != Op::Store || inst.args.size() != 2) continue;
        if (inst.args[0] == loop.index_addr_reg) continue;
        if (!isAllocaAddress(func, inst.args[0])) continue;

        int addrReg = inst.args[0];
        int storeCount = 0;
        int loadCount = 0;
        int loopRegionLoadCount = 0;
        int loopRegionStoreCount = 0;
        int loadIndex = -1;
        int loadReg = -1;
        bool usedOutsideBody = false;
        for (int bi : loop.region_blocks) {
            if (bi < 0 || bi >= static_cast<int>(func.blocks.size())) continue;
            const auto& regionBlock = func.blocks[bi];
            for (int jj = 0; jj < static_cast<int>(regionBlock.instrs.size()); ++jj) {
                const auto& other = regionBlock.instrs[jj];
                if (other.op == Op::Store && other.args.size() == 2 && other.args[0] == addrReg) {
                    ++loopRegionStoreCount;
                    if (bi == loop.body_entry) ++storeCount;
                }
                if (other.op == Op::Load && other.args.size() == 1 && other.args[0] == addrReg) {
                    ++loopRegionLoadCount;
                    if (bi == loop.body_entry) {
                        ++loadCount;
                        loadIndex = jj;
                        loadReg = other.dest;
                    } else {
                        usedOutsideBody = true;
                    }
                }
            }
        }
        if (storeCount != 1 || loadCount != 1 || loadReg <= 0) continue;
        if (loopRegionLoadCount != 1 || loopRegionStoreCount != 1) continue;
        if (usedOutsideBody) continue;

        int defBlock = -1;
        const auto* newValueDef = findDef(func, inst.args[1], &defBlock, nullptr);
        if (!newValueDef || defBlock != loop.body_entry) continue;
        if (newValueDef->args.size() != 2) continue;
        if (newValueDef->op != Op::Add && newValueDef->op != Op::Sub && newValueDef->op != Op::Mul) continue;
        if (!usesRegisterTransitively(func, inst.args[1], loadReg)) continue;

        candidate.addrReg = addrReg;
        candidate.loadReg = loadReg;
        candidate.newValueReg = inst.args[1];
        candidate.loadIndex = loadIndex;
        candidate.storeIndex = ii;
        return true;
    }

    return false;
}

bool promoteCandidate(Function& func, const loop::CanonicalLoop& loop, const RMWCandidate& candidate, int& nextReg) {
    if (loop.preheader < 0 || loop.preheader >= static_cast<int>(func.blocks.size())) return false;
    if (loop.header < 0 || loop.header >= static_cast<int>(func.blocks.size())) return false;
    if (loop.exit < 0 || loop.exit >= static_cast<int>(func.blocks.size())) return false;
    if (loop.body_entry < 0 || loop.body_entry >= static_cast<int>(func.blocks.size())) return false;

    auto& preheader = func.blocks[loop.preheader];
    auto& header = func.blocks[loop.header];
    auto& body = func.blocks[loop.body_entry];
    auto& exit = func.blocks[loop.exit];
    if (preheader.instrs.empty()) return false;

    const int initReg = nextReg++;
    const int phiReg = nextReg++;

    Instr initLoad;
    initLoad.op = Op::Load;
    initLoad.dest = initReg;
    initLoad.args = {candidate.addrReg};
    initLoad.type = common::intTy();
    preheader.instrs.insert(preheader.instrs.end() - 1, std::move(initLoad));

    Instr phi;
    phi.op = Op::Phi;
    phi.dest = phiReg;
    phi.args = {initReg, candidate.newValueReg};
    phi.phi_labels = {preheader.label, func.blocks[loop.latch].label};
    phi.type = common::intTy();
    header.instrs.insert(header.instrs.begin(), std::move(phi));

    body.instrs[candidate.loadIndex].op = Op::Copy;
    body.instrs[candidate.loadIndex].args = {phiReg};
    body.instrs[candidate.loadIndex].imm = 0;
    body.instrs[candidate.loadIndex].label.clear();
    body.instrs[candidate.loadIndex].strVal.clear();
    body.instrs[candidate.loadIndex].funcName.clear();

    body.instrs.erase(body.instrs.begin() + candidate.storeIndex);

    Instr finalStore;
    finalStore.op = Op::Store;
    finalStore.args = {candidate.addrReg, phiReg};
    finalStore.type = common::intTy();
    exit.instrs.insert(exit.instrs.begin(), std::move(finalStore));
    return true;
}

} // namespace

class RMWPromotionPass : public Pass {
public:
    std::string name() const override { return "rmw-promotion"; }
    AnalysisKey invalidates() const override { return AnalysisKey::CFG | AnalysisKey::UseCount; }

    bool run(Function& func, AnalysisManager& /*am*/) override {
        const auto* view = loop::getLoopView(func);
        if (!view) return false;

        int nextReg = nextVirtualReg(func);
        for (const auto& loop : view->loops) {
            if (!loop.is_counted || loop.step_imm != 1) continue;
            RMWCandidate candidate;
            if (!findRMWCandidate(func, loop, candidate)) continue;
            if (!promoteCandidate(func, loop, candidate, nextReg)) continue;
            if (phase4_trace::enabled()) {
                phase4_trace::noteRmwPromotionHit();
            }
            return true;
        }
        return false;
    }
};

REGISTER_PASS(RMWPromotionPass);
