#include "opt/pass.h"
#include "opt/phase4_trace.h"
#include "analysis/cfg.h"
#include "ir/hir.h"
#include "ir/loop_registry.h"
#include <unordered_map>
#include <unordered_set>
#include <vector>
#include <algorithm>
#include <cmath>

using namespace hir;

// ============================================================
// 辅助函数
// ============================================================

static const Instr* findDefInFunction(const Function& func, int reg, int* defBlock = nullptr) {
    if (reg <= 0) return nullptr;
    for (size_t bi = 0; bi < func.blocks.size(); ++bi) {
        for (const auto& inst : func.blocks[bi].instrs) {
            if (inst.dest == reg) {
                if (defBlock) *defBlock = static_cast<int>(bi);
                return &inst;
            }
        }
    }
    return nullptr;
}

static bool isAllocaAddress(const Function& func, int reg) {
    const auto* def = findDefInFunction(func, reg);
    return def && def->op == Op::Alloca;
}

static bool isPureInvariantOp(Op op) {
    switch (op) {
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
    case Op::GlobalAddr:
    case Op::GEP:
        return true;
    default:
        return false;
    }
}

static bool isLoopInvariant(const Function& func, const CFGAnalysis& /*cfg*/,
                            int reg, int preheaderIdx,
                            const std::unordered_set<int>& regionBlocks,
                            const std::unordered_set<int>& hoisted,
                            std::unordered_set<int>* visiting = nullptr) {
    if (reg <= 0) return false;
    for (auto& p : func.paramRegs) if (p == reg) return true;
    if (hoisted.count(reg)) return true;

    int defBlock = -1;
    const auto* def = findDefInFunction(func, reg, &defBlock);
    if (!def) return true;  // 可能是函数参数
    if (!regionBlocks.count(defBlock)) {
        return defBlock <= preheaderIdx;
    }
    if (!isPureInvariantOp(def->op)) return false;

    std::unordered_set<int> localVisiting;
    if (!visiting) visiting = &localVisiting;
    if (!visiting->insert(reg).second) return false;
    for (int arg : def->args) {
        if (!isLoopInvariant(func, {}, arg, preheaderIdx, regionBlocks, hoisted, visiting)) {
            visiting->erase(reg);
            return false;
        }
    }
    visiting->erase(reg);
    return true;
}

static std::vector<int> findNaturalLoops(const Function& func, const CFGAnalysis& cfg) {
    if (const auto* view = loop::getLoopView(func)) {
        std::vector<int> headers;
        for (const auto& item : view->loops) headers.push_back(item.header);
        return headers;
    }
    std::vector<int> headers;
    for (size_t i = 0; i < func.blocks.size(); ++i) {
        for (int s : cfg.succs[i]) {
            if (s == static_cast<int>(i)) continue;  // 自循环跳过
            // 后向边：s 支配 i，说明 i→s 是后向边，s 是循环头
            // 简化：不需要支配信息，只要 i < s 就算
            // 这个简化版本依赖基本块排序
            if (static_cast<int>(i) >= s) {
                if (std::find(headers.begin(), headers.end(), s) == headers.end())
                    headers.push_back(s);
            }
        }
    }
    return headers;
}

static bool tryGetConstInt(const Function& func, int reg, int32_t& value) {
    const auto* def = findDefInFunction(func, reg);
    if (!def) return false;
    if ((def->op == Op::Copy || def->op == Op::Add) && def->args.empty()) {
        value = def->imm;
        return true;
    }
    return false;
}

static bool isLoopIndexLoad(const Function& func, int reg, const loop::CanonicalLoop& loop) {
    const auto* def = findDefInFunction(func, reg);
    return def && def->op == Op::Load && def->args.size() == 1 && def->args[0] == loop.index_addr_reg;
}

static int computeMaxReg(const Function& func) {
    int maxReg = 0;
    for (int reg : func.paramRegs) maxReg = std::max(maxReg, reg);
    for (const auto& block : func.blocks) {
        for (const auto& inst : block.instrs) {
            maxReg = std::max(maxReg, inst.dest);
            for (int arg : inst.args) maxReg = std::max(maxReg, arg);
        }
    }
    return maxReg;
}

