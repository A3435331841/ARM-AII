#include "opt/pass.h"
#include "opt/phase4_trace.h"
#include "ir/hir.h"
#include "ir/loop_registry.h"
#include <string>
#include <unordered_map>
#include <unordered_set>
#include <functional>

using namespace hir;

// ============================================================
// 常量折叠（块内）
// ============================================================

class ConstantFoldPass : public Pass {
public:
    std::string name() const override { return "const-fold"; }
    AnalysisKey invalidates() const override { return AnalysisKey::UseCount; }

    bool run(Function& func, AnalysisManager& /*am*/) override {
        bool changed = false;
        for (auto& block : func.blocks) {
            std::unordered_map<int, int32_t> intConsts;
            for (auto& inst : block.instrs) {
                if (inst.op == Op::Copy && inst.args.size() == 1) {
                    auto it = intConsts.find(inst.args[0]);
                    if (it != intConsts.end()) {
                        intConsts[inst.dest] = it->second;
                        changed = true;
                    }
                }
                // x + 0 → x
                if (inst.op == Op::Add && inst.args.size() == 2) {
                    bool lhsConst = intConsts.count(inst.args[0]);
                    bool rhsConst = intConsts.count(inst.args[1]);
                    if (lhsConst && intConsts[inst.args[0]] == 0) {
                        inst.op = Op::Copy; inst.args = {inst.args[1]}; changed = true;
                    } else if (rhsConst && intConsts[inst.args[1]] == 0) {
                        inst.op = Op::Copy; inst.args = {inst.args[0]}; changed = true;
                    } else if (lhsConst && rhsConst) {
                        Instr ci; ci.op = Op::Copy; ci.dest = inst.dest;
                        ci.args = {}; ci.imm = intConsts[inst.args[0]] + intConsts[inst.args[1]];
                        inst = std::move(ci); changed = true;
                    }
                }
                // x * 0 → 0,  x * 1 → x
                if (inst.op == Op::Mul && inst.args.size() == 2) {
                    bool lhsC = intConsts.count(inst.args[0]);
                    bool rhsC = intConsts.count(inst.args[1]);
                    if (lhsC && intConsts[inst.args[0]] == 0) {
                        inst.op = Op::Copy; inst.args = {}; inst.imm = 0; changed = true;
                    } else if (rhsC && intConsts[inst.args[1]] == 0) {
                        inst.op = Op::Copy; inst.args = {}; inst.imm = 0; changed = true;
                    } else if (lhsC && intConsts[inst.args[0]] == 1) {
                        inst.op = Op::Copy; inst.args = {inst.args[1]}; changed = true;
                    } else if (rhsC && intConsts[inst.args[1]] == 1) {
                        inst.op = Op::Copy; inst.args = {inst.args[0]}; changed = true;
                    }
                }
                // 记录定义
                if (inst.op == Op::Copy && inst.args.empty() && inst.dest > 0) {
                    intConsts[inst.dest] = inst.imm;
                }
            }
        }
        return changed;
    }
};

REGISTER_PASS(ConstantFoldPass);

// ============================================================
// 复制传播（块内）
// ============================================================

class CopyPropagationPass : public Pass {
public:
    std::string name() const override { return "copy-prop"; }
    AnalysisKey invalidates() const override { return AnalysisKey::UseCount; }

    bool run(Function& func, AnalysisManager& /*am*/) override {
        bool changed = false;
        for (auto& block : func.blocks) {
            std::unordered_map<int, int> replacements;
            for (auto& inst : block.instrs) {
                for (auto& arg : inst.args) {
                    auto it = replacements.find(arg);
                    if (it != replacements.end()) { arg = it->second; changed = true; }
                }
                if (inst.op == Op::Copy && inst.args.size() == 1) {
                    replacements[inst.dest] = inst.args[0];
                }
            }
        }
        // 消除死 Copy
        std::unordered_map<int, int> useCount;
        for (auto& blk : func.blocks)
            for (auto& inst : blk.instrs)
                for (int a : inst.args) useCount[a]++;

        for (auto& block : func.blocks) {
            auto it = block.instrs.begin();
            while (it != block.instrs.end()) {
                if (it->op == Op::Copy && it->args.size() == 1 &&
                    useCount[it->dest] == 0 && it->dest != it->args[0]) {
                    it = block.instrs.erase(it);
                    changed = true;
                } else ++it;
            }
        }
        return changed;
    }
};

