#include "opt/pass.h"
#include "opt/phase4_trace.h"
#include "lowering/lower_hir_to_loop.h"
#include "lowering/lower_loop_to_affine.h"
#include "ir/hir.h"
#include "ir/loop_registry.h"

#include <algorithm>
#include <cstdlib>
#include <unordered_map>
#include <unordered_set>

using namespace hir;

namespace {

constexpr const char* kAddrRecPtrSlotTag = "__addrrec_ptrslot";

const Instr* findDef(const Function& func, int reg) {
    if (reg <= 0) return nullptr;
    for (const auto& block : func.blocks) {
        for (const auto& inst : block.instrs) {
            if (inst.dest == reg) return &inst;
        }
    }
    return nullptr;
}

bool isConstIntReg(const Function& func, int reg, int32_t& value) {
    const auto* def = findDef(func, reg);
    if (!def) return false;
    if ((def->op == Op::Copy || def->op == Op::Add) && def->args.empty()) {
        value = def->imm;
        return true;
    }
    return false;
}

bool isLoadFromLoopIndex(const Function& func, int reg, const loop::CanonicalLoop& loop) {
    const auto* def = findDef(func, reg);
    return def && def->op == Op::Load && def->args.size() == 1 && def->args[0] == loop.index_addr_reg;
}

bool loopWritesToAddress(const Function& func, const loop::CanonicalLoop& loop, int addrReg) {
    for (int bi : loop.region_blocks) {
        if (bi < 0 || bi >= static_cast<int>(func.blocks.size())) continue;
        for (const auto& inst : func.blocks[bi].instrs) {
            if ((inst.op == Op::Store || inst.op == Op::MemZero || inst.op == Op::MemSet || inst.op == Op::MemCopy) &&
                !inst.args.empty() && inst.args[0] == addrReg) {
                return true;
            }
        }
    }
    return false;
}

bool isInvariantForLoop(const Function& func, const loop::CanonicalLoop& loop, int reg) {
    if (reg <= 0) return false;
    if (std::find(func.paramRegs.begin(), func.paramRegs.end(), reg) != func.paramRegs.end()) return true;

    int defBlock = -1;
    const Instr* def = nullptr;
    for (int bi = 0; bi < static_cast<int>(func.blocks.size()); ++bi) {
        for (const auto& inst : func.blocks[bi].instrs) {
            if (inst.dest == reg) {
                def = &inst;
                defBlock = bi;
                break;
            }
        }
        if (def) break;
    }
    if (!def) return false;
    if (!loop::containsBlock(loop, defBlock)) return true;

    if (def->op == Op::Load && def->args.size() == 1) {
        return isInvariantForLoop(func, loop, def->args[0]) &&
               !loopWritesToAddress(func, loop, def->args[0]);
    }

    switch (def->op) {
        case Op::Copy:
            if (def->args.empty()) return true;
            return def->args.size() == 1 &&
                   isInvariantForLoop(func, loop, def->args[0]);
        case Op::Add:
        case Op::Sub:
        case Op::Mul:
        case Op::GEP:
            if (def->args.size() != 2) return false;
            return isInvariantForLoop(func, loop, def->args[0]) &&
                   isInvariantForLoop(func, loop, def->args[1]);
        case Op::GlobalAddr:
            return true;
        default:
            return false;
    }
}

bool matchIndexExpr(const Function& func, const loop::CanonicalLoop& loop, int reg, int& invariantReg) {
    invariantReg = -1;
    if (isLoadFromLoopIndex(func, reg, loop)) return true;

    const auto* def = findDef(func, reg);
    if (!def || def->args.size() != 2) return false;
    if (def->op == Op::Mul) {
        if (isLoadFromLoopIndex(func, def->args[0], loop) && isInvariantForLoop(func, loop, def->args[1])) {
            invariantReg = def->args[1];
            return true;
        }
        if (isLoadFromLoopIndex(func, def->args[1], loop) && isInvariantForLoop(func, loop, def->args[0])) {
            invariantReg = def->args[0];
            return true;
        }
        return false;
    }
    if (def->op != Op::Add) return false;

    if (isLoadFromLoopIndex(func, def->args[0], loop) && isInvariantForLoop(func, loop, def->args[1])) {
        invariantReg = def->args[1];
        return true;
    }
    if (isLoadFromLoopIndex(func, def->args[1], loop) && isInvariantForLoop(func, loop, def->args[0])) {
        invariantReg = def->args[0];
        return true;
    }
    int nestedInvariant = -1;
    if (matchIndexExpr(func, loop, def->args[0], nestedInvariant) && isInvariantForLoop(func, loop, def->args[1])) {
        invariantReg = def->args[1];
        return true;
    }
    if (matchIndexExpr(func, loop, def->args[1], nestedInvariant) && isInvariantForLoop(func, loop, def->args[0])) {
        invariantReg = def->args[0];
        return true;
    }

    const auto* lhs = findDef(func, def->args[0]);
    const auto* rhs = findDef(func, def->args[1]);
    auto matchesMulStride = [&](const Instr* mulDef, int otherReg) -> bool {
        if (!mulDef || mulDef->op != Op::Mul || mulDef->args.size() != 2) return false;
        if (!isLoadFromLoopIndex(func, otherReg, loop)) return false;
        if (isLoadFromLoopIndex(func, mulDef->args[0], loop) && isInvariantForLoop(func, loop, mulDef->args[1])) {
            invariantReg = mulDef->args[1];
            return true;
        }
        if (isLoadFromLoopIndex(func, mulDef->args[1], loop) && isInvariantForLoop(func, loop, mulDef->args[0])) {
            invariantReg = mulDef->args[0];
            return true;
        }
        return false;
    };
    if (matchesMulStride(lhs, def->args[1])) return true;
    if (matchesMulStride(rhs, def->args[0])) return true;
    return false;
}

int nextVirtualReg(const Function& func) {
    int next = 1;
    for (const auto& block : func.blocks) {
        for (const auto& inst : block.instrs) {
            next = std::max(next, inst.dest + 1);
            for (int arg : inst.args) next = std::max(next, arg + 1);
        }
    }
    for (int reg : func.paramRegs) next = std::max(next, reg + 1);
    return next;
}

bool isArrayParamBase(const Function& func, int reg) {
    if (reg <= 0) return false;
    if (std::find(func.paramRegs.begin(), func.paramRegs.end(), reg) != func.paramRegs.end()) {
        auto idx = std::find(func.paramRegs.begin(), func.paramRegs.end(), reg) - func.paramRegs.begin();
        return idx >= 0 &&
               static_cast<size_t>(idx) < func.paramTypes.size() &&
               func.paramTypes[static_cast<size_t>(idx)].isArray() &&
               func.paramTypes[static_cast<size_t>(idx)].prim == common::PrimType::Int;
    }

    const auto* def = findDef(func, reg);
    if (!def) return false;

    if (def->op == Op::Load && def->args.size() == 1) {
        return isArrayParamBase(func, def->args[0]);
    }

    if (def->op == Op::GEP && def->args.size() == 2) {
        return isArrayParamBase(func, def->args[0]);
    }

    return false;
}

int countArrayParams(const Function& func) {
    int count = 0;
    for (const auto& ty : func.paramTypes) {
        if (ty.isArray()) ++count;
    }
    return count;
}

bool containsCurrentLoopIndex(const Function& func, const loop::CanonicalLoop& loop, int reg) {
    if (reg <= 0) return false;
    if (isLoadFromLoopIndex(func, reg, loop)) return true;

    const auto* def = findDef(func, reg);
    if (!def) return false;
    if ((def->op == Op::Add || def->op == Op::Mul) && def->args.size() == 2) {
        return containsCurrentLoopIndex(func, loop, def->args[0]) ||
               containsCurrentLoopIndex(func, loop, def->args[1]);
    }
    return false;
}

bool splitRecurrenceIndex(const Function& func,
                          const loop::CanonicalLoop& loop,
                          int reg,
                          int& prefixReg) {
    prefixReg = -1;
    if (isLoadFromLoopIndex(func, reg, loop)) return true;

    const auto* def = findDef(func, reg);
    if (!def || def->op != Op::Add || def->args.size() != 2) return false;

    if (containsCurrentLoopIndex(func, loop, def->args[0]) &&
        isInvariantForLoop(func, loop, def->args[1])) {
        prefixReg = def->args[1];
        return true;
    }
    if (containsCurrentLoopIndex(func, loop, def->args[1]) &&
        isInvariantForLoop(func, loop, def->args[0])) {
        prefixReg = def->args[0];
        return true;
    }
    return false;
}

int materializeInvariantInPreheader(Function& func,
                                    const loop::CanonicalLoop& loop,
                                    BasicBlock& preheader,
                                    int reg,
                                    int& nextReg,
                                    std::unordered_map<int, int>& cache) {
    if (reg <= 0) return reg;
    if (std::find(func.paramRegs.begin(), func.paramRegs.end(), reg) != func.paramRegs.end()) return reg;

    auto cached = cache.find(reg);
    if (cached != cache.end()) return cached->second;

    int defBlock = -1;
    const Instr* def = nullptr;
    for (int bi = 0; bi < static_cast<int>(func.blocks.size()); ++bi) {
        for (const auto& inst : func.blocks[bi].instrs) {
            if (inst.dest == reg) {
                def = &inst;
                defBlock = bi;
                break;
            }
        }
        if (def) break;
    }
    if (!def) return reg;
    if (!loop::containsBlock(loop, defBlock) || defBlock == loop.preheader) return reg;

    Instr cloned = *def;
    cloned.dest = nextReg++;
    cache[reg] = cloned.dest;
    for (int& arg : cloned.args) {
        arg = materializeInvariantInPreheader(func, loop, preheader, arg, nextReg, cache);
    }
    preheader.instrs.insert(preheader.instrs.end() - 1, cloned);
    return cloned.dest;
}

} // namespace