static int materializeBoundForPreheader(const Function& func,
                                        const loop::CanonicalLoop& loop,
                                        BasicBlock& preheader,
                                        int reg,
                                        int& nextReg) {
    int defBlock = -1;
    const auto* def = findDefInFunction(func, reg, &defBlock);
    if (!def) return reg;
    if (defBlock == loop.preheader || defBlock < 0 || defBlock >= static_cast<int>(func.blocks.size())) {
        return reg;
    }
    if (!loop::containsBlock(loop, defBlock)) return reg;

    if (def->op == Op::Load && def->args.size() == 1) {
        Instr cloned = *def;
        cloned.dest = nextReg++;
        preheader.instrs.insert(preheader.instrs.end() - 1, std::move(cloned));
        return preheader.instrs[preheader.instrs.size() - 2].dest;
    }
    return reg;
}

static bool blockHasLoopBarrier(const BasicBlock& block) {
    for (const auto& inst : block.instrs) {
        if (inst.op == Op::Call || inst.op == Op::SysYCall) return true;
    }
    return false;
}

static bool loopUnrollPayloadSafe(const Function& func, const loop::CanonicalLoop& loop, const BasicBlock& body) {
    for (const auto& inst : body.instrs) {
        if (inst.op == Op::Br) continue;
        if (inst.op == Op::Store && inst.args.size() == 2 && inst.args[0] == loop.index_addr_reg) continue;
        switch (inst.op) {
            case Op::Load:
                if (inst.args.size() != 1 || !isAllocaAddress(func, inst.args[0])) return false;
                break;
            case Op::Store:
                if (inst.args.size() != 2 || !isAllocaAddress(func, inst.args[0])) return false;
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

static Instr cloneForIteration(const Instr& inst,
                               int iterValue,
                               int indexAddrReg,
                               int& nextReg,
                               std::unordered_map<int, int>& regMap) {
    Instr cloned = inst;
    for (int& arg : cloned.args) {
        auto it = regMap.find(arg);
        if (it != regMap.end()) arg = it->second;
    }

    if (inst.op == Op::Load && inst.args.size() == 1 && inst.args[0] == indexAddrReg) {
        cloned.op = Op::Copy;
        cloned.args = {};
        cloned.imm = iterValue;
        cloned.label.clear();
        cloned.strVal.clear();
        cloned.funcName.clear();
        cloned.phi_labels.clear();
    }

    if (inst.dest > 0) {
        int newDest = nextReg++;
        regMap[inst.dest] = newDest;
        cloned.dest = newDest;
    }
    return cloned;
}

// ============================================================
// LICM: 循环不变代码外提
// ============================================================

class LICMPass : public Pass {
public:
    std::string name() const override { return "licm"; }
    AnalysisKey requires() const override { return AnalysisKey::CFG; }
    AnalysisKey invalidates() const override { return AnalysisKey::CFG | AnalysisKey::UseCount; }

    bool run(Function& func, AnalysisManager& am) override {
        auto& cfg = am.get<CFGAnalysis>(func);
        bool changed = false;

        // 检测循环（简化版：通过后向边找循环）
        auto headers = findNaturalLoops(func, cfg);
        if (headers.empty()) return false;

        for (int headerIdx : headers) {
            if (headerIdx <= 0) continue;
            // 找前驱（前导块)
            int preheaderIdx = -1;
            std::unordered_set<int> regionBlocks;
            if (const auto* view = loop::getLoopView(func)) {
                for (const auto& item : view->loops) {
                    if (item.header == headerIdx) {
                        preheaderIdx = item.preheader;
                        regionBlocks.insert(item.region_blocks.begin(), item.region_blocks.end());
                        break;
                    }
                }
            }
            if (preheaderIdx < 0) {
                for (int p : cfg.preds[headerIdx]) {
                    if (p < headerIdx) { preheaderIdx = p; break; }
                }
            }
            if (preheaderIdx < 0) continue;

            // 回退：仅在没有 loop descriptor 时使用近似 region 收集
            if (regionBlocks.empty()) {
                std::vector<int> stack = {headerIdx};
                while (!stack.empty()) {
                    int cur = stack.back(); stack.pop_back();
                    if (regionBlocks.count(cur)) continue;
                    regionBlocks.insert(cur);
                    for (int s : cfg.succs[cur]) {
                        if (s >= headerIdx && !regionBlocks.count(s))
                            stack.push_back(s);
                    }
                }
            }

            // 找出循环内所有 GlobalAddr 和它可外提的指令
            std::unordered_set<int> hoisted;
            bool any = true;
            int licmIter = 0;
            const int MAX_LICM_ITER = 20;
            while (any && licmIter < MAX_LICM_ITER) {
                licmIter++;
                any = false;
                for (int bi : regionBlocks) {
                    if (bi == preheaderIdx) continue;
                    auto& block = func.blocks[bi];
                    for (size_t ii = 0; ii < block.instrs.size(); ) {
                        auto& inst = block.instrs[ii];
                        if (isPureInvariantOp(inst.op)) {
                            const bool gepHoist = inst.op == Op::GEP;
                            bool invariant = true;
                            for (int a : inst.args) {
                                if (gepHoist &&
                                    std::find(func.paramRegs.begin(), func.paramRegs.end(), a) != func.paramRegs.end()) {
                                        continue;
                                    }
                                if (!isLoopInvariant(func, cfg, a, preheaderIdx, regionBlocks, hoisted))
                                { invariant = false; break; }
                            }
                            if (invariant) {
                                // 插入到 preheader
                                Instr copy = inst;
                                int hoistedDest = inst.dest;
                                auto& ph = func.blocks[preheaderIdx];
                                ph.instrs.insert(ph.instrs.end() - 1, std::move(copy));
                                block.instrs.erase(block.instrs.begin() + static_cast<long>(ii));
                                hoisted.insert(hoistedDest);
                                if (gepHoist && phase4_trace::enabled()) {
                                    phase4_trace::noteNarrowLICMHit();
                                }
                                changed = true;
                                any = true;
                                continue;
                            }
                        }
                        ++ii;
                    }
                }
            }
        }
        return changed;
    }
};

REGISTER_PASS(LICMPass);

// ============================================================
// LoopUnroll: 循环展开
// ============================================================

class LoopUnrollPass : public Pass {
public:
    std::string name() const override { return "loop-unroll"; }
    AnalysisKey requires() const override { return AnalysisKey::CFG; }
    AnalysisKey invalidates() const override { return AnalysisKey::CFG | AnalysisKey::LoopInfo | AnalysisKey::UseCount; }

    bool run(Function& func, AnalysisManager& am) override {
        auto& cfg = am.get<CFGAnalysis>(func);
        (void)cfg;
        const auto* view = loop::getLoopView(func);
        if (!view) return false;

        int nextReg = computeMaxReg(func) + 1;
        for (const auto& loopDesc : view->loops) {
            if (!loopDesc.is_counted) continue;
            if (loopDesc.exact_trip_count <= 0 || loopDesc.exact_trip_count > 16) continue;
            if (loopDesc.step_imm != 1) continue;
            if (loopDesc.preheader < 0 || loopDesc.body_entry < 0 || loopDesc.exit < 0) continue;
            if (loopDesc.body_entry != loopDesc.latch) continue;
            if (loopDesc.preheader >= static_cast<int>(func.blocks.size()) ||
                loopDesc.body_entry >= static_cast<int>(func.blocks.size()) ||
                loopDesc.exit >= static_cast<int>(func.blocks.size())) {
                continue;
            }

            auto& preheader = func.blocks[loopDesc.preheader];
            auto& body = func.blocks[loopDesc.body_entry];
            if (preheader.instrs.empty() || body.instrs.empty()) continue;
            if (body.instrs.back().op != Op::Br) continue;
            if (blockHasLoopBarrier(body)) continue;
            if (body.instrs.size() > 32) continue;
            if (!loopUnrollPayloadSafe(func, loopDesc, body)) continue;

            int32_t initValue = 0;
            if (!tryGetConstInt(func, loopDesc.init_reg, initValue)) continue;

            std::vector<Instr> payload;
            for (const auto& inst : body.instrs) {
                if (inst.op == Op::Br) continue;
                if (inst.op == Op::Store && inst.args.size() == 2 && inst.args[0] == loopDesc.index_addr_reg) {
                    continue;
                }
                payload.push_back(inst);
            }
            if (payload.empty()) continue;

            auto insertPos = preheader.instrs.end() - 1;
            for (int iter = 0; iter < loopDesc.exact_trip_count; ++iter) {
                std::unordered_map<int, int> regMap;
                for (const auto& inst : payload) {
                    Instr cloned = cloneForIteration(inst, initValue + iter, loopDesc.index_addr_reg, nextReg, regMap);
                    insertPos = preheader.instrs.insert(insertPos, std::move(cloned));
                    ++insertPos;
                }
            }

            Instr finalIndexConst;
            finalIndexConst.op = Op::Copy;
            finalIndexConst.dest = nextReg++;
            finalIndexConst.args = {};
            finalIndexConst.imm = initValue + loopDesc.exact_trip_count * loopDesc.step_imm;
            insertPos = preheader.instrs.insert(insertPos, std::move(finalIndexConst));
            ++insertPos;

            Instr finalIndexStore;
            finalIndexStore.op = Op::Store;
            finalIndexStore.args = {loopDesc.index_addr_reg, preheader.instrs[preheader.instrs.size() - 2].dest};
            finalIndexStore.type = common::intTy();
            insertPos = preheader.instrs.insert(insertPos, std::move(finalIndexStore));
            ++insertPos;

            for (auto& inst : preheader.instrs) {
                if (inst.op == Op::Br && inst.label == func.blocks[loopDesc.header].label) {
                    inst.label = func.blocks[loopDesc.exit].label;
                }
            }
            return true;
        }
        return false;
    }
};

REGISTER_PASS(LoopUnrollPass);

// ============================================================
// LoopIdiom: memset/memcpy 识别
// ============================================================

class LoopIdiomPass : public Pass {
public:
    std::string name() const override { return "loop-idiom"; }
    AnalysisKey requires() const override { return AnalysisKey::CFG; }
    AnalysisKey invalidates() const override { return AnalysisKey::CFG | AnalysisKey::UseCount; }

    bool run(Function& func, AnalysisManager& am) override {
        auto& cfg = am.get<CFGAnalysis>(func);
        bool changed = false;
        const auto* view = loop::getLoopView(func);
        if (!view) return false;

        int nextReg = computeMaxReg(func) + 1;
        for (const auto& loop : view->loops) {
            if (!loop.is_counted || loop.preheader < 0 || loop.exit < 0 || loop.body_entry < 0) continue;
            if (loop.step_imm != 1 || loop.has_call_side_effect) continue;

            int32_t initValue = 0;
            if (!tryGetConstInt(func, loop.init_reg, initValue) || initValue != 0) continue;

            if (loop.preheader >= static_cast<int>(func.blocks.size()) ||
                loop.body_entry >= static_cast<int>(func.blocks.size()) ||
                loop.exit >= static_cast<int>(func.blocks.size())) {
                continue;
            }

            auto& preheader = func.blocks[loop.preheader];
            auto& body = func.blocks[loop.body_entry];
            if (preheader.instrs.empty() || preheader.instrs.back().op != Op::Br) continue;

            int zeroStoreIndex = -1;
            int zeroStoreAddr = -1;
            int copyStoreIndex = -1;
            int copyDstAddr = -1;
            int copySrcBase = -1;
            for (size_t ii = 0; ii < body.instrs.size(); ++ii) {
                const auto& inst = body.instrs[ii];
                if (inst.op != Op::Store || inst.args.size() != 2) continue;
                if (inst.args[0] == loop.index_addr_reg) continue;
                auto* addrDef = findDefInFunction(func, inst.args[0]);
                if (!addrDef || addrDef->op != Op::GEP || addrDef->args.size() != 2) continue;
                if (!isLoopIndexLoad(func, addrDef->args[1], loop)) continue;

                int32_t value = 0;
                if (tryGetConstInt(func, inst.args[1], value) && value == 0) {
                    zeroStoreIndex = static_cast<int>(ii);
                    zeroStoreAddr = inst.args[0];
                    break;
                }

                const auto* copyLoad = findDefInFunction(func, inst.args[1]);
                if (!copyLoad || copyLoad->op != Op::Load || copyLoad->args.size() != 1) continue;
                const auto* srcAddrDef = findDefInFunction(func, copyLoad->args[0]);
                if (!srcAddrDef || srcAddrDef->op != Op::GEP || srcAddrDef->args.size() != 2) continue;
                if (!isLoopIndexLoad(func, srcAddrDef->args[1], loop)) continue;
                copyStoreIndex = static_cast<int>(ii);
                copyDstAddr = inst.args[0];
                copySrcBase = srcAddrDef->args[0];
            }

            auto materializeByteCount = [&](Instr& memInstr) {
                int32_t boundConst = 0;
                if (tryGetConstInt(func, loop.bound_reg, boundConst)) {
                    memInstr.imm = boundConst * 4;
                    return;
                }

                int bytesConstReg = nextReg++;
                int bytesReg = nextReg++;
                const int boundRegForPreheader =
                    materializeBoundForPreheader(func, loop, preheader, loop.bound_reg, nextReg);

                Instr constFour;
                constFour.op = Op::Copy;
                constFour.dest = bytesConstReg;
                constFour.args = {};
                constFour.imm = 4;
                preheader.instrs.insert(preheader.instrs.end() - 1, std::move(constFour));

                Instr mulBytes;
                mulBytes.op = Op::Mul;
                mulBytes.dest = bytesReg;
                mulBytes.args = {boundRegForPreheader, bytesConstReg};
                mulBytes.type = common::intTy();
                preheader.instrs.insert(preheader.instrs.end() - 1, std::move(mulBytes));
                memInstr.args.push_back(bytesReg);
            };

            const auto invariants = std::unordered_set<int>(loop.region_blocks.begin(), loop.region_blocks.end());

            if (zeroStoreIndex >= 0 && zeroStoreAddr > 0) {
                const auto* addrDef = findDefInFunction(func, zeroStoreAddr);
                if (!addrDef || addrDef->op != Op::GEP || addrDef->args.size() != 2) continue;

                int baseReg = addrDef->args[0];
                if (!isLoopInvariant(func, cfg, baseReg, loop.preheader, invariants, {})) {
                    continue;
                }

                Instr memzero;
                memzero.op = Op::MemZero;
                memzero.args = {baseReg};
                materializeByteCount(memzero);
                preheader.instrs.insert(preheader.instrs.end() - 1, std::move(memzero));
                preheader.instrs.back().label = func.blocks[loop.exit].label;
                changed = true;
                continue;
            }

            if (copyStoreIndex < 0 || copyDstAddr <= 0 || copySrcBase <= 0) continue;

            const auto* dstAddrDef = findDefInFunction(func, copyDstAddr);
            if (!dstAddrDef || dstAddrDef->op != Op::GEP || dstAddrDef->args.size() != 2) continue;

            int dstBase = dstAddrDef->args[0];
            if (!isLoopInvariant(func, cfg, dstBase, loop.preheader, invariants, {})) continue;
            if (!isLoopInvariant(func, cfg, copySrcBase, loop.preheader, invariants, {})) continue;

            Instr memcpyInst;
            memcpyInst.op = Op::MemCopy;
            memcpyInst.args = {dstBase, copySrcBase};
            materializeByteCount(memcpyInst);
            preheader.instrs.insert(preheader.instrs.end() - 1, std::move(memcpyInst));
            preheader.instrs.back().label = func.blocks[loop.exit].label;
            changed = true;
        }
        return changed;
    }
};

REGISTER_PASS(LoopIdiomPass);