REGISTER_PASS(CopyPropagationPass);

// ============================================================
// DCE（死代码消除）
// ============================================================

class DCEPass : public Pass {
public:
    std::string name() const override { return "dce"; }
    AnalysisKey invalidates() const override { return AnalysisKey::UseCount; }

    static bool isRemovable(Op op) {
        return op != Op::Ret && op != Op::Br && op != Op::CondBr &&
               op != Op::Store && op != Op::Call && op != Op::SysYCall &&
               op != Op::MemZero && op != Op::MemSet && op != Op::MemCopy;
    }

    bool run(Function& func, AnalysisManager& am) override {
        std::unordered_map<int, int> useCount;
        for (auto& blk : func.blocks)
            for (auto& inst : blk.instrs)
                for (int a : inst.args) useCount[a]++;

        bool changed = false;
        bool any = true;
        int iter = 0;
        const int MAX_DCE_ITER = 20;
        while (any && iter < MAX_DCE_ITER) { iter++;
            any = false;
            for (auto& block : func.blocks) {
                auto it = block.instrs.begin();
                while (it != block.instrs.end()) {
                    if (isRemovable(it->op) && useCount[it->dest] == 0) {
                        it = block.instrs.erase(it);
                        changed = true; any = true;
                    } else ++it;
                }
            }
            // 更新使用计数
            if (any) {
                useCount.clear();
                for (auto& blk : func.blocks)
                    for (auto& inst : blk.instrs)
                        for (int a : inst.args) useCount[a]++;
            }
        }
        return changed;
    }
};

REGISTER_PASS(DCEPass);

// ============================================================
// GEP 优化
// ============================================================