class AddressRecurrencePass : public Pass {
public:
    std::string name() const override { return "address-recurrence"; }
    AnalysisKey invalidates() const override { return AnalysisKey::CFG | AnalysisKey::UseCount; }

    bool run(Function& func, AnalysisManager& /*am*/) override {
        auto loopView = lowering::lowerHIRToLoop(func);
        bool changed = false;
        int nextReg = nextVirtualReg(func);

        for (auto it = loopView.loops.rbegin(); it != loopView.loops.rend(); ++it) {
            const auto& loopDesc = *it;
            if (countArrayParams(func) != 1) continue;
            if (!loopDesc.is_counted || loopDesc.step_imm != 1) continue;
            if (loopDesc.preheader < 0 || loopDesc.body_entry < 0 || loopDesc.latch < 0) continue;
            if (loopDesc.body_entry != loopDesc.latch) continue;
            if (loopDesc.preheader >= static_cast<int>(func.blocks.size()) ||
                loopDesc.body_entry >= static_cast<int>(func.blocks.size())) {
                continue;
            }

            auto& preheader = func.blocks[loopDesc.preheader];
            auto& body = func.blocks[loopDesc.body_entry];
            if (preheader.instrs.empty() || body.instrs.empty()) continue;

            for (size_t ii = 0; ii < body.instrs.size(); ++ii) {
                auto& inst = body.instrs[ii];
                if (inst.op != Op::GEP || inst.args.size() != 2) continue;
                const bool safeBase =
                    isArrayParamBase(func, inst.args[0]) ||
                    isInvariantForLoop(func, loopDesc, inst.args[0]);
                if (!safeBase) {
                    continue;
                }

                int prefixReg = -1;
                if (!splitRecurrenceIndex(func, loopDesc, inst.args[1], prefixReg)) continue;

                int initIndexReg = loopDesc.init_reg;
                if (prefixReg > 0) {
                    int32_t initValue = 0;
                    if (!isConstIntReg(func, loopDesc.init_reg, initValue) || initValue != 0) {
                        continue;
                    }
                    initIndexReg = prefixReg;
                }

                std::unordered_map<int, int> materialized;
                const int baseInitReg =
                    materializeInvariantInPreheader(func, loopDesc, preheader, inst.args[0], nextReg, materialized);
                const int initOffsetReg =
                    materializeInvariantInPreheader(func, loopDesc, preheader, initIndexReg, nextReg, materialized);
                if (std::getenv("ADDR_REC_DEBUG")) {
                    std::cerr << "[addr-rec] body_gep=" << inst.dest
                              << " base=" << inst.args[0]
                              << " initIndex=" << initIndexReg
                              << " materialized_base=" << baseInitReg
                              << " materialized_index=" << initOffsetReg
                              << " preheader=" << loopDesc.preheader
                              << " body=" << loopDesc.body_entry << "\n";
                }

                const int ptrSlotReg = nextReg++;
                const int ptrInitReg = nextReg++;
                const int ptrStepReg = nextReg++;
                const int ptrNextReg = nextReg++;

                const auto insertAtPreheaderEnd = [&](Instr instr) {
                    preheader.instrs.insert(preheader.instrs.end() - 1, std::move(instr));
                };

                Instr ptrSlot;
                ptrSlot.op = Op::Alloca;
                ptrSlot.dest = ptrSlotReg;
                ptrSlot.imm = 8;
                ptrSlot.type = common::ptrTy();
                insertAtPreheaderEnd(std::move(ptrSlot));

                Instr ptrInit;
                ptrInit.op = Op::GEP;
                ptrInit.dest = ptrInitReg;
                ptrInit.args = {baseInitReg, initOffsetReg};
                ptrInit.type = common::ptrTy();
                insertAtPreheaderEnd(std::move(ptrInit));

                Instr storeInit;
                storeInit.op = Op::Store;
                storeInit.args = {ptrSlotReg, ptrInitReg};
                storeInit.type = common::ptrTy();
                storeInit.funcName = kAddrRecPtrSlotTag;
                insertAtPreheaderEnd(std::move(storeInit));

                const int currentPtrReg = inst.dest;
                inst.op = Op::Load;
                inst.args = {ptrSlotReg};
                inst.type = common::ptrTy();
                inst.imm = 0;
                inst.label.clear();
                inst.strVal.clear();
                inst.funcName = kAddrRecPtrSlotTag;

                Instr stepConst;
                stepConst.op = Op::Copy;
                stepConst.dest = ptrStepReg;
                stepConst.args = {};
                stepConst.imm = 1;

                Instr ptrNext;
                ptrNext.op = Op::GEP;
                ptrNext.dest = ptrNextReg;
                ptrNext.args = {currentPtrReg, ptrStepReg};
                ptrNext.type = common::ptrTy();

                Instr storeNext;
                storeNext.op = Op::Store;
                storeNext.args = {ptrSlotReg, ptrNextReg};
                storeNext.type = common::ptrTy();
                storeNext.funcName = kAddrRecPtrSlotTag;

                body.instrs.insert(body.instrs.end() - 1, std::move(stepConst));
                body.instrs.insert(body.instrs.end() - 1, std::move(ptrNext));
                body.instrs.insert(body.instrs.end() - 1, std::move(storeNext));

                if (phase4_trace::enabled()) {
                    phase4_trace::noteAddressRecurrenceHit();
                }
                changed = true;
                return true;
            }
        }

        return changed;
    }
};

REGISTER_PASS(AddressRecurrencePass);