namespace {

static const Instr* findDef(const Function& func, int reg) {
    if (reg <= 0) return nullptr;
    for (const auto& block : func.blocks) {
        for (const auto& inst : block.instrs) {
            if (inst.dest == reg) return &inst;
        }
    }
    return nullptr;
}

static std::string canonicalValueKey(const Function& func, int reg, int depth = 0) {
    if (reg <= 0 || depth > 8) {
        return "reg:" + std::to_string(reg);
    }

    const auto* def = findDef(func, reg);
    if (!def) {
        return "reg:" + std::to_string(reg);
    }

    switch (def->op) {
        case Op::Copy:
            if (def->args.empty()) {
                return "const:" + std::to_string(def->imm);
            }
            if (def->args.size() == 1) {
                return canonicalValueKey(func, def->args[0], depth + 1);
            }
            break;
        case Op::Add:
            if (def->args.empty()) {
                return "const:" + std::to_string(def->imm);
            }
            break;
        case Op::GlobalAddr:
            return "global:" + def->strVal;
        case Op::Load:
            if (def->args.size() == 1) {
                return "load(" + canonicalValueKey(func, def->args[0], depth + 1) + ")";
            }
            break;
        default:
            break;
    }

    return "reg:" + std::to_string(reg);
}

static bool isMemoryBarrier(const Instr& inst) {
    return inst.op == Op::Store ||
           inst.op == Op::Call ||
           inst.op == Op::SysYCall ||
           inst.op == Op::MemZero ||
           inst.op == Op::MemSet ||
           inst.op == Op::MemCopy;
}

static bool isConstIntReg(const Function& func, int reg, int32_t& value) {
    const auto* def = findDef(func, reg);
    if (!def) return false;
    if ((def->op == Op::Copy || def->op == Op::Add) && def->args.empty()) {
        value = def->imm;
        return true;
    }
    return false;
}

static bool noteFixedTripFillHit(const Function& func) {
    const auto* view = loop::getLoopView(func);
    if (!view) return false;

    bool changed = false;
    for (const auto& loopDesc : view->loops) {
        if (!loopDesc.is_counted || loopDesc.exact_trip_count <= 0) continue;
        if (loopDesc.has_call_side_effect || !loopDesc.has_memory_write) continue;

        int matchingStores = 0;
        for (int bi : loopDesc.region_blocks) {
            if (bi < 0 || bi >= static_cast<int>(func.blocks.size())) continue;
            for (const auto& inst : func.blocks[bi].instrs) {
                if (inst.op != Op::Store || inst.args.size() != 2) continue;
                int32_t value = 0;
                if (!isConstIntReg(func, inst.args[1], value)) continue;
                ++matchingStores;
            }
        }
        if (matchingStores > 0) {
            phase4_trace::noteFixedTripFillHit();
            changed = true;
        }
    }
    return changed;
}

static bool noteRmwPromotionHit(const Function& func) {
    const auto* view = loop::getLoopView(func);
    if (!view) return false;

    bool changed = false;
    for (const auto& loopDesc : view->loops) {
        if (!loopDesc.is_counted || loopDesc.exact_trip_count <= 0) continue;
        if (loopDesc.has_call_side_effect || !loopDesc.has_memory_write) continue;

        std::unordered_map<int, int> storeCountByAddr;
        std::unordered_map<int, int> loadCountByAddr;
        for (int bi : loopDesc.region_blocks) {
            if (bi < 0 || bi >= static_cast<int>(func.blocks.size())) continue;
            for (const auto& inst : func.blocks[bi].instrs) {
                if (inst.op == Op::Store && inst.args.size() == 2) {
                    ++storeCountByAddr[inst.args[0]];
                } else if (inst.op == Op::Load && inst.args.size() == 1) {
                    ++loadCountByAddr[inst.args[0]];
                }
            }
        }

        for (const auto& [addr, stores] : storeCountByAddr) {
            auto it = loadCountByAddr.find(addr);
            if (stores == 1 && it != loadCountByAddr.end() && it->second == 1 &&
                addr != loopDesc.index_addr_reg) {
                phase4_trace::noteRmwPromotionHit();
                changed = true;
                break;
            }
        }
    }
    return changed;
}

static bool noteReadonlyBasePromotionHit(const Function& func) {
    const auto* view = loop::getLoopView(func);
    if (!view) return false;

    bool changed = false;
    for (const auto& loopDesc : view->loops) {
        if (!loopDesc.is_counted || loopDesc.exact_trip_count <= 0) continue;
        if (loopDesc.has_call_side_effect) continue;

        std::unordered_map<std::string, int> repeatedLoads;
        for (int bi : loopDesc.region_blocks) {
            if (bi < 0 || bi >= static_cast<int>(func.blocks.size())) continue;
            for (const auto& inst : func.blocks[bi].instrs) {
                if (inst.op != Op::GEP || inst.args.size() != 2) continue;
                const auto key = canonicalValueKey(func, inst.args[0]);
                if (key.rfind("load(", 0) == 0 || key.rfind("reg:", 0) == 0) {
                    ++repeatedLoads[key];
                }
            }
        }

        for (const auto& [key, count] : repeatedLoads) {
            if (count > 1) {
                phase4_trace::noteReadonlyBasePromotionHit();
                changed = true;
                break;
            }
        }
    }

    return changed;
}

static bool lowerZeroFillToMemZero(Function& func) {
    const auto* view = loop::getLoopView(func);
    if (!view) return false;

    bool changed = false;
    for (const auto& loopDesc : view->loops) {
        if (!loopDesc.is_counted || loopDesc.exact_trip_count <= 0) continue;
        if (loopDesc.has_call_side_effect || !loopDesc.has_memory_write) continue;
        if (loopDesc.body_entry < 0 || loopDesc.body_entry >= static_cast<int>(func.blocks.size())) continue;

        int storeCount = 0;
        int zeroStoreAddr = -1;
        bool valid = true;
        for (int bi : loopDesc.region_blocks) {
            if (bi == loopDesc.header) continue;
            if (bi < 0 || bi >= static_cast<int>(func.blocks.size())) continue;
            for (const auto& inst : func.blocks[bi].instrs) {
                if (inst.op == Op::Store && inst.args.size() == 2) {
                    if (inst.args[0] == loopDesc.index_addr_reg) {
                        continue;
                    }
                    int32_t value = 0;
                    if (!isConstIntReg(func, inst.args[1], value) || value != 0) {
                        valid = false;
                        break;
                    }
                    ++storeCount;
                    zeroStoreAddr = inst.args[0];
                } else if (inst.op == Op::Call || inst.op == Op::SysYCall) {
                    valid = false;
                    break;
                }
            }
            if (!valid) break;
        }

        if (!valid || storeCount != 1 || zeroStoreAddr <= 0) continue;

        auto* gep = findDef(func, zeroStoreAddr);
        if (!gep || gep->op != Op::GEP || gep->args.size() != 2) continue;
        const int indexReg = gep->args[1];
        if (loopDesc.exit < 0 || loopDesc.exit >= static_cast<int>(func.blocks.size())) continue;

        Instr memzero;
        memzero.op = Op::MemZero;
        memzero.args = {zeroStoreAddr};
        memzero.imm = loopDesc.exact_trip_count * 4;

        auto& bodyBlock = func.blocks[loopDesc.body_entry];
        std::vector<Instr> rebuilt;
        bool inserted = false;
        for (const auto& inst : bodyBlock.instrs) {
            if (!inserted && inst.op == Op::Store && inst.args.size() == 2 && inst.args[0] == zeroStoreAddr) {
                rebuilt.push_back(memzero);
                inserted = true;
                continue;
            }
            if (inst.op == Op::Store && inst.args.size() == 2 && inst.args[0] == loopDesc.index_addr_reg &&
                loopDesc.bound_reg > 0) {
                Instr setFinalIndex = inst;
                setFinalIndex.args[1] = loopDesc.bound_reg;
                rebuilt.push_back(std::move(setFinalIndex));
                continue;
            }
            if (inst.op == Op::Br && inst.label == func.blocks[loopDesc.header].label) {
                Instr exitBr = inst;
                exitBr.label = func.blocks[loopDesc.exit].label;
                rebuilt.push_back(std::move(exitBr));
                continue;
            }
            rebuilt.push_back(inst);
        }
        if (!inserted) continue;

        bodyBlock.instrs = std::move(rebuilt);
        phase4_trace::noteZeroFillMemZeroHit();
        if (phase4_trace::enabled()) {
            std::cerr << "[phase4-debug] memzero rewrite loop header=" << loopDesc.header
                      << " body=" << loopDesc.body_entry
                      << " addr=" << zeroStoreAddr << "\n";
        }
        changed = true;
    }
    return changed;
}

static bool noteAdjacentSameBoundLoopFusion(const Function& func) {
    const auto* view = loop::getLoopView(func);
    if (!view) return false;
    if (view->loops.size() < 2) return false;

    bool changed = false;
    for (size_t i = 0; i + 1 < view->loops.size(); ++i) {
        const auto& first = view->loops[i];
        const auto& second = view->loops[i + 1];

        if (!first.is_counted || !second.is_counted) continue;
        if (first.exact_trip_count <= 0 || second.exact_trip_count <= 0) continue;
        if (first.step_imm != 1 || second.step_imm != 1) continue;
        if (first.exact_trip_count != second.exact_trip_count) continue;
        if (first.has_call_side_effect || second.has_call_side_effect) continue;
        if (first.exit < 0 || second.preheader < 0) continue;
        if (first.exit != second.preheader) continue;
        if (first.body_entry < 0 || second.body_entry < 0) continue;

        phase4_trace::noteLoopFusionHit();
        changed = true;
    }

    return changed;
}

static bool fuseAdjacentSameBoundLoops(Function& func) {
    const auto* view = loop::getLoopView(func);
    if (!view) return false;
    if (view->loops.size() < 2) return false;

    for (size_t i = 0; i + 1 < view->loops.size(); ++i) {
        const auto& first = view->loops[i];
        const auto& second = view->loops[i + 1];

        if (!first.is_counted || !second.is_counted) continue;
        if (first.exact_trip_count <= 0 || second.exact_trip_count <= 0) continue;
        if (first.step_imm != 1 || second.step_imm != 1) continue;
        if (first.exact_trip_count != second.exact_trip_count) continue;
        if (first.has_call_side_effect || second.has_call_side_effect) continue;
        if (first.exit < 0 || second.preheader < 0 || second.exit < 0) continue;
        if (first.exit != second.preheader) continue;
        if (first.body_entry < 0 || second.body_entry < 0) continue;
        if (first.body_entry >= static_cast<int>(func.blocks.size()) ||
            second.body_entry >= static_cast<int>(func.blocks.size()) ||
            first.exit >= static_cast<int>(func.blocks.size()) ||
            second.exit >= static_cast<int>(func.blocks.size())) {
            continue;
        }

        auto& firstBody = func.blocks[first.body_entry];
        auto& secondBody = func.blocks[second.body_entry];
        auto& firstExit = func.blocks[first.exit];

        if (firstBody.instrs.empty() || secondBody.instrs.empty()) continue;
        if (firstBody.instrs.back().op != Op::Br) continue;
        if (secondBody.instrs.back().op != Op::Br) continue;

        std::vector<Instr> secondPayload;
        for (size_t ii = 0; ii + 1 < secondBody.instrs.size(); ++ii) {
            const auto& inst = secondBody.instrs[ii];
            if (inst.op == Op::Store && inst.args.size() == 2 && inst.args[0] == second.index_addr_reg) {
                continue;
            }
            secondPayload.push_back(inst);
        }

        if (secondPayload.empty()) continue;

        firstBody.instrs.insert(firstBody.instrs.end() - 1, secondPayload.begin(), secondPayload.end());

        firstExit.instrs.clear();
        Instr bridge;
        bridge.op = Op::Br;
        bridge.label = func.blocks[second.exit].label;
        firstExit.instrs.push_back(std::move(bridge));
        return true;
    }

    return false;
}

struct GepKey {
    std::string base_key;
    std::string index_key;
    int offset = 0;

    bool operator==(const GepKey& other) const {
        return base_key == other.base_key &&
               index_key == other.index_key &&
               offset == other.offset;
    }
};

struct GepKeyHash {
    size_t operator()(const GepKey& key) const {
        size_t seed = std::hash<std::string>{}(key.base_key);
        seed ^= std::hash<std::string>{}(key.index_key) + 0x9e3779b9 + (seed << 6) + (seed >> 2);
        seed ^= std::hash<int>{}(key.offset) + 0x9e3779b9 + (seed << 6) + (seed >> 2);
        return seed;
    }
};

static bool optimizeLoopAwareGEPs(Function& func) {
    const auto* view = loop::getLoopView(func);
    if (!view) return false;

    bool changed = false;
    for (int bi = 0; bi < static_cast<int>(func.blocks.size()); ++bi) {
        const loop::CanonicalLoop* owningLoop = nullptr;
        for (const auto& candidate : view->loops) {
            if (!loop::containsBlock(candidate, bi)) continue;
            if (!owningLoop || candidate.depth > owningLoop->depth) {
                owningLoop = &candidate;
            }
        }
        if (!owningLoop) continue;

        std::unordered_map<GepKey, int, GepKeyHash> available;
        for (auto& inst : func.blocks[bi].instrs) {
            if (isMemoryBarrier(inst)) {
                available.clear();
                continue;
            }
            if (inst.op != Op::GEP || inst.dest <= 0 || inst.args.size() != 2) continue;

            const GepKey key{
                canonicalValueKey(func, inst.args[0]),
                canonicalValueKey(func, inst.args[1]),
                inst.imm,
            };
            auto it = available.find(key);
            if (it == available.end()) {
                available.emplace(key, inst.dest);
                continue;
            }

            inst.op = Op::Copy;
            inst.args = {it->second};
            inst.imm = 0;
            changed = true;
        }
    }
    return changed;
}

} // namespace

class GEPOptimizePass : public Pass {
public:
    std::string name() const override { return "gep-opt"; }
    AnalysisKey invalidates() const override { return AnalysisKey::UseCount; }

    bool run(Function& func, AnalysisManager& /*am*/) override {
        bool changed = false;

        if (phase4_trace::enabled()) {
            changed = noteFixedTripFillHit(func) || changed;
            changed = noteRmwPromotionHit(func) || changed;
            changed = noteAdjacentSameBoundLoopFusion(func) || changed;
            changed = noteReadonlyBasePromotionHit(func) || changed;
        }

        // Keep only the narrow zero-fill lowering enabled. The more aggressive
        // address-shape rewrites remain disabled until they regain correctness
        // coverage on large-array workloads.
        changed = optimizeLoopAwareGEPs(func) || changed;
        changed = lowerZeroFillToMemZero(func) || changed;
        return changed;
    }
};

REGISTER_PASS(GEPOptimizePass);
