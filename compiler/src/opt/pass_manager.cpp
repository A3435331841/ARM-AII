#include "pass_manager.h"
#include <algorithm>
#include <cstdint>
#include <limits>
#include <unordered_map>
#include <unordered_set>
#include <vector>

namespace opt {

using common::floatTy;
using common::intTy;
using common::PrimType;
using hir::BasicBlock;
using hir::Function;
using hir::Instr;
using hir::Op;

static std::unordered_map<std::string, int> buildLabelToIndex(const Function& func) {
    std::unordered_map<std::string, int> labelToIndex;
    for (size_t i = 0; i < func.blocks.size(); ++i) {
        labelToIndex[func.blocks[i].label] = static_cast<int>(i);
    }
    return labelToIndex;
}

static std::vector<std::vector<int>> buildSuccessors(
    const Function& func,
    const std::unordered_map<std::string, int>& labelToIndex
) {
    std::vector<std::vector<int>> succs(func.blocks.size());
    for (size_t i = 0; i < func.blocks.size(); ++i) {
        const BasicBlock& block = func.blocks[i];
        if (block.instrs.empty()) {
            if (i + 1 < func.blocks.size()) succs[i].push_back(static_cast<int>(i + 1));
            continue;
        }
        const Instr& tail = block.instrs.back();
        if (tail.op == Op::Br) {
            auto it = labelToIndex.find(tail.label);
            if (it != labelToIndex.end()) succs[i].push_back(it->second);
        } else if (tail.op == Op::CondBr) {
            auto itTrue = labelToIndex.find(tail.label);
            if (itTrue != labelToIndex.end()) succs[i].push_back(itTrue->second);
            auto itFalse = labelToIndex.find(tail.strVal);
            if (itFalse != labelToIndex.end()) succs[i].push_back(itFalse->second);
        } else if (tail.op != Op::Ret) {
            if (i + 1 < func.blocks.size()) succs[i].push_back(static_cast<int>(i + 1));
        }
    }
    return succs;
}

static std::vector<std::vector<int>> buildPredecessors(const std::vector<std::vector<int>>& succs) {
    std::vector<std::vector<int>> preds(succs.size());
    for (size_t i = 0; i < succs.size(); ++i) {
        for (int succ : succs[i]) preds[succ].push_back(static_cast<int>(i));
    }
    return preds;
}

static std::vector<char> computeEntryReachableBlocks(
    const std::vector<std::vector<int>>& succs
) {
    std::vector<char> reachable(succs.size(), 0);
    if (succs.empty()) return reachable;

    std::vector<int> worklist = {0};
    reachable[0] = 1;
    while (!worklist.empty()) {
        int cur = worklist.back();
        worklist.pop_back();
        for (int succ : succs[cur]) {
            if (succ < 0 || succ >= static_cast<int>(succs.size())) continue;
            if (reachable[succ]) continue;
            reachable[succ] = 1;
            worklist.push_back(succ);
        }
    }
    return reachable;
}

static void discardUnreachableCFGEdges(
    std::vector<std::vector<int>>& succs,
    std::vector<std::vector<int>>& preds,
    const std::vector<char>& reachable
) {
    for (size_t block = 0; block < succs.size(); ++block) {
        if (!reachable[block]) {
            succs[block].clear();
            preds[block].clear();
            continue;
        }

        auto& blockSuccs = succs[block];
        blockSuccs.erase(
            std::remove_if(
                blockSuccs.begin(),
                blockSuccs.end(),
                [&](int succ) {
                    return succ < 0 || succ >= static_cast<int>(reachable.size()) ||
                           !reachable[succ];
                }
            ),
            blockSuccs.end()
        );

        auto& blockPreds = preds[block];
        blockPreds.erase(
            std::remove_if(
                blockPreds.begin(),
                blockPreds.end(),
                [&](int pred) {
                    return pred < 0 || pred >= static_cast<int>(reachable.size()) ||
                           !reachable[pred];
                }
            ),
            blockPreds.end()
        );
    }
}

static std::vector<std::unordered_set<int>> computeDominators(
    const std::vector<std::vector<int>>& preds
) {
    std::vector<std::unordered_set<int>> doms(preds.size());
    if (preds.empty()) return doms;

    for (size_t i = 0; i < preds.size(); ++i) {
        if (i == 0) doms[i].insert(0);
        else for (size_t j = 0; j < preds.size(); ++j) doms[i].insert(static_cast<int>(j));
    }

    bool changed = true;
    while (changed) {
        changed = false;
        for (size_t i = 1; i < preds.size(); ++i) {
            std::unordered_set<int> next;
            if (preds[i].empty()) {
                next.insert(static_cast<int>(i));
            } else {
                next = doms[preds[i][0]];
                for (size_t p = 1; p < preds[i].size(); ++p) {
                    std::unordered_set<int> intersection;
                    for (int v : next) {
                        if (doms[preds[i][p]].count(v)) intersection.insert(v);
                    }
                    next = std::move(intersection);
                }
                next.insert(static_cast<int>(i));
            }
            if (next != doms[i]) {
                doms[i] = std::move(next);
                changed = true;
            }
        }
    }
    return doms;
}

static std::vector<int> computeImmediateDominators(
    const std::vector<std::unordered_set<int>>& doms
) {
    std::vector<int> idom(doms.size(), -1);
    if (doms.empty()) return idom;
    idom[0] = 0;

    for (size_t block = 1; block < doms.size(); ++block) {
        for (int candidate : doms[block]) {
            if (candidate == static_cast<int>(block)) continue;
            bool isImmediate = true;
            for (int other : doms[block]) {
                if (other == static_cast<int>(block) || other == candidate) continue;
                if (doms[other].count(candidate)) {
                    isImmediate = false;
                    break;
                }
            }
            if (isImmediate) {
                idom[block] = candidate;
                break;
            }
        }
    }
    return idom;
}

static std::vector<std::vector<int>> computeDominanceFrontier(
    const std::vector<std::vector<int>>& preds,
    const std::vector<int>& idom
) {
    std::vector<std::unordered_set<int>> frontierSet(preds.size());
    for (size_t block = 0; block < preds.size(); ++block) {
        if (preds[block].size() < 2) continue;
        for (int pred : preds[block]) {
            int runner = pred;
            std::unordered_set<int> seen;
            while (runner != -1 && runner != idom[block]) {
                if (runner < 0 || runner >= static_cast<int>(idom.size())) break;
                if (!seen.insert(runner).second) break;
                frontierSet[runner].insert(static_cast<int>(block));
                int next = idom[runner];
                if (next < 0 || next == runner) break;
                runner = next;
            }
        }
    }

    std::vector<std::vector<int>> frontier(preds.size());
    for (size_t i = 0; i < frontierSet.size(); ++i) {
        frontier[i] = std::vector<int>(frontierSet[i].begin(), frontierSet[i].end());
    }
    return frontier;
}

static std::vector<int> findMem2RegCandidates(const Function& func) {
    std::unordered_map<int, bool> candidate;
    std::vector<int> order;

    for (const auto& block : func.blocks) {
        for (const auto& instr : block.instrs) {
            if (instr.op == Op::Alloca && instr.dest > 0) {
                candidate[instr.dest] = true;
                order.push_back(instr.dest);
            }
        }
    }

    auto reject = [&](int reg) {
        auto it = candidate.find(reg);
        if (it != candidate.end()) it->second = false;
    };

    for (const auto& block : func.blocks) {
        for (const auto& instr : block.instrs) {
            for (size_t argIndex = 0; argIndex < instr.args.size(); ++argIndex) {
                int arg = instr.args[argIndex];
                if (!candidate.count(arg)) continue;

                bool allowed = false;
                if (instr.op == Op::Load && argIndex == 0 && !instr.type.isArray()) {
                    allowed = true;
                } else if (instr.op == Op::Store && argIndex == 0 && !instr.type.isArray()) {
                    allowed = true;
                }
                if (!allowed) reject(arg);
            }
        }
    }

    std::vector<int> out;
    for (int reg : order) {
        auto it = candidate.find(reg);
        if (it != candidate.end() && it->second) out.push_back(reg);
    }
    return out;
}

static std::unordered_map<int, int> findSingleBlockPromotableAllocas(
    const Function& func,
    const std::vector<int>& candidates
) {
    std::unordered_set<int> candidateSet(candidates.begin(), candidates.end());
    std::unordered_map<int, int> blockOfUse;
    std::unordered_map<int, bool> promotable;

    for (int reg : candidates) {
        blockOfUse[reg] = -1;
        promotable[reg] = true;
    }

    for (size_t blockIndex = 0; blockIndex < func.blocks.size(); ++blockIndex) {
        for (const auto& instr : func.blocks[blockIndex].instrs) {
            for (size_t argIndex = 0; argIndex < instr.args.size(); ++argIndex) {
                int arg = instr.args[argIndex];
                if (!candidateSet.count(arg)) continue;
                if (blockOfUse[arg] == -1) blockOfUse[arg] = static_cast<int>(blockIndex);
                else if (blockOfUse[arg] != static_cast<int>(blockIndex)) promotable[arg] = false;
            }
        }
    }

    std::unordered_map<int, int> out;
    for (int reg : candidates) {
        if (!promotable[reg] || blockOfUse[reg] < 0) continue;
        bool currentKnown = false;
        const auto& block = func.blocks[blockOfUse[reg]];
        for (const auto& instr : block.instrs) {
            if (instr.op == Op::Store && !instr.args.empty() && instr.args[0] == reg && !instr.type.isArray()) {
                currentKnown = true;
            } else if (instr.op == Op::Load && !instr.args.empty() && instr.args[0] == reg && !instr.type.isArray()) {
                if (!currentKnown) {
                    promotable[reg] = false;
                    break;
                }
            }
        }
        if (promotable[reg]) out[reg] = blockOfUse[reg];
    }
    return out;
}

struct DominatedStorePromotion {
    int value_reg = -1;
    int store_block = -1;
    int store_index = -1;
};

static int nextVirtualReg(const Function& func);
static void replaceWithCopy(Instr& instr, int sourceReg);
static int countLeadingParamAllocas(const Function& func);

static std::unordered_map<int, DominatedStorePromotion> findDominatedSingleStorePromotableAllocas(
    const Function& func,
    const std::vector<int>& candidates,
    const std::vector<std::unordered_set<int>>& dominators
) {
    std::unordered_set<int> candidateSet(candidates.begin(), candidates.end());
    std::unordered_map<int, DominatedStorePromotion> storeInfo;
    std::unordered_map<int, int> storeCount;
    std::unordered_map<int, bool> valid;

    for (int reg : candidates) valid[reg] = true;

    for (size_t blockIndex = 0; blockIndex < func.blocks.size(); ++blockIndex) {
        for (size_t instrIndex = 0; instrIndex < func.blocks[blockIndex].instrs.size(); ++instrIndex) {
            const auto& instr = func.blocks[blockIndex].instrs[instrIndex];
            if (instr.op == Op::Store && !instr.args.empty() && candidateSet.count(instr.args[0]) && !instr.type.isArray()) {
                int reg = instr.args[0];
                storeCount[reg]++;
                if (storeCount[reg] == 1) {
                    storeInfo[reg] = {instr.args[1], static_cast<int>(blockIndex), static_cast<int>(instrIndex)};
                } else {
                    valid[reg] = false;
                }
            }
        }
    }

    for (size_t blockIndex = 0; blockIndex < func.blocks.size(); ++blockIndex) {
        for (size_t instrIndex = 0; instrIndex < func.blocks[blockIndex].instrs.size(); ++instrIndex) {
            const auto& instr = func.blocks[blockIndex].instrs[instrIndex];
            if (instr.op == Op::Load && !instr.args.empty() && candidateSet.count(instr.args[0]) && !instr.type.isArray()) {
                int reg = instr.args[0];
                if (storeCount[reg] != 1) {
                    valid[reg] = false;
                    continue;
                }
                const auto& info = storeInfo[reg];
                if (!dominators[blockIndex].count(info.store_block)) {
                    valid[reg] = false;
                    continue;
                }
                if (info.store_block == static_cast<int>(blockIndex) && info.store_index > static_cast<int>(instrIndex)) {
                    valid[reg] = false;
                }
            }
        }
    }

    std::unordered_map<int, DominatedStorePromotion> out;
    for (int reg : candidates) {
        if (valid[reg] && storeCount[reg] == 1) out[reg] = storeInfo[reg];
    }
    return out;
}

static void promoteSingleBlockAllocas(Function& func) {
    auto analysis = analyzeFunctionCFG(func);
    auto promotable = findSingleBlockPromotableAllocas(func, analysis.mem2reg_candidates);
    if (promotable.empty()) return;

    std::unordered_set<int> promotableSet;
    for (const auto& [reg, _] : promotable) promotableSet.insert(reg);

    auto resolveReg = [](int reg, const std::unordered_map<int, int>& replacements) {
        int cur = reg;
        while (true) {
            auto it = replacements.find(cur);
            if (it == replacements.end()) return cur;
            cur = it->second;
        }
    };

    for (size_t blockIndex = 0; blockIndex < func.blocks.size(); ++blockIndex) {
        auto& block = func.blocks[blockIndex];
        std::unordered_map<int, int> currentValue;
        std::unordered_map<int, int> replacements;
        std::vector<Instr> rewritten;
        rewritten.reserve(block.instrs.size());

        for (auto instr : block.instrs) {
            for (auto& arg : instr.args) arg = resolveReg(arg, replacements);

            if (instr.op == Op::Alloca && promotableSet.count(instr.dest) &&
                promotable[instr.dest] == static_cast<int>(blockIndex)) {
                continue;
            }
            if (instr.op == Op::Store && !instr.args.empty() && promotableSet.count(instr.args[0]) &&
                promotable[instr.args[0]] == static_cast<int>(blockIndex) && !instr.type.isArray()) {
                currentValue[instr.args[0]] = instr.args[1];
                continue;
            }
            if (instr.op == Op::Load && !instr.args.empty() && promotableSet.count(instr.args[0]) &&
                promotable[instr.args[0]] == static_cast<int>(blockIndex) && !instr.type.isArray()) {
                auto it = currentValue.find(instr.args[0]);
                if (it != currentValue.end() && instr.dest > 0) {
                    replacements[instr.dest] = it->second;
                    continue;
                }
            }

            rewritten.push_back(std::move(instr));
        }

        block.instrs = std::move(rewritten);
    }
}

static bool promoteReadOnlyArrayParamBaseLoads(Function& func) {
    if (func.blocks.empty() || func.paramRegs.empty()) return false;

    std::unordered_map<int, common::Type> candidates;
    for (size_t i = 0; i < func.paramRegs.size() && i < func.paramTypes.size(); ++i) {
        if (func.paramTypes[i].isArray()) candidates[func.paramRegs[i]] = func.paramTypes[i];
    }
    if (candidates.empty()) return false;

    std::unordered_map<int, int> promotedReg;
    int nextReg = nextVirtualReg(func);

    for (const auto& [candidate, type] : candidates) {
        bool valid = true;
        bool sawLoad = false;
        for (size_t blockIdx = 0; blockIdx < func.blocks.size() && valid; ++blockIdx) {
            for (const auto& instr : func.blocks[blockIdx].instrs) {
                if (instr.op == Op::Alloca && instr.dest == candidate) continue;

                bool touchesCandidate = false;
                for (size_t argIndex = 0; argIndex < instr.args.size(); ++argIndex) {
                    if (instr.args[argIndex] != candidate) continue;
                    touchesCandidate = true;
                    if (instr.op == Op::Load && argIndex == 0 && instr.type.isArray()) {
                        sawLoad = true;
                        continue;
                    }
                    valid = false;
                    break;
                }
                if (!valid) break;
                if (!touchesCandidate) continue;
            }
        }
        if (!valid || !sawLoad) continue;
        promotedReg[candidate] = nextReg++;
    }
    if (promotedReg.empty()) return false;

    auto& entry = func.blocks[0];
    size_t insertPos = 0;
    while (insertPos < entry.instrs.size() && entry.instrs[insertPos].op == Op::Alloca) ++insertPos;
    for (const auto& [candidate, reg] : promotedReg) {
        Instr load;
        load.op = Op::Load;
        load.dest = reg;
        load.args = {candidate};
        load.type = candidates[candidate];
        entry.instrs.insert(entry.instrs.begin() + static_cast<std::ptrdiff_t>(insertPos), std::move(load));
        ++insertPos;
    }

    bool changed = false;
    for (size_t blockIdx = 0; blockIdx < func.blocks.size(); ++blockIdx) {
        for (auto& instr : func.blocks[blockIdx].instrs) {
            if (instr.op != Op::Load || instr.args.size() != 1 || !instr.type.isArray()) continue;
            auto it = promotedReg.find(instr.args[0]);
            if (it == promotedReg.end()) continue;
            if (instr.dest == it->second && blockIdx == 0) continue;
            replaceWithCopy(instr, it->second);
            changed = true;
        }
    }
    return changed;
}

static void promoteDominatedSingleStoreAllocas(Function& func) {
    auto analysis = analyzeFunctionCFG(func);
    auto promotable = findDominatedSingleStorePromotableAllocas(
        func, analysis.mem2reg_candidates, analysis.dominators
    );
    if (promotable.empty()) return;

    std::unordered_set<int> promotableSet;
    for (const auto& [reg, _] : promotable) promotableSet.insert(reg);

    auto resolveReg = [](int reg, const std::unordered_map<int, int>& replacements) {
        int cur = reg;
        while (true) {
            auto it = replacements.find(cur);
            if (it == replacements.end()) return cur;
            cur = it->second;
        }
    };

    std::unordered_map<int, int> replacements;
    for (auto& block : func.blocks) {
        std::vector<Instr> rewritten;
        rewritten.reserve(block.instrs.size());
        for (auto instr : block.instrs) {
            for (auto& arg : instr.args) arg = resolveReg(arg, replacements);

            if (instr.op == Op::Alloca && promotableSet.count(instr.dest)) continue;
            if (instr.op == Op::Store && !instr.args.empty() && promotableSet.count(instr.args[0]) && !instr.type.isArray()) continue;
            if (instr.op == Op::Load && !instr.args.empty() && promotableSet.count(instr.args[0]) && !instr.type.isArray()) {
                if (instr.dest > 0) replacements[instr.dest] = promotable[instr.args[0]].value_reg;
                continue;
            }
            rewritten.push_back(std::move(instr));
        }
        block.instrs = std::move(rewritten);
    }
}

struct MergePointPromotion {
    int merge_block = -1;
    common::Type type = intTy();
    std::vector<std::pair<int, int>> pred_values;
};

static std::vector<char> computeNaturalLoopBlocks(const CFGAnalysis& analysis);

static int nextVirtualReg(const Function& func) {
    int maxReg = 0;
    for (const auto& block : func.blocks) {
        for (const auto& instr : block.instrs) {
            maxReg = std::max(maxReg, instr.dest);
            for (int arg : instr.args) maxReg = std::max(maxReg, arg);
        }
    }
    return maxReg + 1;
}

static void promoteSimpleLoopHeaderPhiAllocas(Function& func) {
    auto analysis = analyzeFunctionCFG(func);
    if (func.blocks.empty()) return;

    std::unordered_map<int, common::Type> candidateType;
    std::unordered_set<int> candidateSet(
        analysis.mem2reg_candidates.begin(), analysis.mem2reg_candidates.end()
    );
    for (const auto& block : func.blocks) {
        for (const auto& instr : block.instrs) {
            if ((instr.op == Op::Load || instr.op == Op::Store) && !instr.args.empty() &&
                candidateSet.count(instr.args[0]) && !instr.type.isArray()) {
                candidateType[instr.args[0]] = instr.type;
            }
        }
    }

    int nextReg = nextVirtualReg(func);

    auto reachesWithoutHeader = [&](int header, int start, int target) {
        std::vector<char> seen(func.blocks.size(), 0);
        std::vector<int> worklist = {start};
        seen[start] = 1;
        while (!worklist.empty()) {
            int cur = worklist.back();
            worklist.pop_back();
            if (cur == target) return true;
            for (int succ : analysis.successors[cur]) {
                if (succ == header) continue;
                if (!seen[succ]) {
                    seen[succ] = 1;
                    worklist.push_back(succ);
                }
            }
        }
        return false;
    };

    for (int candidate : analysis.mem2reg_candidates) {
        auto typeIt = candidateType.find(candidate);
        if (typeIt == candidateType.end()) continue;

        int chosenHeader = -1;
        int chosenPreheader = -1;
        std::vector<int> chosenLatches;
        std::vector<int> chosenTopo;
        std::vector<char> chosenInRegion(func.blocks.size(), 0);
        std::vector<char> chosenIsExit(func.blocks.size(), 0);

        for (size_t header = 0; header < func.blocks.size(); ++header) {
            const auto& preds = analysis.predecessors[header];
            if (preds.size() < 2) continue;

            std::vector<int> latches;
            int preheader = -1;
            for (int pred : preds) {
                if (pred != static_cast<int>(header) &&
                    analysis.dominators[pred].count(static_cast<int>(header))) {
                    latches.push_back(pred);
                } else {
                    if (preheader >= 0) {
                        preheader = -1;
                        break;
                    }
                    preheader = pred;
                }
            }
            if (preheader < 0 || latches.empty()) continue;

            bool validLatchSet = true;
            for (int latch : latches) {
                if (analysis.successors[latch].size() != 1 ||
                    analysis.successors[latch][0] != static_cast<int>(header)) {
                    validLatchSet = false;
                    break;
                }
            }
            if (!validLatchSet) {
                continue;
            }

            const auto& succs = analysis.successors[header];
            if (succs.size() != 2) continue;

            int bodyEntry = -1;
            std::vector<int> headerExits;
            for (int succ : succs) {
                bool reachesLatch = false;
                for (int latch : latches) {
                    if (reachesWithoutHeader(static_cast<int>(header), succ, latch)) {
                        reachesLatch = true;
                        break;
                    }
                }
                if (reachesLatch) {
                    if (bodyEntry >= 0) {
                        bodyEntry = -1;
                        break;
                    }
                    bodyEntry = succ;
                } else {
                    headerExits.push_back(succ);
                }
            }
            if (bodyEntry < 0 || headerExits.size() != 1) continue;
            if (analysis.predecessors[bodyEntry].size() != 1 ||
                analysis.predecessors[bodyEntry][0] != static_cast<int>(header)) {
                continue;
            }

            std::vector<char> inRegion(func.blocks.size(), 0);
            std::vector<char> isExit(func.blocks.size(), 0);
            for (int exitBlock : headerExits) isExit[exitBlock] = 1;
            std::vector<int> regionBlocks;
            {
                std::vector<int> worklist = {bodyEntry};
                inRegion[bodyEntry] = 1;
                while (!worklist.empty()) {
                    int cur = worklist.back();
                    worklist.pop_back();
                    regionBlocks.push_back(cur);
                    for (int succ : analysis.successors[cur]) {
                        if (succ == static_cast<int>(header)) continue;
                        bool reachesLatch = false;
                        for (int latch : latches) {
                            if (reachesWithoutHeader(static_cast<int>(header), succ, latch)) {
                                reachesLatch = true;
                                break;
                            }
                        }
                        if (reachesLatch) {
                            if (!inRegion[succ]) {
                                inRegion[succ] = 1;
                                worklist.push_back(succ);
                            }
                        } else {
                            isExit[succ] = 1;
                        }
                    }
                }
            }

            bool allLatchesInRegion = true;
            for (int latch : latches) {
                if (!inRegion[latch]) {
                    allLatchesInRegion = false;
                    break;
                }
            }
            if (!allLatchesInRegion) continue;

            bool validLoopShape = true;
            bool sawHeaderExitPred = false;
            for (size_t exitBlock = 0; exitBlock < func.blocks.size(); ++exitBlock) {
                if (!isExit[exitBlock]) continue;
                for (int pred : analysis.predecessors[exitBlock]) {
                    if (pred == static_cast<int>(header)) {
                        sawHeaderExitPred = true;
                        continue;
                    }
                    if (!inRegion[pred]) {
                        validLoopShape = false;
                        break;
                    }
                }
                if (!validLoopShape) break;
            }
            if (!validLoopShape || !sawHeaderExitPred) continue;

            for (int block : regionBlocks) {
                if (!analysis.dominators[block].count(static_cast<int>(header))) {
                    validLoopShape = false;
                    break;
                }
                bool isLatch = false;
                for (int latch : latches) {
                    if (block == latch) {
                        isLatch = true;
                        break;
                    }
                }
                if (isLatch) {
                    continue;
                }
                for (int succ : analysis.successors[block]) {
                    if (!inRegion[succ] && !isExit[succ]) {
                        validLoopShape = false;
                        break;
                    }
                }
                if (!validLoopShape) break;
            }
            if (!validLoopShape) continue;

            for (size_t exitBlock = 0; exitBlock < func.blocks.size(); ++exitBlock) {
                if (!isExit[exitBlock]) continue;
                for (int succ : analysis.successors[exitBlock]) {
                    if (succ == static_cast<int>(header) || inRegion[succ] || isExit[succ]) {
                        validLoopShape = false;
                        break;
                    }
                }
                if (!validLoopShape) break;
            }
            if (!validLoopShape) continue;

            std::vector<int> nodes = regionBlocks;
            for (size_t exitBlock = 0; exitBlock < func.blocks.size(); ++exitBlock) {
                if (isExit[exitBlock]) nodes.push_back(static_cast<int>(exitBlock));
            }
            std::unordered_map<int, int> nodeIndex;
            for (size_t i = 0; i < nodes.size(); ++i) nodeIndex[nodes[i]] = static_cast<int>(i);

            std::vector<int> indegree(nodes.size(), 0);
            for (size_t i = 0; i < nodes.size(); ++i) {
                int block = nodes[i];
                for (int pred : analysis.predecessors[block]) {
                    if (pred == static_cast<int>(header)) continue;
                    auto it = nodeIndex.find(pred);
                    if (it == nodeIndex.end()) {
                        validLoopShape = false;
                        break;
                    }
                    indegree[i]++;
                }
                if (!validLoopShape) break;
            }
            if (!validLoopShape) continue;

            std::vector<int> topo;
            std::vector<int> queue;
            for (size_t i = 0; i < nodes.size(); ++i) {
                if (indegree[i] == 0) queue.push_back(nodes[i]);
            }
            while (!queue.empty()) {
                int cur = queue.back();
                queue.pop_back();
                topo.push_back(cur);
                for (int succ : analysis.successors[cur]) {
                    auto it = nodeIndex.find(succ);
                    if (it == nodeIndex.end()) continue;
                    int succIdx = it->second;
                    if (--indegree[succIdx] == 0) queue.push_back(succ);
                }
            }
            if (topo.size() != nodes.size()) continue;

            bool validCandidateShape = true;
            bool sawInitStore = false;
            for (size_t blockIndex = 0; blockIndex < func.blocks.size() && validCandidateShape; ++blockIndex) {
                for (const auto& instr : func.blocks[blockIndex].instrs) {
                    if (instr.op == Op::Alloca && instr.dest == candidate) {
                        if (static_cast<int>(blockIndex) != preheader) validCandidateShape = false;
                        continue;
                    }

                    bool touchesCandidate = false;
                    if (!instr.args.empty() && instr.args[0] == candidate &&
                        (instr.op == Op::Load || instr.op == Op::Store) && !instr.type.isArray()) {
                        touchesCandidate = true;
                    } else {
                        for (int arg : instr.args) {
                            if (arg == candidate) {
                                validCandidateShape = false;
                                touchesCandidate = true;
                                break;
                            }
                        }
                    }
                    if (!touchesCandidate) continue;

                    if (instr.op == Op::Store && instr.args[0] == candidate && !instr.type.isArray()) {
                        if (static_cast<int>(blockIndex) == preheader) {
                            if (sawInitStore) {
                                validCandidateShape = false;
                                break;
                            }
                            sawInitStore = true;
                        } else {
                            if (static_cast<int>(blockIndex) == static_cast<int>(header) ||
                                isExit[blockIndex] ||
                                !inRegion[blockIndex]) {
                                validCandidateShape = false;
                                break;
                            }
                        }
                    } else if (instr.op == Op::Load && instr.args[0] == candidate && !instr.type.isArray()) {
                        bool allowed = static_cast<int>(blockIndex) == static_cast<int>(header) ||
                            isExit[blockIndex] ||
                            inRegion[blockIndex];
                        if (!allowed) {
                            validCandidateShape = false;
                            break;
                        }
                    } else {
                        validCandidateShape = false;
                        break;
                    }
                }
            }
            if (!validCandidateShape || !sawInitStore) continue;

            chosenHeader = static_cast<int>(header);
            chosenPreheader = preheader;
            chosenLatches = std::move(latches);
            chosenTopo = std::move(topo);
            chosenInRegion = std::move(inRegion);
            chosenIsExit = std::move(isExit);
            break;
        }

        if (chosenHeader < 0) continue;

        struct BlockState {
            bool incoming_known = false;
            int incoming_value = -1;
            bool has_phi = false;
            int phi_reg = -1;
            std::vector<std::pair<int, int>> phi_inputs;
            bool outgoing_known = false;
            int outgoing_value = -1;
            std::unordered_map<int, int> replacements;
            std::unordered_map<int, int> outgoing_aliases;
            std::vector<Instr> rewritten;
        };

        std::vector<BlockState> state(func.blocks.size());
        std::vector<std::vector<Instr>> rewrittenBlocks(func.blocks.size());
        bool valid = true;

        int initValue = -1;
        {
            bool currentKnown = false;
            std::vector<Instr> rewritten;
            for (auto instr : func.blocks[chosenPreheader].instrs) {
                if (instr.op == Op::Alloca && instr.dest == candidate) continue;
                if (instr.op == Op::Load && !instr.args.empty() &&
                    instr.args[0] == candidate && !instr.type.isArray()) {
                    valid = false;
                    break;
                }
                if (instr.op == Op::Store && !instr.args.empty() &&
                    instr.args[0] == candidate && !instr.type.isArray()) {
                    currentKnown = true;
                    initValue = instr.args[1];
                    continue;
                }
                rewritten.push_back(std::move(instr));
            }
            if (!valid || !currentKnown) continue;
            rewrittenBlocks[chosenPreheader] = std::move(rewritten);
        }

        int headerPhiReg = nextReg++;
        {
            std::unordered_map<int, int> replacements;
            std::vector<Instr> rewritten;
            for (auto instr : func.blocks[chosenHeader].instrs) {
                for (auto& arg : instr.args) {
                    auto it = replacements.find(arg);
                    if (it != replacements.end()) arg = it->second;
                }
                if (instr.op == Op::Load && !instr.args.empty() &&
                    instr.args[0] == candidate && !instr.type.isArray()) {
                    if (instr.dest <= 0) {
                        valid = false;
                        break;
                    }
                    replacements[instr.dest] = headerPhiReg;
                    continue;
                }
                if (instr.op == Op::Store && !instr.args.empty() &&
                    instr.args[0] == candidate && !instr.type.isArray()) {
                    valid = false;
                    break;
                }
                rewritten.push_back(std::move(instr));
            }
            if (!valid) continue;
            state[chosenHeader].outgoing_aliases = replacements;
            rewrittenBlocks[chosenHeader] = std::move(rewritten);
        }

        for (int blockIndex : chosenTopo) {
            auto& blockState = state[blockIndex];
            std::vector<std::pair<int, int>> incomingPairs;
            bool haveAliasSeed = false;
            for (int pred : analysis.predecessors[blockIndex]) {
                const std::unordered_map<int, int>* predAliases = nullptr;
                if (pred == chosenHeader) {
                    predAliases = &state[chosenHeader].outgoing_aliases;
                    incomingPairs.push_back({pred, headerPhiReg});
                } else if (pred >= 0 && pred < static_cast<int>(func.blocks.size()) &&
                           chosenInRegion[pred]) {
                    if (!state[pred].outgoing_known) {
                        valid = false;
                        break;
                    }
                    predAliases = &state[pred].outgoing_aliases;
                    incomingPairs.push_back({pred, state[pred].outgoing_value});
                } else {
                    valid = false;
                    break;
                }

                if (!predAliases) {
                    valid = false;
                    break;
                }
                if (!haveAliasSeed) {
                    blockState.replacements = *predAliases;
                    haveAliasSeed = true;
                } else {
                    for (auto it = blockState.replacements.begin(); it != blockState.replacements.end();) {
                        auto predIt = predAliases->find(it->first);
                        if (predIt == predAliases->end() || predIt->second != it->second) {
                            it = blockState.replacements.erase(it);
                        } else {
                            ++it;
                        }
                    }
                }
            }
            if (!valid || incomingPairs.empty()) break;

            bool sameIncoming = true;
            int incomingValue = incomingPairs[0].second;
            for (const auto& pair : incomingPairs) {
                if (pair.second != incomingValue) {
                    sameIncoming = false;
                    break;
                }
            }
            if (sameIncoming) {
                blockState.incoming_known = true;
                blockState.incoming_value = incomingValue;
            } else {
                blockState.has_phi = true;
                blockState.phi_reg = nextReg++;
                blockState.incoming_known = true;
                blockState.incoming_value = blockState.phi_reg;
                blockState.phi_inputs = incomingPairs;
            }

            if (blockState.has_phi) {
                Instr phi;
                phi.op = Op::Phi;
                phi.dest = blockState.phi_reg;
                phi.type = typeIt->second;
                for (const auto& [pred, value] : blockState.phi_inputs) {
                    phi.args.push_back(value);
                    phi.phi_labels.push_back(func.blocks[pred].label);
                }
                blockState.rewritten.push_back(std::move(phi));
            }

            bool currentKnown = blockState.incoming_known;
            int currentValue = blockState.incoming_value;
            for (auto instr : func.blocks[blockIndex].instrs) {
                if (instr.op == Op::Phi) {
                    for (size_t incoming = 0; incoming < instr.args.size() &&
                                              incoming < instr.phi_labels.size(); ++incoming) {
                        auto predIt = analysis.label_to_index.find(instr.phi_labels[incoming]);
                        if (predIt == analysis.label_to_index.end()) continue;
                        auto aliasIt = state[predIt->second].outgoing_aliases.find(instr.args[incoming]);
                        if (aliasIt != state[predIt->second].outgoing_aliases.end()) {
                            instr.args[incoming] = aliasIt->second;
                        }
                    }
                }
                for (auto& arg : instr.args) {
                    auto it = blockState.replacements.find(arg);
                    if (it != blockState.replacements.end()) arg = it->second;
                }
                if (instr.op == Op::Alloca && instr.dest == candidate) {
                    valid = false;
                    break;
                }
                if (instr.op == Op::Load && !instr.args.empty() &&
                    instr.args[0] == candidate && !instr.type.isArray()) {
                    if (!currentKnown || instr.dest <= 0) {
                        valid = false;
                        break;
                    }
                    blockState.replacements[instr.dest] = currentValue;
                    continue;
                }
                if (instr.op == Op::Store && !instr.args.empty() &&
                    instr.args[0] == candidate && !instr.type.isArray()) {
                    currentKnown = true;
                    currentValue = instr.args[1];
                    continue;
                }
                blockState.rewritten.push_back(std::move(instr));
            }
            if (!valid) break;
            blockState.outgoing_known = currentKnown;
            blockState.outgoing_value = currentValue;
            blockState.outgoing_aliases = blockState.replacements;
            rewrittenBlocks[blockIndex] = std::move(blockState.rewritten);
        }
        if (!valid) continue;
        for (int latch : chosenLatches) {
            if (!state[latch].outgoing_known) {
                valid = false;
                break;
            }
        }
        if (!valid) continue;

        Instr headerPhi;
        headerPhi.op = Op::Phi;
        headerPhi.dest = headerPhiReg;
        headerPhi.type = typeIt->second;
        headerPhi.args.push_back(initValue);
        headerPhi.phi_labels.push_back(func.blocks[chosenPreheader].label);
        for (int latch : chosenLatches) {
            headerPhi.args.push_back(state[latch].outgoing_value);
            headerPhi.phi_labels.push_back(func.blocks[latch].label);
        }
        rewrittenBlocks[chosenHeader].insert(rewrittenBlocks[chosenHeader].begin(), std::move(headerPhi));

        func.blocks[chosenPreheader].instrs = std::move(rewrittenBlocks[chosenPreheader]);
        func.blocks[chosenHeader].instrs = std::move(rewrittenBlocks[chosenHeader]);
        for (int blockIndex : chosenTopo) {
            func.blocks[blockIndex].instrs = std::move(rewrittenBlocks[blockIndex]);
        }
    }
}

static std::unordered_map<int, MergePointPromotion> findMergePointPromotableAllocas(
    const Function& func,
    const CFGAnalysis& analysis
) {
    std::unordered_set<int> candidateSet(
        analysis.mem2reg_candidates.begin(), analysis.mem2reg_candidates.end()
    );
    auto inNaturalLoop = computeNaturalLoopBlocks(analysis);
    std::unordered_map<int, std::vector<std::pair<int, int>>> stores;
    std::unordered_map<int, std::vector<std::pair<int, int>>> loads;
    std::unordered_map<int, common::Type> candidateType;
    std::vector<int> depth(func.blocks.size(), 0);
    for (size_t i = 1; i < func.blocks.size(); ++i) {
        int cur = static_cast<int>(i);
        while (cur != 0 && cur != -1) {
            depth[i]++;
            if (analysis.immediate_dominator[cur] == cur) break;
            cur = analysis.immediate_dominator[cur];
        }
    }

    for (size_t blockIndex = 0; blockIndex < func.blocks.size(); ++blockIndex) {
        for (const auto& instr : func.blocks[blockIndex].instrs) {
            if (instr.op == Op::Store && !instr.args.empty() && candidateSet.count(instr.args[0]) && !instr.type.isArray()) {
                stores[instr.args[0]].push_back({static_cast<int>(blockIndex), instr.args[1]});
                candidateType[instr.args[0]] = instr.type;
            } else if (instr.op == Op::Load && !instr.args.empty() && candidateSet.count(instr.args[0]) && !instr.type.isArray()) {
                loads[instr.args[0]].push_back({static_cast<int>(blockIndex), instr.dest});
                candidateType[instr.args[0]] = instr.type;
            }
        }
    }

    std::unordered_map<int, MergePointPromotion> out;
    for (int reg : analysis.mem2reg_candidates) {
        auto lit = loads.find(reg);
        auto sit = stores.find(reg);
        if (lit == loads.end() || sit == stores.end()) continue;
        if (lit->second.empty() || sit->second.empty()) continue;

        for (size_t mergeBlock = 0; mergeBlock < func.blocks.size(); ++mergeBlock) {
            const auto& preds = analysis.predecessors[mergeBlock];
            if (preds.size() < 2) continue;
            if (inNaturalLoop[mergeBlock]) continue;

            bool isLoopHeader = false;
            for (int pred : preds) {
                if (pred != static_cast<int>(mergeBlock) &&
                    analysis.dominators[pred].count(static_cast<int>(mergeBlock))) {
                    isLoopHeader = true;
                    break;
                }
            }
            if (isLoopHeader) continue;

            bool loadsDominatedByMerge = true;
            for (const auto& [blockIndex, _] : lit->second) {
                if (!analysis.dominators[blockIndex].count(static_cast<int>(mergeBlock))) {
                    loadsDominatedByMerge = false;
                    break;
                }
            }
            if (!loadsDominatedByMerge) continue;

            bool hasPostMergeStore = false;
            for (const auto& [blockIndex, _] : sit->second) {
                if (blockIndex == static_cast<int>(mergeBlock)) continue;
                if (analysis.dominators[blockIndex].count(static_cast<int>(mergeBlock))) {
                    hasPostMergeStore = true;
                    break;
                }
            }
            if (hasPostMergeStore) continue;

            std::unordered_map<int, int> predValue;
            bool valid = true;
            for (int pred : preds) {
                int bestDepth = -1;
                int bestBlock = -1;
                int bestValue = -1;
                for (const auto& [blockIndex, valueReg] : sit->second) {
                    if (!analysis.dominators[pred].count(blockIndex)) continue;
                    if (depth[blockIndex] > bestDepth) {
                        bestDepth = depth[blockIndex];
                        bestBlock = blockIndex;
                        bestValue = valueReg;
                    }
                }
                if (bestValue < 0) {
                    valid = false;
                    break;
                }
                if (bestBlock != static_cast<int>(mergeBlock) &&
                    analysis.dominators[bestBlock].count(static_cast<int>(mergeBlock))) {
                    valid = false;
                    break;
                }
                predValue[pred] = bestValue;
            }
            if (!valid) continue;

            MergePointPromotion promotion;
            promotion.merge_block = static_cast<int>(mergeBlock);
            promotion.type = candidateType[reg];
            for (int pred : preds) promotion.pred_values.push_back({pred, predValue[pred]});
            out[reg] = std::move(promotion);
            break;
        }
    }
    return out;
}

static bool hasBackedge(const CFGAnalysis& analysis) {
    for (size_t block = 0; block < analysis.predecessors.size(); ++block) {
        for (int pred : analysis.predecessors[block]) {
            if (pred != static_cast<int>(block) && analysis.dominators[pred].count(static_cast<int>(block)))
                return true;
        }
    }
    return false;
}

static std::vector<char> computeNaturalLoopBlocks(const CFGAnalysis& analysis) {
    std::vector<char> inLoop(analysis.predecessors.size(), 0);
    for (size_t header = 0; header < analysis.predecessors.size(); ++header) {
        for (int pred : analysis.predecessors[header]) {
            if (pred == static_cast<int>(header)) continue;
            if (!analysis.dominators[pred].count(static_cast<int>(header))) continue;

            std::vector<int> worklist = {pred};
            inLoop[header] = 1;
            inLoop[pred] = 1;

            while (!worklist.empty()) {
                int cur = worklist.back();
                worklist.pop_back();
                for (int loopPred : analysis.predecessors[cur]) {
                    if (inLoop[loopPred]) continue;
                    inLoop[loopPred] = 1;
                    if (loopPred != static_cast<int>(header)) worklist.push_back(loopPred);
                }
            }
        }
    }
    return inLoop;
}

static std::vector<int> topoOrder(const CFGAnalysis& analysis) {
    std::vector<int> indegree(analysis.successors.size(), 0);
    for (const auto& succs : analysis.successors) {
        for (int succ : succs) indegree[succ]++;
    }
    std::vector<int> order;
    std::vector<int> queue;
    for (size_t i = 0; i < indegree.size(); ++i) {
        if (indegree[i] == 0) queue.push_back(static_cast<int>(i));
    }
    while (!queue.empty()) {
        int cur = queue.back();
        queue.pop_back();
        order.push_back(cur);
        for (int succ : analysis.successors[cur]) {
            if (--indegree[succ] == 0) queue.push_back(succ);
        }
    }
    return order;
}

static void promoteAcyclicScalarAllocas(Function& func) {
    auto analysis = analyzeFunctionCFG(func);
    if (hasBackedge(analysis)) return;

    auto order = topoOrder(analysis);
    if (order.size() != func.blocks.size()) return;

    int nextReg = nextVirtualReg(func);

    for (int candidate : analysis.mem2reg_candidates) {
        common::Type candidateType = intTy();
        bool haveType = false;
        for (const auto& block : func.blocks) {
            for (const auto& instr : block.instrs) {
                if ((instr.op == Op::Load || instr.op == Op::Store) && !instr.args.empty() &&
                    instr.args[0] == candidate && !instr.type.isArray()) {
                    candidateType = instr.type;
                    haveType = true;
                    break;
                }
            }
            if (haveType) break;
        }
        if (!haveType) continue;

        struct BlockResult {
            bool incoming_known = false;
            int incoming_value = -1;
            bool has_phi = false;
            int phi_reg = -1;
            std::vector<std::pair<int, int>> phi_inputs;
            bool outgoing_known = false;
            int outgoing_value = -1;
            std::unordered_map<int, int> replacements;
            std::unordered_map<int, int> outgoing_aliases;
            std::vector<Instr> rewritten;
        };

        std::vector<BlockResult> blockState(func.blocks.size());
        bool valid = true;

        for (int blockIndex : order) {
            auto& state = blockState[blockIndex];
            const auto& preds = analysis.predecessors[blockIndex];

            if (preds.size() == 1) {
                state.replacements = blockState[preds[0]].outgoing_aliases;
            }

            if (blockIndex == 0) {
                state.incoming_known = false;
            } else if (!preds.empty()) {
                bool allKnown = true;
                int firstValue = -1;
                bool allSame = true;
                for (int pred : preds) {
                    if (!blockState[pred].outgoing_known) {
                        allKnown = false;
                        break;
                    }
                    int value = blockState[pred].outgoing_value;
                    if (firstValue < 0) firstValue = value;
                    else if (value != firstValue) allSame = false;
                    state.phi_inputs.push_back({pred, value});
                }

                if (allKnown) {
                    if (allSame) {
                        state.incoming_known = true;
                        state.incoming_value = firstValue;
                    } else {
                        state.has_phi = true;
                        state.phi_reg = nextReg++;
                        state.incoming_known = true;
                        state.incoming_value = state.phi_reg;
                    }
                }
            }

            if (state.has_phi) {
                Instr phi;
                phi.op = Op::Phi;
                phi.dest = state.phi_reg;
                phi.type = candidateType;
                for (const auto& [pred, value] : state.phi_inputs) {
                    phi.args.push_back(value);
                    phi.phi_labels.push_back(func.blocks[pred].label);
                }
                state.rewritten.push_back(std::move(phi));
            }

            bool currentKnown = state.incoming_known;
            int currentValue = state.incoming_value;

            for (auto instr : func.blocks[blockIndex].instrs) {
                for (auto& arg : instr.args) {
                    auto it = state.replacements.find(arg);
                    if (it != state.replacements.end()) arg = it->second;
                }

                if (instr.op == Op::Alloca && instr.dest == candidate) {
                    continue;
                }
                if (instr.op == Op::Store && !instr.args.empty() && instr.args[0] == candidate && !instr.type.isArray()) {
                    currentKnown = true;
                    currentValue = instr.args[1];
                    continue;
                }
                if (instr.op == Op::Load && !instr.args.empty() && instr.args[0] == candidate && !instr.type.isArray()) {
                    if (!currentKnown || instr.dest <= 0) {
                        valid = false;
                        break;
                    }
                    state.replacements[instr.dest] = currentValue;
                    continue;
                }

                state.rewritten.push_back(std::move(instr));
            }

            if (!valid) break;
            state.outgoing_known = currentKnown;
            state.outgoing_value = currentValue;
            state.outgoing_aliases = state.replacements;
        }

        if (!valid) continue;

        for (size_t i = 0; i < func.blocks.size(); ++i) {
            func.blocks[i].instrs = std::move(blockState[i].rewritten);
        }
    }
}

static void insertMergePointPhiNodes(Function& func) {
    auto analysis = analyzeFunctionCFG(func);
    auto promotable = findMergePointPromotableAllocas(func, analysis);
    if (promotable.empty()) return;

    std::unordered_set<int> promotableSet;
    for (const auto& [reg, _] : promotable) promotableSet.insert(reg);

    int nextReg = nextVirtualReg(func);
    std::unordered_map<int, int> phiRegs;
    for (const auto& [reg, _] : promotable) phiRegs[reg] = nextReg++;

    for (auto& block : func.blocks) {
        std::unordered_map<int, int> replacements;
        for (const auto& instr : block.instrs) {
            if (instr.op == Op::Load && !instr.args.empty() && promotableSet.count(instr.args[0]) && !instr.type.isArray()) {
                replacements[instr.dest] = phiRegs[instr.args[0]];
            }
        }
        std::vector<Instr> rewritten;
        rewritten.reserve(block.instrs.size());
        for (auto instr : block.instrs) {
            for (auto& arg : instr.args) {
                auto it = replacements.find(arg);
                if (it != replacements.end()) arg = it->second;
            }
            if (instr.op == Op::Alloca && promotableSet.count(instr.dest)) continue;
            if (instr.op == Op::Store && !instr.args.empty() && promotableSet.count(instr.args[0]) && !instr.type.isArray()) continue;
            if (instr.op == Op::Load && !instr.args.empty() && promotableSet.count(instr.args[0]) && !instr.type.isArray()) {
                continue;
            }
            rewritten.push_back(std::move(instr));
        }
        block.instrs = std::move(rewritten);
    }

    for (const auto& [allocaReg, promotion] : promotable) {
        Instr phi;
        phi.op = Op::Phi;
        phi.dest = phiRegs[allocaReg];
        phi.type = promotion.type;
        for (const auto& [predBlockIndex, valueReg] : promotion.pred_values) {
            phi.args.push_back(valueReg);
            phi.phi_labels.push_back(func.blocks[predBlockIndex].label);
        }
        auto& mergeInstrs = func.blocks[promotion.merge_block].instrs;
        mergeInstrs.insert(mergeInstrs.begin(), std::move(phi));
    }
}

static void simplifyTrivialPhiNodes(Function& func) {
    int nextReg = nextVirtualReg(func);
    std::unordered_map<int, int> replacements;

    auto resolveReplacement = [&](int reg) {
        int cur = reg;
        while (true) {
            auto it = replacements.find(cur);
            if (it == replacements.end()) break;
            cur = it->second;
        }
        return cur;
    };

    auto findDef = [&](int reg) -> const Instr* {
        for (const auto& searchBlock : func.blocks) {
            for (const auto& candidate : searchBlock.instrs) {
                if (candidate.dest == reg) return &candidate;
            }
        }
        return nullptr;
    };

    for (auto& block : func.blocks) {
        std::vector<Instr> rewritten;
        rewritten.reserve(block.instrs.size());

        for (auto instr : block.instrs) {
            for (auto& arg : instr.args) {
                arg = resolveReplacement(arg);
            }

            if (instr.op != Op::Phi) {
                rewritten.push_back(std::move(instr));
                continue;
            }

            bool sameValue = !instr.args.empty();
            int sameValueReg = -1;
            for (int arg : instr.args) {
                if (arg == instr.dest) continue;
                if (sameValueReg < 0) {
                    sameValueReg = arg;
                } else if (arg != sameValueReg) {
                    sameValue = false;
                    break;
                }
            }
            if (sameValue && sameValueReg >= 0) {
                replacements[instr.dest] = sameValueReg;
                continue;
            }

            bool sameIntConst = false;
            int constValue = 0;
            bool sameFloatConst = false;
            float floatConstValue = 0.0f;
            bool sawNonSelfIncoming = false;
            for (int arg : instr.args) {
                if (arg == instr.dest) continue;
                const Instr* def = findDef(arg);
                if (!def) {
                    sameIntConst = false;
                    sameFloatConst = false;
                    break;
                }

                if (!sawNonSelfIncoming) {
                    sameIntConst = true;
                    sameFloatConst = true;
                    if (def->op == Op::Add && def->args.empty()) constValue = def->imm;
                    if (def->op == Op::FAdd && def->args.empty()) floatConstValue = def->fImm;
                    sawNonSelfIncoming = true;
                }

                if (def->op == Op::Add && def->args.empty()) {
                    if (def->imm != constValue) sameIntConst = false;
                } else {
                    sameIntConst = false;
                }

                if (def->op == Op::FAdd && def->args.empty()) {
                    if (def->fImm != floatConstValue) sameFloatConst = false;
                } else {
                    sameFloatConst = false;
                }
            }

            if (sameIntConst) {
                Instr folded;
                folded.op = Op::Add;
                folded.dest = nextReg++;
                folded.imm = constValue;
                folded.type = intTy();
                replacements[instr.dest] = folded.dest;
                rewritten.push_back(std::move(folded));
                continue;
            }

            if (sameFloatConst) {
                Instr folded;
                folded.op = Op::FAdd;
                folded.dest = nextReg++;
                folded.fImm = floatConstValue;
                folded.type = floatTy();
                replacements[instr.dest] = folded.dest;
                rewritten.push_back(std::move(folded));
                continue;
            }

            bool sameSimplifiedValue = !instr.args.empty();
            int simplifiedValue = -1;
            for (size_t i = 0; i < instr.args.size(); ++i) {
                int resolved = resolveReplacement(instr.args[i]);
                const Instr* def = findDef(resolved);
                if (def && def->op == Op::Phi && def->args.size() == 1) {
                    resolved = resolveReplacement(def->args[0]);
                }

                if (i == 0) simplifiedValue = resolved;
                else if (resolved != simplifiedValue) sameSimplifiedValue = false;
            }
            if (sameSimplifiedValue) {
                replacements[instr.dest] = simplifiedValue;
                continue;
            }

            rewritten.push_back(std::move(instr));
        }

        block.instrs = std::move(rewritten);
    }
}

static void eliminateDeadPhiNodes(Function& func) {
    std::unordered_map<int, int> useCount;
    for (const auto& block : func.blocks) {
        for (const auto& instr : block.instrs) {
            for (int arg : instr.args) useCount[arg]++;
        }
    }

    for (auto& block : func.blocks) {
        std::vector<Instr> kept;
        kept.reserve(block.instrs.size());
        for (auto& instr : block.instrs) {
            if (instr.op == Op::Phi && instr.dest > 0) {
                auto it = useCount.find(instr.dest);
                if (it == useCount.end() || it->second == 0) continue;
            }
            kept.push_back(std::move(instr));
        }
        block.instrs = std::move(kept);
    }
}

static void lowerPhiNodesToCopies(Function& func) {
    auto labelToIndex = buildLabelToIndex(func);

    for (auto& block : func.blocks) {
        std::vector<Instr> kept;
        kept.reserve(block.instrs.size());
        for (auto& instr : block.instrs) {
            if (instr.op != Op::Phi) {
                kept.push_back(std::move(instr));
                continue;
            }

            for (size_t incoming = 0; incoming < instr.args.size(); ++incoming) {
                auto it = labelToIndex.find(instr.phi_labels[incoming]);
                if (it == labelToIndex.end()) continue;
                auto& predInstrs = func.blocks[it->second].instrs;
                size_t insertPos = predInstrs.size();
                if (!predInstrs.empty()) {
                    Op tail = predInstrs.back().op;
                    if (tail == Op::Br || tail == Op::CondBr || tail == Op::Ret)
                        insertPos = predInstrs.size() - 1;
                }
                Instr copy;
                copy.op = Op::Copy;
                copy.dest = instr.dest;
                copy.args = {instr.args[incoming]};
                copy.type = instr.type;
                predInstrs.insert(predInstrs.begin() + insertPos, std::move(copy));
            }
        }
        block.instrs = std::move(kept);
    }
}

static void simplifyCopyChains(Function& func) {
    for (auto& block : func.blocks) {
        std::unordered_map<int, int> replacements;
        for (auto& instr : block.instrs) {
            for (auto& arg : instr.args) {
                int cur = arg;
                while (true) {
                    auto it = replacements.find(cur);
                    if (it == replacements.end()) break;
                    cur = it->second;
                }
                arg = cur;
            }
            if (instr.op == Op::Copy && instr.args.size() == 1 && instr.dest > 0) {
                replacements[instr.dest] = instr.args[0];
            }
        }
    }

    std::unordered_map<int, int> useCount;
    for (const auto& block : func.blocks) {
        for (const auto& instr : block.instrs) {
            for (int arg : instr.args) useCount[arg]++;
        }
    }

    for (auto& block : func.blocks) {
        std::vector<Instr> kept;
        kept.reserve(block.instrs.size());
        for (auto& instr : block.instrs) {
            if (instr.op == Op::Copy && instr.args.size() == 1) {
                if (instr.dest == instr.args[0]) continue;
                auto it = useCount.find(instr.dest);
                if (it == useCount.end() || it->second == 0) continue;
            }
            kept.push_back(std::move(instr));
        }
        block.instrs = std::move(kept);
    }
}

static void replaceWithIntConst(Instr& instr, int32_t value) {
    instr.op = Op::Add;
    instr.args.clear();
    instr.type = intTy();
    instr.imm = value;
    instr.fImm = 0.0f;
}

static void replaceWithFloatConst(Instr& instr, float value) {
    instr.op = Op::FAdd;
    instr.args.clear();
    instr.type = floatTy();
    instr.imm = 0;
    instr.fImm = value;
}

static void replaceWithBranch(Instr& instr, const std::string& target) {
    instr.op = Op::Br;
    instr.args.clear();
    instr.label = target;
    instr.strVal.clear();
    instr.dest = -1;
}

static void pruneUnreachableBlocks(Function& func) {
    if (func.blocks.empty()) return;

    auto labelToIndex = buildLabelToIndex(func);
    auto succs = buildSuccessors(func, labelToIndex);

    std::vector<char> reachable(func.blocks.size(), 0);
    std::vector<int> worklist = {0};
    reachable[0] = 1;

    while (!worklist.empty()) {
        int idx = worklist.back();
        worklist.pop_back();
        for (int succ : succs[idx]) {
            if (!reachable[succ]) {
                reachable[succ] = 1;
                worklist.push_back(succ);
            }
        }
    }

    std::vector<BasicBlock> kept;
    kept.reserve(func.blocks.size());
    for (size_t i = 0; i < func.blocks.size(); ++i) {
        if (reachable[i]) kept.push_back(std::move(func.blocks[i]));
    }
    func.blocks = std::move(kept);
}

static void collapseTrivialBranchOnlyBlocks(Function& func) {
    if (func.blocks.empty()) return;

    auto analysis = analyzeFunctionCFG(func);
    std::unordered_set<std::string> phiReferencedLabels;
    for (const auto& block : func.blocks) {
        for (const auto& instr : block.instrs) {
            if (instr.op != Op::Phi) continue;
            for (const auto& label : instr.phi_labels) phiReferencedLabels.insert(label);
        }
    }

    std::unordered_map<std::string, std::string> redirects;
    for (size_t i = 0; i < func.blocks.size(); ++i) {
        const auto& block = func.blocks[i];
        bool isLoopHeader = false;
        for (int pred : analysis.predecessors[i]) {
            if (pred != static_cast<int>(i) && analysis.dominators[pred].count(static_cast<int>(i))) {
                isLoopHeader = true;
                break;
            }
        }
        bool isLoopLatch = false;
        for (int succ : analysis.successors[i]) {
            if (succ != static_cast<int>(i) && analysis.dominators[i].count(succ)) {
                isLoopLatch = true;
                break;
            }
        }
        if (block.instrs.size() == 1 && block.instrs[0].op == Op::Br &&
            block.label != block.instrs[0].label &&
            !isLoopHeader && !isLoopLatch &&
            phiReferencedLabels.count(block.label) == 0) {
            redirects[block.label] = block.instrs[0].label;
        }
    }

    auto resolveLabel = [&](std::string label) {
        std::unordered_set<std::string> seen;
        while (true) {
            auto it = redirects.find(label);
            if (it == redirects.end()) break;
            if (!seen.insert(label).second) break;
            label = it->second;
        }
        return label;
    };

    for (auto& block : func.blocks) {
        for (auto& instr : block.instrs) {
            if (instr.op == Op::Br) {
                instr.label = resolveLabel(instr.label);
            } else if (instr.op == Op::CondBr) {
                instr.label = resolveLabel(instr.label);
                instr.strVal = resolveLabel(instr.strVal);
            }
        }
    }

    std::vector<BasicBlock> kept;
    kept.reserve(func.blocks.size());
    for (auto& block : func.blocks) {
        auto it = redirects.find(block.label);
        if (it != redirects.end()) continue;
        kept.push_back(std::move(block));
    }
    func.blocks = std::move(kept);
}

static void collapseSelfLoopTrampolineBlocks(Function& func) {
    if (func.blocks.empty()) return;

    auto labelToIndex = buildLabelToIndex(func);
    auto succs = buildSuccessors(func, labelToIndex);
    auto preds = buildPredecessors(succs);

    std::unordered_set<std::string> phiReferencedLabels;
    for (const auto& block : func.blocks) {
        for (const auto& instr : block.instrs) {
            if (instr.op != Op::Phi) continue;
            for (const auto& label : instr.phi_labels) phiReferencedLabels.insert(label);
        }
    }

    std::vector<char> remove(func.blocks.size(), 0);
    for (size_t i = 0; i < func.blocks.size(); ++i) {
        auto& block = func.blocks[i];
        if (block.instrs.size() != 1 || block.instrs[0].op != Op::Br) continue;
        if (preds[i].size() != 1) continue;
        int pred = preds[i][0];
        if (pred < 0 || pred >= static_cast<int>(func.blocks.size())) continue;
        auto& predBlock = func.blocks[pred];
        if (predBlock.instrs.empty()) continue;
        auto& predTail = predBlock.instrs.back();
        if (predTail.op != Op::Br || predTail.label != block.label) continue;
        if (block.instrs[0].label != predBlock.label) continue;
        if (phiReferencedLabels.count(block.label)) continue;

        predTail.label = predBlock.label;
        remove[i] = 1;
    }

    std::vector<BasicBlock> kept;
    kept.reserve(func.blocks.size());
    for (size_t i = 0; i < func.blocks.size(); ++i) {
        if (!remove[i]) kept.push_back(std::move(func.blocks[i]));
    }
    func.blocks = std::move(kept);
}

static void hoistLoopInvariantGlobalAddrs(Function& func) {
    if (func.blocks.empty()) return;

    auto analysis = analyzeFunctionCFG(func);

    auto reachesWithoutHeader = [&](int header, int start, int target) {
        std::vector<char> seen(func.blocks.size(), 0);
        std::vector<int> worklist = {start};
        seen[start] = 1;
        while (!worklist.empty()) {
            int cur = worklist.back();
            worklist.pop_back();
            if (cur == target) return true;
            for (int succ : analysis.successors[cur]) {
                if (succ == header) continue;
                if (!seen[succ]) {
                    seen[succ] = 1;
                    worklist.push_back(succ);
                }
            }
        }
        return false;
    };

    for (size_t header = 0; header < func.blocks.size(); ++header) {
        const auto& preds = analysis.predecessors[header];
        if (preds.size() < 2) continue;

        std::vector<int> latches;
        int preheader = -1;
        for (int pred : preds) {
            if (pred != static_cast<int>(header) &&
                analysis.dominators[pred].count(static_cast<int>(header))) {
                latches.push_back(pred);
            } else {
                if (preheader >= 0) {
                    preheader = -1;
                    break;
                }
                preheader = pred;
            }
        }
        if (preheader < 0 || latches.empty()) continue;

        bool validLatchSet = true;
        for (int latch : latches) {
            if (analysis.successors[latch].size() != 1 ||
                analysis.successors[latch][0] != static_cast<int>(header)) {
                validLatchSet = false;
                break;
            }
        }
        if (!validLatchSet) continue;

        const auto& succs = analysis.successors[header];
        if (succs.size() != 2) continue;

        int bodyEntry = -1;
        for (int succ : succs) {
            bool reachesLatch = false;
            for (int latch : latches) {
                if (reachesWithoutHeader(static_cast<int>(header), succ, latch)) {
                    reachesLatch = true;
                    break;
                }
            }
            if (reachesLatch) {
                if (bodyEntry >= 0) {
                    bodyEntry = -1;
                    break;
                }
                bodyEntry = succ;
            }
        }
        if (bodyEntry < 0) continue;
        if (analysis.predecessors[bodyEntry].size() != 1 ||
            analysis.predecessors[bodyEntry][0] != static_cast<int>(header)) {
            continue;
        }

        std::vector<char> inRegion(func.blocks.size(), 0);
        std::vector<int> regionBlocks;
        {
            std::vector<int> worklist = {bodyEntry};
            inRegion[bodyEntry] = 1;
            while (!worklist.empty()) {
                int cur = worklist.back();
                worklist.pop_back();
                regionBlocks.push_back(cur);
                for (int succ : analysis.successors[cur]) {
                    if (succ == static_cast<int>(header)) continue;
                    bool reachesLatch = false;
                    for (int latch : latches) {
                        if (reachesWithoutHeader(static_cast<int>(header), succ, latch)) {
                            reachesLatch = true;
                            break;
                        }
                    }
                    if (reachesLatch && !inRegion[succ]) {
                        inRegion[succ] = 1;
                        worklist.push_back(succ);
                    }
                }
            }
        }

        std::vector<Instr> hoisted;
        for (int blockIndex : regionBlocks) {
            auto& block = func.blocks[blockIndex];
            std::vector<Instr> kept;
            kept.reserve(block.instrs.size());
            for (auto& instr : block.instrs) {
                if (instr.op == Op::GlobalAddr && instr.dest > 0) {
                    hoisted.push_back(std::move(instr));
                    continue;
                }
                kept.push_back(std::move(instr));
            }
            block.instrs = std::move(kept);
        }

        if (hoisted.empty()) continue;
        auto& preBlock = func.blocks[preheader];
        size_t insertPos = preBlock.instrs.size();
        if (!preBlock.instrs.empty()) {
            Op tail = preBlock.instrs.back().op;
            if (tail == Op::Br || tail == Op::CondBr || tail == Op::Ret)
                insertPos = preBlock.instrs.size() - 1;
        }
        preBlock.instrs.insert(
            preBlock.instrs.begin() + static_cast<std::ptrdiff_t>(insertPos),
            std::make_move_iterator(hoisted.begin()),
            std::make_move_iterator(hoisted.end())
        );
    }
}

struct RegDefInfo {
    const Instr* instr = nullptr;
    int block = -1;
};

static RegDefInfo findRegDef(const Function& func, int reg) {
    for (size_t bi = 0; bi < func.blocks.size(); ++bi) {
        for (const auto& instr : func.blocks[bi].instrs) {
            if (instr.dest == reg) return {&instr, static_cast<int>(bi)};
        }
    }
    return {};
}

static bool narrowConstInt(int64_t value, int32_t& out) {
    if (value < std::numeric_limits<int32_t>::min() ||
        value > std::numeric_limits<int32_t>::max()) {
        return false;
    }
    out = static_cast<int32_t>(value);
    return true;
}

static bool getConstIntImmImpl(
    const Function& func,
    int reg,
    int32_t& value,
    std::unordered_set<int>& active
) {
    if (reg <= 0 || active.count(reg)) return false;
    active.insert(reg);

    auto finish = [&](bool ok, int32_t computed = 0) -> bool {
        active.erase(reg);
        if (ok) value = computed;
        return ok;
    };

    const Instr* def = findRegDef(func, reg).instr;
    if (!def) return finish(false);

    switch (def->op) {
    case Op::Add:
        if (def->args.empty()) return finish(true, def->imm);
        if (def->args.size() == 2) {
            int32_t lhs = 0, rhs = 0, result = 0;
            if (!getConstIntImmImpl(func, def->args[0], lhs, active) ||
                !getConstIntImmImpl(func, def->args[1], rhs, active) ||
                !narrowConstInt(static_cast<int64_t>(lhs) + static_cast<int64_t>(rhs), result)) {
                return finish(false);
            }
            return finish(true, result);
        }
        return finish(false);
    case Op::Copy:
        if (def->args.size() != 1) return finish(false);
        if (!getConstIntImmImpl(func, def->args[0], value, active)) return finish(false);
        return finish(true, value);
    case Op::Sub:
        if (def->args.size() == 1) {
            int32_t operand = 0, result = 0;
            if (!getConstIntImmImpl(func, def->args[0], operand, active) ||
                !narrowConstInt(-static_cast<int64_t>(operand), result)) {
                return finish(false);
            }
            return finish(true, result);
        }
        if (def->args.size() == 2) {
            int32_t lhs = 0, rhs = 0, result = 0;
            if (!getConstIntImmImpl(func, def->args[0], lhs, active) ||
                !getConstIntImmImpl(func, def->args[1], rhs, active) ||
                !narrowConstInt(static_cast<int64_t>(lhs) - static_cast<int64_t>(rhs), result)) {
                return finish(false);
            }
            return finish(true, result);
        }
        return finish(false);
    case Op::Mul:
        if (def->args.size() != 2) return finish(false);
        {
            int32_t lhs = 0, rhs = 0, result = 0;
            if (!getConstIntImmImpl(func, def->args[0], lhs, active) ||
                !getConstIntImmImpl(func, def->args[1], rhs, active) ||
                !narrowConstInt(static_cast<int64_t>(lhs) * static_cast<int64_t>(rhs), result)) {
                return finish(false);
            }
            return finish(true, result);
        }
    case Op::SMul64RemConst:
    case Op::ShiftRemAdd:
        return finish(false);
    case Op::Phi:
        {
            bool sawConstIncoming = false;
            int32_t candidate = 0;
            for (int arg : def->args) {
                if (arg == reg) continue;
                int32_t incomingValue = 0;
                if (!getConstIntImmImpl(func, arg, incomingValue, active)) return finish(false);
                if (!sawConstIncoming) {
                    candidate = incomingValue;
                    sawConstIncoming = true;
                } else if (incomingValue != candidate) {
                    return finish(false);
                }
            }
            if (!sawConstIncoming) return finish(false);
            return finish(true, candidate);
        }
    default:
        return finish(false);
    }
}

static bool getConstIntImm(const Function& func, int reg, int32_t& value) {
    std::unordered_set<int> active;
    return getConstIntImmImpl(func, reg, value, active);
}

static bool positivePowerOfTwo(int32_t value, int& shift) {
    if (value <= 0 || (value & (value - 1)) != 0) return false;
    shift = 0;
    while ((int32_t(1) << shift) != value) ++shift;
    return shift > 0 && shift < 31;
}

static bool scalarAddrHasAtMostOneStore(const Function& func, int addrReg) {
    int stores = 0;
    for (const auto& block : func.blocks) {
        for (const auto& instr : block.instrs) {
            if (instr.op == Op::Store && instr.args.size() == 2 && instr.args[0] == addrReg &&
                !instr.type.isArray()) {
                ++stores;
                if (stores > 1) return false;
            }
        }
    }
    return true;
}

static bool regsAreSameStableScalarValue(const Function& func, int lhs, int rhs) {
    if (lhs == rhs) return true;

    const Instr* lhsDef = findRegDef(func, lhs).instr;
    const Instr* rhsDef = findRegDef(func, rhs).instr;
    if (!lhsDef || !rhsDef) return false;

    if (lhsDef->op == Op::Copy && lhsDef->args.size() == 1)
        return regsAreSameStableScalarValue(func, lhsDef->args[0], rhs);
    if (rhsDef->op == Op::Copy && rhsDef->args.size() == 1)
        return regsAreSameStableScalarValue(func, lhs, rhsDef->args[0]);

    return lhsDef->op == Op::Load && rhsDef->op == Op::Load &&
           lhsDef->args.size() == 1 && rhsDef->args.size() == 1 &&
           lhsDef->args[0] == rhsDef->args[0] &&
           scalarAddrHasAtMostOneStore(func, lhsDef->args[0]);
}

static bool regIsRemByConstFromSameValue(
    const Function& func,
    int reg,
    int32_t expected,
    int expectedSource
) {
    auto def = findRegDef(func, reg).instr;
    if (!def || def->op != Op::SRem || def->args.size() != 2) return false;
    int32_t imm = 0;
    return regsAreSameStableScalarValue(func, def->args[0], expectedSource) &&
           getConstIntImm(func, def->args[1], imm) &&
           imm == expected;
}

static bool combineShiftRemAdds(Function& func) {
    bool changed = false;
    for (auto& block : func.blocks) {
        for (auto& instr : block.instrs) {
            if (instr.op != Op::Add || instr.args.size() != 2 || instr.dest <= 0) continue;

            int shift = 0;
            for (int side = 0; side < 2; ++side) {
                int mulReg = instr.args[side];
                int remReg = instr.args[1 - side];
                auto mul = findRegDef(func, mulReg).instr;
                if (!mul || mul->op != Op::Mul || mul->args.size() != 2) continue;

                int32_t mulConst = 0;
                int valueReg = -1;
                if (getConstIntImm(func, mul->args[1], mulConst)) {
                    valueReg = mul->args[0];
                } else if (getConstIntImm(func, mul->args[0], mulConst)) {
                    valueReg = mul->args[1];
                } else {
                    continue;
                }
                if (!positivePowerOfTwo(mulConst, shift)) continue;
                if (!regIsRemByConstFromSameValue(func, remReg, mulConst, valueReg)) continue;

                instr.op = Op::ShiftRemAdd;
                instr.args = {valueReg};
                instr.imm = shift;
                instr.type = intTy();
                changed = true;
                break;
            }
        }
    }
    return changed;
}

static bool isDeadRemovableScalarOp(Op op) {
    switch (op) {
    case Op::Add:
    case Op::Sub:
    case Op::Mul:
    case Op::SDiv:
    case Op::SRem:
    case Op::SMul64RemConst:
    case Op::ShiftRemAdd:
    case Op::And:
    case Op::Or:
    case Op::Xor:
    case Op::Not:
    case Op::Copy:
    case Op::IEq:
    case Op::INe:
    case Op::ILt:
    case Op::ILe:
    case Op::IGt:
    case Op::IGe:
    case Op::FAdd:
    case Op::FSub:
    case Op::FMul:
    case Op::FDiv:
    case Op::FEq:
    case Op::FNe:
    case Op::FLt:
    case Op::FLe:
    case Op::FGt:
    case Op::FGe:
    case Op::SIToFP:
    case Op::FPToSI:
        return true;
    default:
        return false;
    }
}

static bool isBlockLocalCSEScalarOp(Op op) {
    switch (op) {
    case Op::Add:
    case Op::Sub:
    case Op::Mul:
    case Op::SDiv:
    case Op::SRem:
    case Op::SMul64RemConst:
    case Op::ShiftRemAdd:
    case Op::And:
    case Op::Or:
    case Op::Xor:
    case Op::Not:
    case Op::IEq:
    case Op::INe:
    case Op::ILt:
    case Op::ILe:
    case Op::IGt:
    case Op::IGe:
    case Op::SIToFP:
    case Op::FPToSI:
        return true;
    default:
        return false;
    }
}

static bool isCommutativeIntegerScalarOp(Op op) {
    switch (op) {
    case Op::Add:
    case Op::Mul:
    case Op::And:
    case Op::Or:
    case Op::Xor:
    case Op::IEq:
    case Op::INe:
        return true;
    default:
        return false;
    }
}

static int resolveLocalReplacement(const std::unordered_map<int, int>& replacements, int reg) {
    std::unordered_set<int> seen;
    int cur = reg;
    while (true) {
        auto it = replacements.find(cur);
        if (it == replacements.end()) return cur;
        if (!seen.insert(cur).second) return cur;
        cur = it->second;
    }
}

static void replaceWithCopy(Instr& instr, int sourceReg) {
    instr.op = Op::Copy;
    instr.args = {sourceReg};
    instr.imm = 0;
    instr.fImm = 0.0f;
    instr.label.clear();
    instr.strVal.clear();
    instr.funcName.clear();
    instr.phi_labels.clear();
}

static bool isBlockLocalMemoryBarrier(const Instr& instr) {
    switch (instr.op) {
    case Op::Store:
    case Op::MemZero:
    case Op::MemSet:
    case Op::Call:
    case Op::SysYCall:
        return true;
    default:
        return false;
    }
}

static std::string scalarExprKey(const Instr& instr) {
    std::vector<int> args = instr.args;
    if (args.size() == 2 && isCommutativeIntegerScalarOp(instr.op) && args[1] < args[0]) {
        std::swap(args[0], args[1]);
    }

    std::string key = std::to_string(static_cast<int>(instr.op));
    key += "|t:";
    key += std::to_string(static_cast<int>(instr.type.prim));
    key += ":";
    key += std::to_string(instr.type.dims.size());
    for (int dim : instr.type.dims) {
        key += ":";
        key += std::to_string(dim);
    }
    key += "|i:";
    key += std::to_string(instr.imm);
    key += "|a:";
    for (int arg : args) {
        key += std::to_string(arg);
        key += ",";
    }
    return key;
}

static bool simplifyBlockLocalScalarComputations(Function& func) {
    bool changed = false;

    for (auto& block : func.blocks) {
        std::unordered_map<int, int> replacements;
        std::unordered_map<int, int32_t> intConsts;
        std::unordered_map<std::string, int> availableExprs;
        std::unordered_map<int, int> lastStoredScalarValueByAddr;

        auto constIntForReg = [&](int reg, int32_t& value) -> bool {
            int resolved = resolveLocalReplacement(replacements, reg);
            auto local = intConsts.find(resolved);
            if (local != intConsts.end()) {
                value = local->second;
                return true;
            }
            return false;
        };

        for (auto& instr : block.instrs) {
            for (auto& arg : instr.args) {
                arg = resolveLocalReplacement(replacements, arg);
            }

            if (instr.dest > 0) {
                intConsts.erase(instr.dest);
                replacements.erase(instr.dest);
            }

            if (instr.op == Op::Store) {
                lastStoredScalarValueByAddr.clear();
                if (instr.args.size() == 2 && instr.type.prim == PrimType::Int && !instr.type.isArray()) {
                    lastStoredScalarValueByAddr[instr.args[0]] = instr.args[1];
                }
                availableExprs.clear();
                continue;
            }

            if (instr.op == Op::Load && instr.dest > 0 && instr.args.size() == 1 &&
                instr.type.prim == PrimType::Int && !instr.type.isArray()) {
                auto stored = lastStoredScalarValueByAddr.find(instr.args[0]);
                if (stored != lastStoredScalarValueByAddr.end()) {
                    int replacementReg = resolveLocalReplacement(replacements, stored->second);
                    replacements[instr.dest] = replacementReg;
                    replaceWithCopy(instr, replacementReg);
                    changed = true;
                    continue;
                }
            }

            if (instr.op != Op::Load && isBlockLocalMemoryBarrier(instr)) {
                lastStoredScalarValueByAddr.clear();
                availableExprs.clear();
            }

            if (instr.op == Op::Add && instr.args.empty()) {
                if (instr.dest > 0) intConsts[instr.dest] = instr.imm;
                continue;
            }

            if (instr.dest <= 0 || instr.type.prim != PrimType::Int || instr.type.isArray()) {
                continue;
            }

            int replacementReg = -1;
            int32_t lhsImm = 0;
            int32_t rhsImm = 0;
            bool hasLhsImm = instr.args.size() >= 1 && constIntForReg(instr.args[0], lhsImm);
            bool hasRhsImm = instr.args.size() >= 2 && constIntForReg(instr.args[1], rhsImm);

            if (instr.args.size() == 2) {
                if (instr.op == Op::Add) {
                    if (hasLhsImm && lhsImm == 0) replacementReg = instr.args[1];
                    else if (hasRhsImm && rhsImm == 0) replacementReg = instr.args[0];
                } else if (instr.op == Op::Sub) {
                    if (hasRhsImm && rhsImm == 0) replacementReg = instr.args[0];
                    else if (instr.args[0] == instr.args[1]) {
                        replaceWithIntConst(instr, 0);
                        intConsts[instr.dest] = 0;
                        changed = true;
                        continue;
                    }
                } else if (instr.op == Op::Mul) {
                    if (hasLhsImm && lhsImm == 1) replacementReg = instr.args[1];
                    else if (hasRhsImm && rhsImm == 1) replacementReg = instr.args[0];
                    else if ((hasLhsImm && lhsImm == 0) || (hasRhsImm && rhsImm == 0)) {
                        replaceWithIntConst(instr, 0);
                        intConsts[instr.dest] = 0;
                        changed = true;
                        continue;
                    }
                } else if (instr.op == Op::SDiv) {
                    if (hasRhsImm && rhsImm == 1) replacementReg = instr.args[0];
                } else if (instr.op == Op::SRem) {
                    if (hasRhsImm && rhsImm == 1) {
                        replaceWithIntConst(instr, 0);
                        intConsts[instr.dest] = 0;
                        changed = true;
                        continue;
                    }
                } else if (instr.op == Op::And) {
                    if ((hasLhsImm && lhsImm == 0) || (hasRhsImm && rhsImm == 0)) {
                        replaceWithIntConst(instr, 0);
                        intConsts[instr.dest] = 0;
                        changed = true;
                        continue;
                    } else if (instr.args[0] == instr.args[1]) {
                        replacementReg = instr.args[0];
                    }
                } else if (instr.op == Op::Or || instr.op == Op::Xor) {
                    if (hasLhsImm && lhsImm == 0) replacementReg = instr.args[1];
                    else if (hasRhsImm && rhsImm == 0) replacementReg = instr.args[0];
                    else if (instr.args[0] == instr.args[1]) {
                        if (instr.op == Op::Or) {
                            replacementReg = instr.args[0];
                        } else {
                            replaceWithIntConst(instr, 0);
                            intConsts[instr.dest] = 0;
                            changed = true;
                            continue;
                        }
                    }
                }
            }

            if (replacementReg > 0) {
                replacementReg = resolveLocalReplacement(replacements, replacementReg);
                replacements[instr.dest] = replacementReg;
                replaceWithCopy(instr, replacementReg);
                changed = true;
                continue;
            }

            if (isBlockLocalCSEScalarOp(instr.op) && !instr.args.empty()) {
                std::string key = scalarExprKey(instr);
                auto it = availableExprs.find(key);
                if (it != availableExprs.end()) {
                    replacements[instr.dest] = it->second;
                    replaceWithCopy(instr, it->second);
                    changed = true;
                    continue;
                }
                availableExprs.emplace(std::move(key), instr.dest);
            }
        }
    }

    return changed;
}

static bool splitBlockLocalRmwGepAddresses(Function& func) {
    bool changed = false;
    int nextReg = nextVirtualReg(func);

    struct GepDefForLocalization {
        Instr instr;
        int blockIdx = -1;
        int useCount = 0;
        bool allUsesAreLocalMemory = true;
    };

    std::unordered_map<int, GepDefForLocalization> gepDefs;
    for (size_t blockIdx = 0; blockIdx < func.blocks.size(); ++blockIdx) {
        const auto& block = func.blocks[blockIdx];
        for (const auto& instr : block.instrs) {
            if (instr.op == Op::GEP && instr.dest > 0 && instr.args.size() == 2) {
                gepDefs[instr.dest] = {instr, static_cast<int>(blockIdx), 0, true};
            }
        }
    }
    if (gepDefs.empty()) return false;

    for (size_t blockIdx = 0; blockIdx < func.blocks.size(); ++blockIdx) {
        const auto& block = func.blocks[blockIdx];
        for (const auto& instr : block.instrs) {
            for (size_t argIdx = 0; argIdx < instr.args.size(); ++argIdx) {
                auto it = gepDefs.find(instr.args[argIdx]);
                if (it == gepDefs.end()) continue;

                auto& def = it->second;
                def.useCount++;
                bool localMemoryAddressUse =
                    def.blockIdx == static_cast<int>(blockIdx) &&
                    argIdx == 0 &&
                    !instr.type.isArray() &&
                    (instr.op == Op::Load || instr.op == Op::Store);
                if (!localMemoryAddressUse) {
                    def.allUsesAreLocalMemory = false;
                }
            }
        }
    }

    std::unordered_set<int> localizableGeps;
    for (const auto& [reg, def] : gepDefs) {
        if (def.useCount >= 2 && def.allUsesAreLocalMemory) {
            localizableGeps.insert(reg);
        }
    }
    if (localizableGeps.empty()) return false;

    for (auto& block : func.blocks) {
        std::vector<Instr> rewritten;
        rewritten.reserve(block.instrs.size());

        for (auto instr : block.instrs) {
            if (instr.op == Op::GEP && localizableGeps.count(instr.dest)) {
                changed = true;
                continue;
            }

            if ((instr.op == Op::Load || instr.op == Op::Store) && !instr.args.empty() &&
                localizableGeps.count(instr.args[0])) {
                Instr clone = gepDefs[instr.args[0]].instr;
                clone.dest = nextReg++;
                instr.args[0] = clone.dest;
                rewritten.push_back(std::move(clone));
                changed = true;
            }

            rewritten.push_back(std::move(instr));
        }

        block.instrs = std::move(rewritten);
    }

    return changed;
}

static bool eliminateDeadScalarComputations(Function& func) {
    bool changedAny = false;
    bool changed = true;
    while (changed) {
        changed = false;
        std::unordered_map<int, int> useCount;
        for (const auto& block : func.blocks) {
            for (const auto& instr : block.instrs) {
                for (int arg : instr.args) useCount[arg]++;
            }
        }

        for (auto& block : func.blocks) {
            std::vector<Instr> kept;
            kept.reserve(block.instrs.size());
            for (auto& instr : block.instrs) {
                if (instr.dest > 0 && isDeadRemovableScalarOp(instr.op) &&
                    useCount.find(instr.dest) == useCount.end()) {
                    changed = true;
                    changedAny = true;
                    continue;
                }
                kept.push_back(std::move(instr));
            }
            block.instrs = std::move(kept);
        }
    }
    return changedAny;
}

struct StateStepModLoopMatch {
    std::string stateName;
    std::string condLabel;
    std::string bodyLabel;
    std::string exitLabel;
    int32_t count = 0;
    int32_t step = 0;
    int32_t mod = 0;
};

static const BasicBlock* findBlockByLabel(const Function& func, const std::string& label);
static bool blockEndsWithBrTo(const BasicBlock& block, const std::string& label);
static int computeMaxRegister(const Function& func);

static bool regIsGlobalAddrName(const Function& func, int reg, std::string& name) {
    const Instr* def = findRegDef(func, reg).instr;
    if (!def) return false;
    if (def->op == Op::GlobalAddr) {
        name = def->strVal;
        return !name.empty();
    }
    if (def->op == Op::Copy && def->args.size() == 1)
        return regIsGlobalAddrName(func, def->args[0], name);
    return false;
}

static bool regIsGlobalAddrNamed(const Function& func, int reg, const std::string& expected) {
    std::string name;
    return regIsGlobalAddrName(func, reg, name) && name == expected;
}

static bool loadSourceAddr(const Function& func, int reg, int& addrReg) {
    const Instr* def = findRegDef(func, reg).instr;
    if (!def || def->op != Op::Load || def->args.size() != 1) return false;
    addrReg = def->args[0];
    return true;
}

static bool regIsLoadFromAddrLocal(const Function& func, int reg, int addrReg) {
    int actual = -1;
    return loadSourceAddr(func, reg, actual) && actual == addrReg;
}

static bool regIsLoadFromGlobalNamed(const Function& func, int reg, const std::string& name) {
    int addrReg = -1;
    return loadSourceAddr(func, reg, addrReg) && regIsGlobalAddrNamed(func, addrReg, name);
}

static bool regIsRemLoadGlobalConst(
    const Function& func,
    int reg,
    std::string& stateName,
    int32_t& divisor
) {
    const Instr* def = findRegDef(func, reg).instr;
    if (!def || def->op != Op::SRem || def->args.size() != 2) return false;
    if (!getConstIntImm(func, def->args[1], divisor) || divisor <= 1) return false;
    int addrReg = -1;
    if (!loadSourceAddr(func, def->args[0], addrReg)) return false;
    return regIsGlobalAddrName(func, addrReg, stateName);
}

static bool regIsRemLoadGlobalConstNamed(
    const Function& func,
    int reg,
    const std::string& stateName,
    int32_t expectedDivisor
) {
    std::string actualName;
    int32_t actualDivisor = 0;
    return regIsRemLoadGlobalConst(func, reg, actualName, actualDivisor) &&
           actualName == stateName &&
           actualDivisor == expectedDivisor;
}

static bool regIsAddLoadGlobalConst(
    const Function& func,
    int reg,
    const std::string& stateName,
    int32_t& step
) {
    const Instr* def = findRegDef(func, reg).instr;
    if (!def || def->op != Op::Add || def->args.size() != 2) return false;

    int32_t imm = 0;
    if (regIsLoadFromGlobalNamed(func, def->args[0], stateName) &&
        getConstIntImm(func, def->args[1], imm) && imm > 0) {
        step = imm;
        return true;
    }
    if (regIsLoadFromGlobalNamed(func, def->args[1], stateName) &&
        getConstIntImm(func, def->args[0], imm) && imm > 0) {
        step = imm;
        return true;
    }
    return false;
}

static bool regIsAddLoadAddrConst(
    const Function& func,
    int reg,
    int addrReg,
    int32_t expected
) {
    const Instr* def = findRegDef(func, reg).instr;
    if (!def || def->op != Op::Add || def->args.size() != 2) return false;
    int32_t imm = 0;
    return (regIsLoadFromAddrLocal(func, def->args[0], addrReg) &&
            getConstIntImm(func, def->args[1], imm) && imm == expected) ||
           (regIsLoadFromAddrLocal(func, def->args[1], addrReg) &&
            getConstIntImm(func, def->args[0], imm) && imm == expected);
}

static bool regIsAddRegConst(
    const Function& func,
    int reg,
    int sourceReg,
    int32_t expected
) {
    const Instr* def = findRegDef(func, reg).instr;
    if (!def || def->op != Op::Add || def->args.size() != 2) return false;
    int32_t imm = 0;
    return (def->args[0] == sourceReg && getConstIntImm(func, def->args[1], imm) && imm == expected) ||
           (def->args[1] == sourceReg && getConstIntImm(func, def->args[0], imm) && imm == expected);
}

static bool regIsPhiZeroAndIncrement(
    const Function& func,
    int reg,
    int& incrementReg
) {
    const Instr* def = findRegDef(func, reg).instr;
    if (!def || def->op != Op::Phi || def->args.size() != 2) return false;

    bool sawZero = false;
    incrementReg = -1;
    for (int arg : def->args) {
        int32_t value = 0;
        if (getConstIntImm(func, arg, value) && value == 0) {
            sawZero = true;
            continue;
        }
        if (regIsAddRegConst(func, arg, reg, 1)) {
            if (incrementReg >= 0) return false;
            incrementReg = arg;
            continue;
        }
        return false;
    }
    return sawZero && incrementReg > 0;
}

static bool matchStateStepCond(
    const Function& func,
    int condReg,
    int tripAddr,
    int& indexAddr
) {
    const Instr* cmp = findRegDef(func, condReg).instr;
    if (!cmp || cmp->args.size() != 2) return false;

    int lhsAddr = -1;
    int rhsAddr = -1;
    if (cmp->op == Op::ILt &&
        loadSourceAddr(func, cmp->args[0], lhsAddr) &&
        loadSourceAddr(func, cmp->args[1], rhsAddr) &&
        rhsAddr == tripAddr) {
        indexAddr = lhsAddr;
        return true;
    }
    if (cmp->op == Op::IGt &&
        loadSourceAddr(func, cmp->args[0], lhsAddr) &&
        loadSourceAddr(func, cmp->args[1], rhsAddr) &&
        lhsAddr == tripAddr) {
        indexAddr = rhsAddr;
        return true;
    }
    return false;
}

static bool matchStateStepCondSSA(
    const Function& func,
    int condReg,
    int& tripReg,
    int& indexPhiReg,
    int& incrementReg
) {
    const Instr* cmp = findRegDef(func, condReg).instr;
    if (!cmp || cmp->args.size() != 2) return false;

    auto matchCandidate = [&](int indexReg, int tripCandidate) {
        int inc = -1;
        if (!regIsPhiZeroAndIncrement(func, indexReg, inc)) return false;
        indexPhiReg = indexReg;
        incrementReg = inc;
        tripReg = tripCandidate;
        return true;
    };

    if (cmp->op == Op::ILt && matchCandidate(cmp->args[0], cmp->args[1])) return true;
    if (cmp->op == Op::IGt && matchCandidate(cmp->args[1], cmp->args[0])) return true;
    return false;
}

static bool blockStoresConstToAddr(
    const Function& func,
    const BasicBlock& block,
    int addrReg,
    int32_t expected
) {
    for (const auto& instr : block.instrs) {
        int32_t value = 0;
        if (instr.op == Op::Store && instr.args.size() == 2 && instr.args[0] == addrReg &&
            getConstIntImm(func, instr.args[1], value) && value == expected) {
            return true;
        }
    }
    return false;
}

static bool matchStateStepBody(
    const Function& func,
    const BasicBlock& body,
    const std::string& stateName,
    int indexAddr,
    const std::string& condLabel,
    int32_t& step,
    int32_t& mod
) {
    if (!blockEndsWithBrTo(body, condLabel)) return false;

    int addStore = -1;
    int remStore = -1;
    int indexStore = -1;
    for (size_t i = 0; i < body.instrs.size(); ++i) {
        const Instr& instr = body.instrs[i];
        if (instr.op == Op::Call || instr.op == Op::SysYCall) return false;
        if (instr.op != Op::Store || instr.args.size() != 2) continue;

        if (regIsGlobalAddrNamed(func, instr.args[0], stateName)) {
            int32_t candidateStep = 0;
            if (regIsAddLoadGlobalConst(func, instr.args[1], stateName, candidateStep)) {
                if (addStore >= 0) return false;
                addStore = static_cast<int>(i);
                step = candidateStep;
                continue;
            }

            std::string remStateName;
            int32_t candidateMod = 0;
            if (regIsRemLoadGlobalConst(func, instr.args[1], remStateName, candidateMod) &&
                remStateName == stateName &&
                (mod <= 1 || mod == candidateMod)) {
                mod = candidateMod;
                if (remStore >= 0) return false;
                remStore = static_cast<int>(i);
                continue;
            }
        }

        if (instr.args[0] == indexAddr && regIsAddLoadAddrConst(func, instr.args[1], indexAddr, 1)) {
            if (indexStore >= 0) return false;
            indexStore = static_cast<int>(i);
        }
    }

    return addStore >= 0 && remStore > addStore && indexStore > remStore &&
           step > 0 && mod > 1;
}

static bool matchStateStepBodySSA(
    const Function& func,
    const BasicBlock& body,
    const std::string& stateName,
    int incrementReg,
    const std::string& condLabel,
    int32_t& step,
    int32_t& mod
) {
    if (!blockEndsWithBrTo(body, condLabel)) return false;

    int addStore = -1;
    int remStore = -1;
    int incrementIndex = -1;
    for (size_t i = 0; i < body.instrs.size(); ++i) {
        const Instr& instr = body.instrs[i];
        if (instr.op == Op::Call || instr.op == Op::SysYCall) return false;
        if (instr.dest == incrementReg) incrementIndex = static_cast<int>(i);
        if (instr.op != Op::Store || instr.args.size() != 2) continue;

        if (!regIsGlobalAddrNamed(func, instr.args[0], stateName)) continue;
        int32_t candidateStep = 0;
        if (regIsAddLoadGlobalConst(func, instr.args[1], stateName, candidateStep)) {
            if (addStore >= 0) return false;
            addStore = static_cast<int>(i);
            step = candidateStep;
            continue;
        }

        std::string remStateName;
        int32_t candidateMod = 0;
        if (regIsRemLoadGlobalConst(func, instr.args[1], remStateName, candidateMod) &&
            remStateName == stateName &&
            (mod <= 1 || mod == candidateMod)) {
            if (remStore >= 0) return false;
            mod = candidateMod;
            remStore = static_cast<int>(i);
        }
    }

    return addStore >= 0 && remStore > addStore && incrementIndex > remStore &&
           step > 0 && mod > 1;
}

static bool matchStateStepExit(
    const Function& func,
    const BasicBlock& exit,
    const std::string& stateName,
    int32_t mod
) {
    if (exit.instrs.empty()) return false;
    const Instr& tail = exit.instrs.back();
    if (tail.op != Op::Ret || tail.args.size() != 1 ||
        !regIsLoadFromGlobalNamed(func, tail.args[0], stateName)) {
        return false;
    }

    for (const auto& instr : exit.instrs) {
        if (instr.op == Op::Call || instr.op == Op::SysYCall) return false;
        if (instr.op == Op::Store && instr.args.size() == 2 &&
            regIsGlobalAddrNamed(func, instr.args[0], stateName) &&
            regIsRemLoadGlobalConstNamed(func, instr.args[1], stateName, mod)) {
            return true;
        }
    }
    return false;
}

static bool matchStateStepModLoop(const Function& func, StateStepModLoopMatch& match) {
    if (func.retType.prim != PrimType::Int || func.retType.isArray()) return false;
    if (!func.paramRegs.empty() || func.blocks.empty()) return false;

    const BasicBlock& entry = func.blocks.front();
    if (entry.instrs.empty() || entry.instrs.back().op != Op::Br) return false;
    match.condLabel = entry.instrs.back().label;

    const BasicBlock* cond = findBlockByLabel(func, match.condLabel);
    if (!cond || cond->instrs.empty()) return false;
    const Instr& condTail = cond->instrs.back();
    if (condTail.op != Op::CondBr || condTail.args.size() != 1) return false;
    match.bodyLabel = condTail.label;
    match.exitLabel = condTail.strVal;

    const BasicBlock* body = findBlockByLabel(func, match.bodyLabel);
    const BasicBlock* exit = findBlockByLabel(func, match.exitLabel);
    if (!body || !exit) return false;

    int tripReg = -1;
    int indexPhiReg = -1;
    int incrementReg = -1;
    if (matchStateStepCondSSA(func, condTail.args[0], tripReg, indexPhiReg, incrementReg)) {
        std::string stateName;
        int32_t count = 0;
        if (!regIsRemLoadGlobalConst(func, tripReg, stateName, count)) return false;

        int32_t step = 0;
        int32_t mod = 0;
        if (!matchStateStepBodySSA(func, *body, stateName, incrementReg, match.condLabel, step, mod)) {
            return false;
        }
        if (!matchStateStepExit(func, *exit, stateName, mod)) return false;

        int64_t worstClosedForm = static_cast<int64_t>(mod - 1) +
                                  static_cast<int64_t>(step) * static_cast<int64_t>(count - 1);
        if (count <= 1 || step <= 0 || mod <= 1 ||
            worstClosedForm > std::numeric_limits<int32_t>::max()) {
            return false;
        }

        match.stateName = stateName;
        match.count = count;
        match.step = step;
        match.mod = mod;
        return true;
    }

    for (const auto& instr : entry.instrs) {
        if (instr.op != Op::Store || instr.args.size() != 2) continue;

        std::string stateName;
        int32_t count = 0;
        if (!regIsRemLoadGlobalConst(func, instr.args[1], stateName, count)) continue;

        int indexAddr = -1;
        if (!matchStateStepCond(func, condTail.args[0], instr.args[0], indexAddr)) continue;
        if (!blockStoresConstToAddr(func, entry, indexAddr, 0)) continue;

        int32_t step = 0;
        int32_t mod = 0;
        if (!matchStateStepBody(func, *body, stateName, indexAddr, match.condLabel, step, mod)) continue;
        if (!matchStateStepExit(func, *exit, stateName, mod)) continue;

        int64_t worstClosedForm = static_cast<int64_t>(mod - 1) +
                                  static_cast<int64_t>(step) * static_cast<int64_t>(count - 1);
        if (count <= 1 || step <= 0 || mod <= 1 ||
            worstClosedForm > std::numeric_limits<int32_t>::max()) {
            continue;
        }

        match.stateName = stateName;
        match.count = count;
        match.step = step;
        match.mod = mod;
        return true;
    }

    return false;
}

static void rewriteStateStepModLoop(Function& func, const StateStepModLoopMatch& match) {
    int nextReg = computeMaxRegister(func) + 1;
    int stateAddr = nextReg++;
    int stateValue = nextReg++;
    int zero = nextReg++;
    int nonNegative = nextReg++;
    int modForGuard = nextReg++;
    int belowMod = nextReg++;
    int countConst = nextReg++;
    int trip = nextReg++;
    int stepConst = nextReg++;
    int delta = nextReg++;
    int sum = nextReg++;
    int modConst = nextReg++;
    int result = nextReg++;
    int storeAddr = nextReg++;

    const std::string originalEntryLabel = func.blocks.empty() ? "entry" : func.blocks.front().label;
    const std::string guardLabel = originalEntryLabel + ".statestepguard";
    const std::string upperLabel = originalEntryLabel + ".statestepguard.upper";
    const std::string fastLabel = originalEntryLabel + ".statestepfast";

    BasicBlock guard;
    guard.label = guardLabel;

    Instr addr;
    addr.op = Op::GlobalAddr;
    addr.dest = stateAddr;
    addr.strVal = match.stateName;
    guard.instrs.push_back(std::move(addr));

    Instr loadState;
    loadState.op = Op::Load;
    loadState.dest = stateValue;
    loadState.args = {stateAddr};
    loadState.type = intTy();
    guard.instrs.push_back(std::move(loadState));

    Instr zeroConst;
    zeroConst.op = Op::Add;
    zeroConst.dest = zero;
    zeroConst.imm = 0;
    zeroConst.type = intTy();
    guard.instrs.push_back(std::move(zeroConst));

    Instr checkNonNegative;
    checkNonNegative.op = Op::IGe;
    checkNonNegative.dest = nonNegative;
    checkNonNegative.args = {stateValue, zero};
    checkNonNegative.type = intTy();
    guard.instrs.push_back(std::move(checkNonNegative));

    Instr branchNonNegative;
    branchNonNegative.op = Op::CondBr;
    branchNonNegative.args = {nonNegative};
    branchNonNegative.label = upperLabel;
    branchNonNegative.strVal = originalEntryLabel;
    branchNonNegative.type = intTy();
    guard.instrs.push_back(std::move(branchNonNegative));

    BasicBlock upper;
    upper.label = upperLabel;

    Instr modGuardConst;
    modGuardConst.op = Op::Add;
    modGuardConst.dest = modForGuard;
    modGuardConst.imm = match.mod;
    modGuardConst.type = intTy();
    upper.instrs.push_back(std::move(modGuardConst));

    Instr checkBelowMod;
    checkBelowMod.op = Op::ILt;
    checkBelowMod.dest = belowMod;
    checkBelowMod.args = {stateValue, modForGuard};
    checkBelowMod.type = intTy();
    upper.instrs.push_back(std::move(checkBelowMod));

    Instr branchBelowMod;
    branchBelowMod.op = Op::CondBr;
    branchBelowMod.args = {belowMod};
    branchBelowMod.label = fastLabel;
    branchBelowMod.strVal = originalEntryLabel;
    branchBelowMod.type = intTy();
    upper.instrs.push_back(std::move(branchBelowMod));

    BasicBlock fast;
    fast.label = fastLabel;

    Instr count;
    count.op = Op::Add;
    count.dest = countConst;
    count.imm = match.count;
    count.type = intTy();
    fast.instrs.push_back(std::move(count));

    Instr tripRem;
    tripRem.op = Op::SRem;
    tripRem.dest = trip;
    tripRem.args = {stateValue, countConst};
    tripRem.type = intTy();
    fast.instrs.push_back(std::move(tripRem));

    Instr step;
    step.op = Op::Add;
    step.dest = stepConst;
    step.imm = match.step;
    step.type = intTy();
    fast.instrs.push_back(std::move(step));

    Instr mul;
    mul.op = Op::Mul;
    mul.dest = delta;
    mul.args = {trip, stepConst};
    mul.type = intTy();
    fast.instrs.push_back(std::move(mul));

    Instr add;
    add.op = Op::Add;
    add.dest = sum;
    add.args = {stateValue, delta};
    add.type = intTy();
    fast.instrs.push_back(std::move(add));

    Instr mod;
    mod.op = Op::Add;
    mod.dest = modConst;
    mod.imm = match.mod;
    mod.type = intTy();
    fast.instrs.push_back(std::move(mod));

    Instr rem;
    rem.op = Op::SRem;
    rem.dest = result;
    rem.args = {sum, modConst};
    rem.type = intTy();
    fast.instrs.push_back(std::move(rem));

    Instr fastAddr;
    fastAddr.op = Op::GlobalAddr;
    fastAddr.dest = storeAddr;
    fastAddr.strVal = match.stateName;
    fast.instrs.push_back(std::move(fastAddr));

    Instr store;
    store.op = Op::Store;
    store.args = {storeAddr, result};
    store.type = intTy();
    fast.instrs.push_back(std::move(store));

    Instr ret;
    ret.op = Op::Ret;
    ret.args = {result};
    fast.instrs.push_back(std::move(ret));

    std::vector<BasicBlock> rewritten;
    rewritten.push_back(std::move(guard));
    rewritten.push_back(std::move(upper));
    rewritten.push_back(std::move(fast));
    for (auto& block : func.blocks) rewritten.push_back(std::move(block));
    func.blocks = std::move(rewritten);
}

static void rewriteStateStepModLoops(hir::Module& module) {
    for (auto& func : module.funcs) {
        StateStepModLoopMatch match;
        if (matchStateStepModLoop(func, match)) {
            rewriteStateStepModLoop(func, match);
        }
    }
}

enum class HeaderIntCompareKind {
    Eq,
    Ne,
    Lt,
    Le,
    Gt,
    Ge,
};

static bool mapHeaderIntCompareKind(Op op, HeaderIntCompareKind& out) {
    switch (op) {
    case Op::IEq: out = HeaderIntCompareKind::Eq; return true;
    case Op::INe: out = HeaderIntCompareKind::Ne; return true;
    case Op::ILt: out = HeaderIntCompareKind::Lt; return true;
    case Op::ILe: out = HeaderIntCompareKind::Le; return true;
    case Op::IGt: out = HeaderIntCompareKind::Gt; return true;
    case Op::IGe: out = HeaderIntCompareKind::Ge; return true;
    default: return false;
    }
}

static HeaderIntCompareKind swapHeaderIntCompareKind(HeaderIntCompareKind kind) {
    switch (kind) {
    case HeaderIntCompareKind::Eq: return HeaderIntCompareKind::Eq;
    case HeaderIntCompareKind::Ne: return HeaderIntCompareKind::Ne;
    case HeaderIntCompareKind::Lt: return HeaderIntCompareKind::Gt;
    case HeaderIntCompareKind::Le: return HeaderIntCompareKind::Ge;
    case HeaderIntCompareKind::Gt: return HeaderIntCompareKind::Lt;
    case HeaderIntCompareKind::Ge: return HeaderIntCompareKind::Le;
    }
    return HeaderIntCompareKind::Eq;
}

static HeaderIntCompareKind negateHeaderIntCompareKind(HeaderIntCompareKind kind) {
    switch (kind) {
    case HeaderIntCompareKind::Eq: return HeaderIntCompareKind::Ne;
    case HeaderIntCompareKind::Ne: return HeaderIntCompareKind::Eq;
    case HeaderIntCompareKind::Lt: return HeaderIntCompareKind::Ge;
    case HeaderIntCompareKind::Le: return HeaderIntCompareKind::Gt;
    case HeaderIntCompareKind::Gt: return HeaderIntCompareKind::Le;
    case HeaderIntCompareKind::Ge: return HeaderIntCompareKind::Lt;
    }
    return HeaderIntCompareKind::Eq;
}

struct HeaderIntCompareMatch {
    HeaderIntCompareKind kind = HeaderIntCompareKind::Eq;
    int lhsReg = -1;
    int rhsReg = -1;
    bool condTrueInvertsCompare = false;
};

static bool extractHeaderIntCompare(
    const Function& func,
    size_t headerIdx,
    int reg,
    HeaderIntCompareMatch& out
) {
    RegDefInfo info = findRegDef(func, reg);
    if (!info.instr || info.block != static_cast<int>(headerIdx)) return false;
    const Instr& instr = *info.instr;
    if (instr.args.size() != 2) return false;

    if (instr.op == Op::IEq || instr.op == Op::INe) {
        int32_t lhsImm = 0;
        int32_t rhsImm = 0;
        bool lhsZero = getConstIntImm(func, instr.args[0], lhsImm) && lhsImm == 0;
        bool rhsZero = getConstIntImm(func, instr.args[1], rhsImm) && rhsImm == 0;
        if (lhsZero != rhsZero) {
            int innerReg = lhsZero ? instr.args[1] : instr.args[0];
            HeaderIntCompareMatch inner;
            if (extractHeaderIntCompare(func, headerIdx, innerReg, inner)) {
                out = inner;
                if (instr.op == Op::IEq) out.condTrueInvertsCompare = !out.condTrueInvertsCompare;
                return true;
            }
        }
    }

    if (!mapHeaderIntCompareKind(instr.op, out.kind)) return false;
    out.lhsReg = instr.args[0];
    out.rhsReg = instr.args[1];
    out.condTrueInvertsCompare = false;
    return true;
}

struct ForwardLoopGuardMatch {
    const Instr* indexPhi = nullptr;
    size_t phiPos = 0;
    int initIndexReg = -1;
    int nextIndexReg = -1;
    std::string preheaderLabel;
    std::string bodyLabel;
    std::string exitLabel;
    int bodyIdx = -1;
    int exitIdx = -1;
    int32_t exclusiveUpperBound = 0;
};

struct DynamicForwardLoopGuardMatch {
    const Instr* indexPhi = nullptr;
    size_t phiPos = 0;
    int initIndexReg = -1;
    int nextIndexReg = -1;
    int boundReg = -1;
    std::string preheaderLabel;
    std::string bodyLabel;
    std::string exitLabel;
    int bodyIdx = -1;
    int exitIdx = -1;
};

struct LinearGepCandidate {
    int baseReg = -1;
    int gepReg = -1;
    int parentGepReg = -1;
    int offsetReg = -1;
    int invariantIndexReg = -1;
    bool isLayered = false;
};

static bool matchForwardLoopGuard(
    const Function& func,
    size_t headerIdx,
    const std::unordered_map<std::string, int>& labelToIndex,
    ForwardLoopGuardMatch& out
) {
    if (headerIdx >= func.blocks.size()) return false;
    const auto& header = func.blocks[headerIdx];
    if (header.instrs.empty()) return false;

    const Instr& condBr = header.instrs.back();
    if (condBr.op != Op::CondBr || condBr.args.size() != 1) return false;

    const Instr* matchedPhi = nullptr;
    size_t matchedPhiPos = 0;
    int32_t boundImm = 0;
    HeaderIntCompareKind bodyCompareKind = HeaderIntCompareKind::Eq;
    bool needsExactTripProof = false;

    auto findHeaderPhi = [&](int reg) -> const Instr* {
        for (size_t i = 0; i < header.instrs.size(); ++i) {
            const auto& instr = header.instrs[i];
            if (instr.op == Op::Phi && instr.dest == reg && instr.args.size() == 2 &&
                instr.phi_labels.size() == 2) {
                matchedPhiPos = i;
                return &instr;
            }
        }
        return nullptr;
    };

    HeaderIntCompareMatch headerCompare;
    if (!extractHeaderIntCompare(func, headerIdx, condBr.args[0], headerCompare)) return false;

    auto tryMatchPhiAgainstConst = [&](int phiReg, int constReg, HeaderIntCompareKind kind) -> bool {
        int32_t imm = 0;
        const Instr* phi = findHeaderPhi(phiReg);
        if (!phi || !getConstIntImm(func, constReg, imm)) return false;
        matchedPhi = phi;
        boundImm = imm;
        bodyCompareKind = kind;
        return true;
    };

    if (!tryMatchPhiAgainstConst(headerCompare.lhsReg, headerCompare.rhsReg, headerCompare.kind)) {
        if (!tryMatchPhiAgainstConst(
                headerCompare.rhsReg,
                headerCompare.lhsReg,
                swapHeaderIntCompareKind(headerCompare.kind)
            )) {
            return false;
        }
    }

    bool trueEdgeIsBody = false;
    bool falseEdgeIsBody = false;
    for (const auto& phiLabel : matchedPhi->phi_labels) {
        if (phiLabel == condBr.label) trueEdgeIsBody = true;
        if (phiLabel == condBr.strVal) falseEdgeIsBody = true;
    }
    if (trueEdgeIsBody == falseEdgeIsBody) return false;

    if (headerCompare.condTrueInvertsCompare) {
        bodyCompareKind = negateHeaderIntCompareKind(bodyCompareKind);
    }
    if (!trueEdgeIsBody) {
        bodyCompareKind = negateHeaderIntCompareKind(bodyCompareKind);
    }

    std::string bodyLabel = trueEdgeIsBody ? condBr.label : condBr.strVal;
    std::string exitLabel = trueEdgeIsBody ? condBr.strVal : condBr.label;
    auto bodyIt = labelToIndex.find(bodyLabel);
    auto exitIt = labelToIndex.find(exitLabel);
    if (bodyIt == labelToIndex.end() || exitIt == labelToIndex.end()) return false;

    bool inclusiveUpper = false;
    switch (bodyCompareKind) {
    case HeaderIntCompareKind::Lt:
        break;
    case HeaderIntCompareKind::Le:
        inclusiveUpper = true;
        break;
    case HeaderIntCompareKind::Ne:
        needsExactTripProof = true;
        break;
    default:
        return false;
    }

    int initIndexReg = -1;
    int nextIndexReg = -1;
    std::string preheaderLabel;
    bool sawBodyIncoming = false;
    for (size_t i = 0; i < matchedPhi->phi_labels.size(); ++i) {
        if (matchedPhi->phi_labels[i] == bodyLabel) {
            if (sawBodyIncoming) return false;
            sawBodyIncoming = true;
            nextIndexReg = matchedPhi->args[i];
        } else {
            if (!preheaderLabel.empty()) return false;
            preheaderLabel = matchedPhi->phi_labels[i];
            initIndexReg = matchedPhi->args[i];
        }
    }

    if (!sawBodyIncoming || preheaderLabel.empty() || initIndexReg < 0 || nextIndexReg < 0)
        return false;

    int64_t exclusiveUpper = static_cast<int64_t>(boundImm);
    if (inclusiveUpper) exclusiveUpper += 1;

    if (needsExactTripProof) {
        int32_t initImm = 0;
        int32_t stepImm = 0;
        const Instr* initDef = findRegDef(func, initIndexReg).instr;
        const Instr* nextDef = findRegDef(func, nextIndexReg).instr;
        if (!initDef || initDef->op != Op::Add || !initDef->args.empty()) return false;
        initImm = initDef->imm;
        if (!nextDef || nextDef->op != Op::Add || nextDef->args.size() != 2) return false;

        int32_t leftImm = 0;
        int32_t rightImm = 0;
        bool leftIsStep = getConstIntImm(func, nextDef->args[0], leftImm);
        bool rightIsStep = getConstIntImm(func, nextDef->args[1], rightImm);
        if (leftIsStep == rightIsStep) return false;

        int candidateIndexReg = leftIsStep ? nextDef->args[1] : nextDef->args[0];
        stepImm = leftIsStep ? leftImm : rightImm;
        if (candidateIndexReg != matchedPhi->dest || stepImm <= 0) return false;
        if (initImm >= boundImm) return false;

        int64_t tripDistance = static_cast<int64_t>(boundImm) - static_cast<int64_t>(initImm);
        if (tripDistance <= 0) return false;
        if (tripDistance % stepImm != 0) return false;
        exclusiveUpper = static_cast<int64_t>(boundImm);
    }

    if (exclusiveUpper < std::numeric_limits<int32_t>::min() ||
        exclusiveUpper > std::numeric_limits<int32_t>::max()) {
        return false;
    }

    out.indexPhi = matchedPhi;
    out.phiPos = matchedPhiPos;
    out.initIndexReg = initIndexReg;
    out.nextIndexReg = nextIndexReg;
    out.preheaderLabel = std::move(preheaderLabel);
    out.bodyLabel = std::move(bodyLabel);
    out.exitLabel = std::move(exitLabel);
    out.bodyIdx = bodyIt->second;
    out.exitIdx = exitIt->second;
    out.exclusiveUpperBound = static_cast<int32_t>(exclusiveUpper);
    return true;
}

struct AffineExprLite {
    bool valid = false;
    int iv_coeff = 0;
    int invariant_terms = 0;
    int32_t const_offset = 0;
};

struct LoopDescriptor {
    int header_idx = -1;
    int preheader_idx = -1;
    int latch_idx = -1;
    int body_entry_idx = -1;
    int exit_idx = -1;
    int index_phi_reg = -1;
    int init_reg = -1;
    int next_index_reg = -1;
    int32_t init_imm = 0;
    int32_t exclusive_upper_bound = 0;
    int32_t step_imm = 0;
    std::vector<int> region_blocks;
    std::vector<char> in_region;
    bool has_call = false;
    bool has_unknown_store = false;
};

static bool collectLoopRegionFromHeader(
    const Function& func,
    const CFGAnalysis& analysis,
    int headerIdx,
    int bodyEntryIdx,
    int exitIdx,
    int latchIdx,
    std::vector<int>& regionBlocks,
    std::vector<char>& inRegion
) {
    inRegion.assign(func.blocks.size(), 0);
    regionBlocks.clear();
    if (headerIdx < 0 || bodyEntryIdx < 0 || exitIdx < 0 || latchIdx < 0) return false;
    if (headerIdx >= static_cast<int>(func.blocks.size()) ||
        bodyEntryIdx >= static_cast<int>(func.blocks.size()) ||
        exitIdx >= static_cast<int>(func.blocks.size()) ||
        latchIdx >= static_cast<int>(func.blocks.size())) {
        return false;
    }

    auto reachesLatchWithoutHeader = [&](int start) {
        std::vector<char> seen(func.blocks.size(), 0);
        std::vector<int> worklist = {start};
        seen[start] = 1;
        while (!worklist.empty()) {
            int cur = worklist.back();
            worklist.pop_back();
            if (cur == latchIdx) return true;
            for (int succ : analysis.successors[cur]) {
                if (succ == headerIdx || succ == exitIdx) continue;
                if (succ < 0 || succ >= static_cast<int>(func.blocks.size())) continue;
                if (seen[succ]) continue;
                seen[succ] = 1;
                worklist.push_back(succ);
            }
        }
        return false;
    };

    std::vector<int> worklist = {bodyEntryIdx};
    inRegion[bodyEntryIdx] = 1;
    while (!worklist.empty()) {
        int cur = worklist.back();
        worklist.pop_back();
        regionBlocks.push_back(cur);
        for (int succ : analysis.successors[cur]) {
            if (succ == headerIdx || succ == exitIdx) continue;
            if (!reachesLatchWithoutHeader(succ)) continue;
            if (!inRegion[succ]) {
                inRegion[succ] = 1;
                worklist.push_back(succ);
            }
        }
    }
    if (!inRegion[latchIdx]) return false;

    std::unordered_set<int> regionSet(regionBlocks.begin(), regionBlocks.end());
    for (int blockIdx : regionBlocks) {
        if (!analysis.dominators[blockIdx].count(headerIdx)) return false;
        for (int pred : analysis.predecessors[blockIdx]) {
            if (pred != headerIdx && !regionSet.count(pred)) return false;
        }
        for (int succ : analysis.successors[blockIdx]) {
            if (succ != headerIdx && succ != exitIdx && !regionSet.count(succ)) return false;
        }
    }

    std::sort(regionBlocks.begin(), regionBlocks.end());
    return true;
}

static void summarizeLoopMemoryEffects(const Function& func, LoopDescriptor& loop) {
    std::unordered_set<int> localAllocas;
    for (int blockIdx : loop.region_blocks) {
        for (const auto& instr : func.blocks[blockIdx].instrs) {
            if (instr.op == Op::Alloca && instr.dest > 0) localAllocas.insert(instr.dest);
        }
    }

    for (int blockIdx : loop.region_blocks) {
        for (const auto& instr : func.blocks[blockIdx].instrs) {
            if (instr.op == Op::Call || instr.op == Op::SysYCall) loop.has_call = true;
            if (instr.op != Op::Store) continue;
            if (instr.args.empty() || !localAllocas.count(instr.args[0])) {
                loop.has_unknown_store = true;
            }
        }
    }
}

static std::vector<LoopDescriptor> collectCanonicalLoops(
    const Function& func,
    const CFGAnalysis& analysis
) {
    std::vector<LoopDescriptor> loops;
    for (size_t headerIdx = 0; headerIdx < func.blocks.size(); ++headerIdx) {
        if (headerIdx != 0 && analysis.predecessors[headerIdx].empty()) continue;

        ForwardLoopGuardMatch guard;
        if (!matchForwardLoopGuard(func, headerIdx, analysis.label_to_index, guard)) continue;

        auto preIt = analysis.label_to_index.find(guard.preheaderLabel);
        if (preIt == analysis.label_to_index.end()) continue;
        int preheaderIdx = preIt->second;

        int latchIdx = -1;
        for (int pred : analysis.predecessors[headerIdx]) {
            if (pred == preheaderIdx) continue;
            if (latchIdx >= 0) {
                latchIdx = -1;
                break;
            }
            latchIdx = pred;
        }
        if (latchIdx < 0) continue;
        if (analysis.successors[latchIdx].size() != 1 ||
            analysis.successors[latchIdx][0] != static_cast<int>(headerIdx)) {
            continue;
        }
        if (guard.bodyIdx < 0 || guard.exitIdx < 0) continue;
        if (analysis.predecessors[guard.bodyIdx].size() != 1 ||
            analysis.predecessors[guard.bodyIdx][0] != static_cast<int>(headerIdx)) {
            continue;
        }

        const Instr* nextDef = findRegDef(func, guard.nextIndexReg).instr;
        if (!nextDef || nextDef->op != Op::Add || nextDef->args.size() != 2) continue;
        int32_t lhsImm = 0;
        int32_t rhsImm = 0;
        bool lhsStep = getConstIntImm(func, nextDef->args[0], lhsImm) && lhsImm > 0;
        bool rhsStep = getConstIntImm(func, nextDef->args[1], rhsImm) && rhsImm > 0;
        if (lhsStep == rhsStep) continue;
        int indexReg = lhsStep ? nextDef->args[1] : nextDef->args[0];
        int32_t stepImm = lhsStep ? lhsImm : rhsImm;
        if (!guard.indexPhi || indexReg != guard.indexPhi->dest) continue;
        int32_t initImm = 0;
        if (!getConstIntImm(func, guard.initIndexReg, initImm)) continue;

        LoopDescriptor loop;
        loop.header_idx = static_cast<int>(headerIdx);
        loop.preheader_idx = preheaderIdx;
        loop.latch_idx = latchIdx;
        loop.body_entry_idx = guard.bodyIdx;
        loop.exit_idx = guard.exitIdx;
        loop.index_phi_reg = guard.indexPhi->dest;
        loop.init_reg = guard.initIndexReg;
        loop.next_index_reg = guard.nextIndexReg;
        loop.init_imm = initImm;
        loop.exclusive_upper_bound = guard.exclusiveUpperBound;
        loop.step_imm = stepImm;
        if (!collectLoopRegionFromHeader(
                func,
                analysis,
                loop.header_idx,
                loop.body_entry_idx,
                loop.exit_idx,
                loop.latch_idx,
                loop.region_blocks,
                loop.in_region
            )) {
            continue;
        }
        summarizeLoopMemoryEffects(func, loop);
        loops.push_back(std::move(loop));
    }
    return loops;
}

static bool isFunctionParamReg(const Function& func, int reg) {
    for (int paramReg : func.paramRegs) {
        if (paramReg == reg) return true;
    }
    return false;
}

static bool regAvailableBeforeLoop(
    const Function& func,
    const CFGAnalysis& analysis,
    int reg,
    const LoopDescriptor& loop
) {
    if (reg <= 0) return false;
    if (isFunctionParamReg(func, reg)) return true;
    RegDefInfo info = findRegDef(func, reg);
    if (!info.instr) return false;
    if (info.block == loop.preheader_idx) return true;
    if (info.block >= 0 && loop.preheader_idx >= 0 &&
        loop.preheader_idx < static_cast<int>(analysis.dominators.size()) &&
        analysis.dominators[loop.preheader_idx].count(info.block)) {
        return true;
    }
    return false;
}

static AffineExprLite tryBuildAffineExprLiteImpl(
    const Function& func,
    const CFGAnalysis& analysis,
    const LoopDescriptor& loop,
    int reg,
    std::unordered_set<int>& active
) {
    AffineExprLite invalid;
    if (reg <= 0) return invalid;
    if (!active.insert(reg).second) return invalid;

    auto finish = [&](AffineExprLite out) {
        active.erase(reg);
        return out;
    };

    if (reg == loop.index_phi_reg) {
        AffineExprLite out;
        out.valid = true;
        out.iv_coeff = 1;
        return finish(out);
    }

    int32_t imm = 0;
    if (getConstIntImm(func, reg, imm)) {
        AffineExprLite out;
        out.valid = true;
        out.const_offset = imm;
        return finish(out);
    }

    if (regAvailableBeforeLoop(func, analysis, reg, loop)) {
        AffineExprLite out;
        out.valid = true;
        out.invariant_terms = 1;
        return finish(out);
    }

    RegDefInfo info = findRegDef(func, reg);
    if (!info.instr || info.block < 0 ||
        info.block >= static_cast<int>(loop.in_region.size()) ||
        !loop.in_region[info.block]) {
        return finish(invalid);
    }

    const Instr& def = *info.instr;
    if (def.op == Op::Mul && def.args.size() == 2 &&
        regAvailableBeforeLoop(func, analysis, def.args[0], loop) &&
        regAvailableBeforeLoop(func, analysis, def.args[1], loop)) {
        AffineExprLite out;
        out.valid = true;
        out.invariant_terms = 1;
        return finish(out);
    }

    if ((def.op == Op::Add || def.op == Op::Sub) && def.args.size() == 2) {
        auto lhs = tryBuildAffineExprLiteImpl(func, analysis, loop, def.args[0], active);
        auto rhs = tryBuildAffineExprLiteImpl(func, analysis, loop, def.args[1], active);
        if (!lhs.valid || !rhs.valid) return finish(invalid);

        int64_t offset = static_cast<int64_t>(lhs.const_offset) +
                         (def.op == Op::Add ? rhs.const_offset : -static_cast<int64_t>(rhs.const_offset));
        if (offset < std::numeric_limits<int32_t>::min() ||
            offset > std::numeric_limits<int32_t>::max()) {
            return finish(invalid);
        }

        AffineExprLite out;
        out.valid = true;
        out.iv_coeff = lhs.iv_coeff + (def.op == Op::Add ? rhs.iv_coeff : -rhs.iv_coeff);
        out.invariant_terms = lhs.invariant_terms +
                              (def.op == Op::Add ? rhs.invariant_terms : -rhs.invariant_terms);
        out.const_offset = static_cast<int32_t>(offset);
        return finish(out);
    }

    return finish(invalid);
}

static bool tryBuildAffineExprLite(
    const Function& func,
    const CFGAnalysis& analysis,
    const LoopDescriptor& loop,
    int reg,
    AffineExprLite& out
) {
    std::unordered_set<int> active;
    out = tryBuildAffineExprLiteImpl(func, analysis, loop, reg, active);
    return out.valid;
}

static bool sameBinaryArgs(const Instr& lhs, const Instr& rhs) {
    return lhs.args.size() == 2 && rhs.args.size() == 2 &&
           lhs.args[0] == rhs.args[0] && lhs.args[1] == rhs.args[1];
}

static bool promoteLoopLocalRmwAccumulators(Function& func) {
    if (func.blocks.empty()) return false;

    auto analysis = analyzeFunctionCFG(func);
    auto loops = collectCanonicalLoops(func, analysis);
    int nextReg = nextVirtualReg(func);

    for (const auto& loop : loops) {
        if (loop.has_call) continue;
        if (loop.step_imm <= 0) continue;
        if (loop.exclusive_upper_bound <= loop.init_imm) continue;
        if ((loop.exclusive_upper_bound - loop.init_imm) % loop.step_imm != 0) continue;
        if (loop.body_entry_idx != loop.latch_idx) continue;
        if (loop.preheader_idx < 0 || loop.header_idx < 0 || loop.latch_idx < 0 || loop.exit_idx < 0)
            continue;

        auto& preheader = func.blocks[loop.preheader_idx];
        auto& header = func.blocks[loop.header_idx];
        auto& body = func.blocks[loop.latch_idx];
        auto& exit = func.blocks[loop.exit_idx];
        if (body.instrs.empty() || body.instrs.back().op != Op::Br ||
            body.instrs.back().label != header.label) {
            continue;
        }

        struct Candidate {
            size_t addr_pos = std::numeric_limits<size_t>::max();
            size_t load_pos = 0;
            size_t update_pos = 0;
            size_t store_pos = 0;
            int addr_reg = -1;
            int load_reg = -1;
            int update_reg = -1;
            int other_reg = -1;
            Op update_op = Op::Add;
            bool other_is_lhs = false;
            Instr addr_instr;
            bool have_addr_instr = false;
            bool clone_final_addr = false;
            int initial_value_reg = -1;
        };

        std::vector<Candidate> candidates;
        std::unordered_set<int> seenCandidateAddrs;
        for (size_t scanPos = 0; scanPos < body.instrs.size(); ++scanPos) {
            const auto& scan = body.instrs[scanPos];
            int addrReg = -1;
            size_t addrPos = std::numeric_limits<size_t>::max();
            Instr addrInstr;
            bool haveAddrInstr = false;
            bool cloneFinalAddr = false;

            if (scan.op == Op::GEP && scan.dest > 0 && scan.args.size() == 2) {
                addrReg = scan.dest;
                addrPos = scanPos;
                addrInstr = scan;
                haveAddrInstr = true;
                cloneFinalAddr = true;
            } else if ((scan.op == Op::Load || scan.op == Op::Store) &&
                       scan.args.size() >= 1 && scan.args[0] > 0) {
                addrReg = scan.args[0];
                if (!seenCandidateAddrs.insert(addrReg).second) continue;
                if (!regAvailableBeforeLoop(func, analysis, addrReg, loop)) continue;
                RegDefInfo addrInfo = findRegDef(func, addrReg);
                if (addrInfo.instr && addrInfo.instr->op == Op::GEP &&
                    addrInfo.instr->args.size() == 2) {
                    addrInstr = *addrInfo.instr;
                    haveAddrInstr = true;
                }
            } else {
                continue;
            }

            if (addrReg <= 0) continue;
            Candidate cand;
            cand.addr_pos = addrPos;
            cand.addr_reg = addrReg;
            cand.addr_instr = addrInstr;
            cand.have_addr_instr = haveAddrInstr;
            cand.clone_final_addr = cloneFinalAddr;

            bool valid = true;
            int loadCount = 0;
            int storeCount = 0;
            for (size_t pos = 0; pos < body.instrs.size(); ++pos) {
                const auto& instr = body.instrs[pos];
                for (int arg : instr.args) {
                    if (arg == cand.addr_reg && instr.op != Op::Load && instr.op != Op::Store) {
                        valid = false;
                    }
                }
                if (instr.op == Op::Load && instr.args.size() == 1 && instr.args[0] == cand.addr_reg) {
                    loadCount++;
                    cand.load_pos = pos;
                    cand.load_reg = instr.dest;
                }
                if (instr.op == Op::Store && instr.args.size() == 2 && instr.args[0] == cand.addr_reg) {
                    storeCount++;
                    cand.store_pos = pos;
                    cand.update_reg = instr.args[1];
                }
            }
            if (!valid || loadCount != 1 || storeCount != 1) continue;
            if (cand.clone_final_addr && !(cand.addr_pos < cand.load_pos)) continue;
            if (!(cand.load_pos < cand.store_pos)) continue;

            for (int blockIdx : loop.region_blocks) {
                const auto& block = func.blocks[blockIdx];
                for (size_t pos = 0; pos < block.instrs.size(); ++pos) {
                    const auto& instr = block.instrs[pos];
                    if (instr.op != Op::Store) continue;
                    bool isCandidateStore =
                        blockIdx == loop.latch_idx && pos == cand.store_pos &&
                        instr.args.size() == 2 && instr.args[0] == cand.addr_reg;
                    if (!isCandidateStore) {
                        valid = false;
                        break;
                    }
                }
                if (!valid) break;
            }
            if (!valid) continue;

            RegDefInfo updateInfo = findRegDef(func, cand.update_reg);
            if (!updateInfo.instr || updateInfo.block != loop.latch_idx) continue;
            const Instr& update = *updateInfo.instr;
            if (!((update.op == Op::Add || update.op == Op::Sub) && update.args.size() == 2))
                continue;
            cand.update_pos = 0;
            for (size_t pos = 0; pos < body.instrs.size(); ++pos) {
                if (&body.instrs[pos] == updateInfo.instr) {
                    cand.update_pos = pos;
                    break;
                }
            }
            if (!(cand.load_pos < cand.update_pos && cand.update_pos < cand.store_pos)) continue;

            if (update.args[0] == cand.load_reg) {
                cand.other_reg = update.args[1];
                cand.other_is_lhs = false;
            } else if (update.op == Op::Add && update.args[1] == cand.load_reg) {
                cand.other_reg = update.args[0];
                cand.other_is_lhs = true;
            } else {
                continue;
            }
            cand.update_op = update.op;

            for (size_t pos = 0; pos < body.instrs.size(); ++pos) {
                if (pos == cand.load_pos || pos == cand.update_pos || pos == cand.store_pos) continue;
                for (int arg : body.instrs[pos].args) {
                    if (arg == cand.load_reg || arg == cand.update_reg) valid = false;
                }
            }
            if (!valid) continue;

            std::unordered_set<int> equivalentAddrs;
            equivalentAddrs.insert(cand.addr_reg);
            if (cand.have_addr_instr) {
                for (const auto& instr : preheader.instrs) {
                    if (instr.op == Op::GEP && instr.args.size() == 2 &&
                        sameBinaryArgs(instr, cand.addr_instr)) {
                        equivalentAddrs.insert(instr.dest);
                    }
                }
            }
            for (const auto& maybeLoad : preheader.instrs) {
                if (maybeLoad.op == Op::Load && maybeLoad.args.size() == 1 &&
                    equivalentAddrs.count(maybeLoad.args[0]) && !maybeLoad.type.isArray()) {
                    cand.initial_value_reg = maybeLoad.dest;
                } else if (maybeLoad.op == Op::Store && maybeLoad.args.size() == 2 &&
                           equivalentAddrs.count(maybeLoad.args[0]) && !maybeLoad.type.isArray()) {
                    cand.initial_value_reg = maybeLoad.args[1];
                }
            }
            if (cand.initial_value_reg <= 0) continue;

            candidates.push_back(cand);
        }

        if (candidates.size() != 1) continue;
        const Candidate& cand = candidates[0];

        int accPhiReg = nextReg++;
        int updatedAccReg = nextReg++;
        int finalAddrReg = nextReg++;

        Instr accPhi;
        accPhi.op = Op::Phi;
        accPhi.dest = accPhiReg;
        accPhi.args = {cand.initial_value_reg, updatedAccReg};
        accPhi.phi_labels.push_back(preheader.label);
        accPhi.phi_labels.push_back(body.label);
        accPhi.type = intTy();

        size_t phiInsert = 0;
        while (phiInsert < header.instrs.size() && header.instrs[phiInsert].op == Op::Phi) ++phiInsert;
        header.instrs.insert(header.instrs.begin() + static_cast<std::ptrdiff_t>(phiInsert), accPhi);

        std::vector<Instr> rewrittenBody;
        rewrittenBody.reserve(body.instrs.size());
        for (size_t pos = 0; pos < body.instrs.size(); ++pos) {
            if ((cand.clone_final_addr && pos == cand.addr_pos) ||
                pos == cand.load_pos || pos == cand.store_pos) {
                continue;
            }
            Instr instr = body.instrs[pos];
            if (pos == cand.update_pos) {
                instr.dest = updatedAccReg;
                if (cand.update_op == Op::Add) {
                    instr.args = cand.other_is_lhs ? std::vector<int>{cand.other_reg, accPhiReg}
                                                   : std::vector<int>{accPhiReg, cand.other_reg};
                } else {
                    instr.args = {accPhiReg, cand.other_reg};
                }
            } else {
                for (auto& arg : instr.args) {
                    if (arg == cand.load_reg) arg = accPhiReg;
                    if (arg == cand.update_reg) arg = updatedAccReg;
                }
            }
            rewrittenBody.push_back(std::move(instr));
        }
        body.instrs = std::move(rewrittenBody);

        Instr finalStore;
        finalStore.op = Op::Store;
        finalStore.args = {cand.clone_final_addr ? finalAddrReg : cand.addr_reg, accPhiReg};
        finalStore.type = intTy();

        size_t exitInsert = 0;
        while (exitInsert < exit.instrs.size() &&
               (exit.instrs[exitInsert].op != Op::Ret &&
                exit.instrs[exitInsert].op != Op::Br &&
                exit.instrs[exitInsert].op != Op::CondBr)) {
            ++exitInsert;
        }
        exit.instrs.insert(exit.instrs.begin() + static_cast<std::ptrdiff_t>(exitInsert), finalStore);
        if (cand.clone_final_addr) {
            Instr finalAddr = cand.addr_instr;
            finalAddr.dest = finalAddrReg;
            exit.instrs.insert(exit.instrs.begin() + static_cast<std::ptrdiff_t>(exitInsert), finalAddr);
        }
        return true;
    }

    return false;
}

static bool matchDynamicStrictForwardLoopGuard(
    const Function& func,
    size_t headerIdx,
    const std::unordered_map<std::string, int>& labelToIndex,
    DynamicForwardLoopGuardMatch& out
) {
    if (headerIdx >= func.blocks.size()) return false;
    const auto& header = func.blocks[headerIdx];
    if (header.instrs.empty()) return false;

    const Instr& condBr = header.instrs.back();
    if (condBr.op != Op::CondBr || condBr.args.size() != 1) return false;

    const Instr* matchedPhi = nullptr;
    size_t matchedPhiPos = 0;
    int boundReg = -1;
    HeaderIntCompareKind bodyCompareKind = HeaderIntCompareKind::Eq;

    auto findHeaderPhi = [&](int reg) -> const Instr* {
        for (size_t i = 0; i < header.instrs.size(); ++i) {
            const auto& instr = header.instrs[i];
            if (instr.op == Op::Phi && instr.dest == reg && instr.args.size() == 2 &&
                instr.phi_labels.size() == 2) {
                matchedPhiPos = i;
                return &instr;
            }
        }
        return nullptr;
    };

    HeaderIntCompareMatch headerCompare;
    if (!extractHeaderIntCompare(func, headerIdx, condBr.args[0], headerCompare)) return false;
    if (const Instr* phi = findHeaderPhi(headerCompare.lhsReg)) {
        matchedPhi = phi;
        boundReg = headerCompare.rhsReg;
        bodyCompareKind = headerCompare.kind;
    } else if (const Instr* phi = findHeaderPhi(headerCompare.rhsReg)) {
        matchedPhi = phi;
        boundReg = headerCompare.lhsReg;
        bodyCompareKind = swapHeaderIntCompareKind(headerCompare.kind);
    } else {
        return false;
    }
    if (boundReg <= 0 || boundReg == matchedPhi->dest) return false;
    int32_t constBound = 0;
    if (getConstIntImm(func, boundReg, constBound)) return false;

    bool trueEdgeIsBody = false;
    bool falseEdgeIsBody = false;
    for (const auto& phiLabel : matchedPhi->phi_labels) {
        if (phiLabel == condBr.label) trueEdgeIsBody = true;
        if (phiLabel == condBr.strVal) falseEdgeIsBody = true;
    }
    if (trueEdgeIsBody == falseEdgeIsBody) return false;

    if (headerCompare.condTrueInvertsCompare) {
        bodyCompareKind = negateHeaderIntCompareKind(bodyCompareKind);
    }
    if (!trueEdgeIsBody) {
        bodyCompareKind = negateHeaderIntCompareKind(bodyCompareKind);
    }
    if (bodyCompareKind != HeaderIntCompareKind::Lt) return false;

    std::string bodyLabel = trueEdgeIsBody ? condBr.label : condBr.strVal;
    std::string exitLabel = trueEdgeIsBody ? condBr.strVal : condBr.label;
    auto bodyIt = labelToIndex.find(bodyLabel);
    auto exitIt = labelToIndex.find(exitLabel);
    if (bodyIt == labelToIndex.end() || exitIt == labelToIndex.end()) return false;

    int initIndexReg = -1;
    int nextIndexReg = -1;
    std::string preheaderLabel;
    bool sawBodyIncoming = false;
    for (size_t i = 0; i < matchedPhi->phi_labels.size(); ++i) {
        if (matchedPhi->phi_labels[i] == bodyLabel) {
            if (sawBodyIncoming) return false;
            sawBodyIncoming = true;
            nextIndexReg = matchedPhi->args[i];
        } else {
            if (!preheaderLabel.empty()) return false;
            preheaderLabel = matchedPhi->phi_labels[i];
            initIndexReg = matchedPhi->args[i];
        }
    }
    if (!sawBodyIncoming || preheaderLabel.empty() || initIndexReg < 0 || nextIndexReg < 0)
        return false;

    out.indexPhi = matchedPhi;
    out.phiPos = matchedPhiPos;
    out.initIndexReg = initIndexReg;
    out.nextIndexReg = nextIndexReg;
    out.boundReg = boundReg;
    out.preheaderLabel = std::move(preheaderLabel);
    out.bodyLabel = std::move(bodyLabel);
    out.exitLabel = std::move(exitLabel);
    out.bodyIdx = bodyIt->second;
    out.exitIdx = exitIt->second;
    return true;
}

static void recognizeZeroFillLoops(Function& func) {
    if (func.blocks.empty()) return;

    auto labelToIndex = buildLabelToIndex(func);
    int nextReg = nextVirtualReg(func);

    for (size_t condIdx = 0; condIdx < func.blocks.size(); ++condIdx) {
        ForwardLoopGuardMatch guard;
        if (!matchForwardLoopGuard(func, condIdx, labelToIndex, guard)) continue;

        auto& condBlock = func.blocks[condIdx];
        const Instr& phi = *guard.indexPhi;
        if (phi.type.prim != common::PrimType::Int) continue;
        if (guard.exclusiveUpperBound <= 0 ||
            guard.exclusiveUpperBound > std::numeric_limits<int32_t>::max() / 4) {
            continue;
        }

        auto& bodyBlock = func.blocks[guard.bodyIdx];
        if (bodyBlock.instrs.size() < 4) continue;
        if (bodyBlock.instrs.back().op != Op::Br || bodyBlock.instrs.back().label != condBlock.label) continue;
        auto preIt = labelToIndex.find(guard.preheaderLabel);
        if (preIt == labelToIndex.end()) continue;
        int preIdx = preIt->second;

        int baseReg = -1, gepReg = -1, nextRegValue = -1;
        std::string globalName;
        bool baseNeedsClone = false;
        bool sawZeroStore = false;
        bool valid = true;
        for (size_t i = 0; i + 1 < bodyBlock.instrs.size(); ++i) {
            const auto& instr = bodyBlock.instrs[i];
            switch (instr.op) {
            case Op::Add:
                if (instr.args.empty()) {
                    if (instr.imm != 0 && instr.imm != 1) valid = false;
                } else if (instr.args.size() == 2) {
                    int32_t lhsImm = 0;
                    int32_t rhsImm = 0;
                    bool lhsOne = getConstIntImm(func, instr.args[0], lhsImm) && lhsImm == 1;
                    bool rhsOne = getConstIntImm(func, instr.args[1], rhsImm) && rhsImm == 1;
                    bool plusOne =
                        ((instr.args[0] == phi.dest && rhsOne) ||
                         (instr.args[1] == phi.dest && lhsOne));
                    if (plusOne && nextRegValue < 0) nextRegValue = instr.dest;
                    else valid = false;
                } else {
                    valid = false;
                }
                break;
            case Op::GlobalAddr:
                if (baseReg >= 0) valid = false;
                else {
                    baseReg = instr.dest;
                    globalName = instr.strVal;
                }
                break;
            case Op::GEP:
                if (instr.args.size() != 2 || instr.args[1] != phi.dest || gepReg >= 0) {
                    valid = false;
                } else {
                    if (baseReg < 0) {
                        RegDefInfo baseInfo = findRegDef(func, instr.args[0]);
                        const Instr* def = baseInfo.instr;
                        if (!def) {
                            valid = false;
                            break;
                        }
                        if (def->op == Op::GlobalAddr) {
                            baseReg = instr.args[0];
                            globalName = def->strVal;
                            baseNeedsClone = baseInfo.block != preIdx;
                        } else if (baseInfo.block == preIdx) {
                            baseReg = instr.args[0];
                        } else {
                            valid = false;
                            break;
                        }
                    }
                    if (instr.args[0] != baseReg) {
                        valid = false;
                        break;
                    }
                    gepReg = instr.dest;
                }
                break;
            case Op::Store:
                if (instr.args.size() != 2 || instr.args[0] != gepReg) {
                    valid = false;
                    break;
                }
                {
                    int32_t storedImm = 0;
                    if (!getConstIntImm(func, instr.args[1], storedImm) || storedImm != 0)
                        valid = false;
                    else
                        sawZeroStore = true;
                }
                break;
            default:
                valid = false;
                break;
            }
            if (!valid) break;
        }
        if (!valid || !sawZeroStore || baseReg < 0 || gepReg < 0 || nextRegValue < 0) continue;

        bool foundBodyBackedge = false;
        for (size_t i = 0; i < phi.phi_labels.size(); ++i) {
            if (phi.phi_labels[i] == guard.bodyLabel) {
                if (phi.args[i] != nextRegValue) valid = false;
                foundBodyBackedge = true;
            } else {
                const Instr* initDef = findRegDef(func, phi.args[i]).instr;
                if (!initDef || initDef->op != Op::Add || !initDef->args.empty() || initDef->imm != 0)
                    valid = false;
            }
        }
        if (!valid || !foundBodyBackedge) continue;

        auto& preBlock = func.blocks[preIdx];
        if (preBlock.instrs.empty() || preBlock.instrs.back().op != Op::Br || preBlock.instrs.back().label != condBlock.label)
            continue;

        Instr zero;
        zero.op = Op::MemZero;
        if (!baseNeedsClone) {
            zero.args = {baseReg};
        } else {
            Instr ga;
            ga.op = Op::GlobalAddr;
            ga.dest = nextReg++;
            ga.strVal = globalName;
            zero.args = {ga.dest};
            preBlock.instrs.insert(preBlock.instrs.end() - 1, std::move(ga));
        }
        zero.imm = guard.exclusiveUpperBound * 4;

        preBlock.instrs.insert(preBlock.instrs.end() - 1, std::move(zero));
        preBlock.instrs.back().label = guard.exitLabel;
        break;
    }
}

static bool hasRepeatedBytePattern(int32_t value, int32_t& byteValue) {
    uint32_t v = static_cast<uint32_t>(value);
    uint32_t b = v & 0xffU;
    if (v != (b | (b << 8) | (b << 16) | (b << 24))) return false;
    byteValue = static_cast<int32_t>(b);
    return true;
}

static void recognizeFixedTripBytePatternFillLoops(Function& func) {
    if (func.blocks.empty()) return;

    auto labelToIndex = buildLabelToIndex(func);
    auto analysis = analyzeFunctionCFG(func);
    int nextReg = nextVirtualReg(func);

    auto regAvailableAtBlock = [&](int reg, int blockIdx) {
        if (reg <= 0) return false;
        if (isFunctionParamReg(func, reg)) return true;
        RegDefInfo info = findRegDef(func, reg);
        if (!info.instr || info.block < 0) return false;
        if (info.block == blockIdx) return true;
        if (blockIdx >= 0 && blockIdx < static_cast<int>(analysis.dominators.size()) &&
            analysis.dominators[blockIdx].count(info.block)) {
            return true;
        }
        return false;
    };

    for (size_t headerIdx = 0; headerIdx < func.blocks.size(); ++headerIdx) {
        ForwardLoopGuardMatch guard;
        if (!matchForwardLoopGuard(func, headerIdx, labelToIndex, guard)) continue;
        if (guard.exclusiveUpperBound <= 0 ||
            guard.exclusiveUpperBound > std::numeric_limits<int32_t>::max() / 4) {
            continue;
        }

        auto preIt = labelToIndex.find(guard.preheaderLabel);
        if (preIt == labelToIndex.end()) continue;
        int preIdx = preIt->second;
        auto& preBlock = func.blocks[preIdx];
        auto& header = func.blocks[headerIdx];
        auto& body = func.blocks[guard.bodyIdx];
        if (preBlock.instrs.empty() || preBlock.instrs.back().op != Op::Br ||
            preBlock.instrs.back().label != header.label) {
            continue;
        }
        if (body.instrs.size() < 5 || body.instrs.back().op != Op::Br ||
            body.instrs.back().label != header.label) {
            continue;
        }

        int32_t initImm = 0;
        if (!getConstIntImm(func, guard.initIndexReg, initImm) || initImm != 0) continue;

        int baseReg = -1;
        int gepReg = -1;
        int storeValueReg = -1;
        int nextRegValue = -1;
        int32_t storeValue = 0;
        bool sawStore = false;
        bool valid = true;
        for (size_t pos = 0; pos + 1 < body.instrs.size(); ++pos) {
            const auto& instr = body.instrs[pos];
            switch (instr.op) {
            case Op::Add:
                if (instr.args.empty()) {
                    int32_t imm = instr.imm;
                    if (imm != 1 && !hasRepeatedBytePattern(imm, imm)) {
                        valid = false;
                    }
                } else if (instr.args.size() == 2) {
                    int32_t lhsImm = 0;
                    int32_t rhsImm = 0;
                    bool lhsOne = getConstIntImm(func, instr.args[0], lhsImm) && lhsImm == 1;
                    bool rhsOne = getConstIntImm(func, instr.args[1], rhsImm) && rhsImm == 1;
                    bool plusOne =
                        ((instr.args[0] == guard.indexPhi->dest && rhsOne) ||
                         (instr.args[1] == guard.indexPhi->dest && lhsOne));
                    if (plusOne && nextRegValue < 0) nextRegValue = instr.dest;
                    else valid = false;
                } else {
                    valid = false;
                }
                break;
            case Op::GEP:
                if (instr.args.size() != 2 || instr.args[1] != guard.indexPhi->dest || gepReg >= 0) {
                    valid = false;
                } else {
                    baseReg = instr.args[0];
                    gepReg = instr.dest;
                }
                break;
            case Op::Store:
                if (instr.args.size() != 2 || instr.args[0] != gepReg || sawStore) {
                    valid = false;
                    break;
                }
                if (!getConstIntImm(func, instr.args[1], storeValue)) {
                    valid = false;
                    break;
                }
                storeValueReg = instr.args[1];
                sawStore = true;
                break;
            default:
                valid = false;
                break;
            }
            if (!valid) break;
        }
        if (!valid || !sawStore || baseReg <= 0 || gepReg <= 0 || nextRegValue <= 0)
            continue;
        if (!regAvailableAtBlock(baseReg, preIdx)) continue;

        bool foundBodyBackedge = false;
        for (size_t incoming = 0; incoming < guard.indexPhi->phi_labels.size(); ++incoming) {
            if (guard.indexPhi->phi_labels[incoming] == guard.bodyLabel) {
                if (guard.indexPhi->args[incoming] != nextRegValue) valid = false;
                foundBodyBackedge = true;
            }
        }
        if (!valid || !foundBodyBackedge) continue;

        int32_t fillByte = 0;
        if (!hasRepeatedBytePattern(storeValue, fillByte)) continue;

        Instr byteCount;
        byteCount.op = Op::Add;
        byteCount.dest = nextReg++;
        byteCount.imm = guard.exclusiveUpperBound * 4;
        byteCount.type = common::intTy();

        Instr fill;
        fill.op = Op::Add;
        fill.dest = nextReg++;
        fill.imm = fillByte;
        fill.type = common::intTy();

        Instr memsetInstr;
        memsetInstr.op = Op::MemSet;
        memsetInstr.args = {baseReg, byteCount.dest, fill.dest};

        auto insertPos = preBlock.instrs.end() - 1;
        preBlock.instrs.insert(insertPos, std::move(byteCount));
        insertPos = preBlock.instrs.end() - 1;
        preBlock.instrs.insert(insertPos, std::move(fill));
        insertPos = preBlock.instrs.end() - 1;
        preBlock.instrs.insert(insertPos, std::move(memsetInstr));
        preBlock.instrs.back().label = guard.exitLabel;
        (void)storeValueReg;
        break;
    }
}

static void recognizeDynamicZeroFillLoops(Function& func) {
    if (func.blocks.empty()) return;

    auto labelToIndex = buildLabelToIndex(func);
    int nextReg = nextVirtualReg(func);

    for (size_t condIdx = 0; condIdx < func.blocks.size(); ++condIdx) {
        DynamicForwardLoopGuardMatch guard;
        if (!matchDynamicStrictForwardLoopGuard(func, condIdx, labelToIndex, guard)) continue;

        auto& condBlock = func.blocks[condIdx];
        const Instr& phi = *guard.indexPhi;
        if (phi.type.prim != common::PrimType::Int) continue;

        auto preIt = labelToIndex.find(guard.preheaderLabel);
        if (preIt == labelToIndex.end()) continue;
        int preIdx = preIt->second;
        auto& preBlock = func.blocks[preIdx];
        if (preBlock.instrs.empty() || preBlock.instrs.back().op != Op::Br ||
            preBlock.instrs.back().label != condBlock.label) {
            continue;
        }
        auto& bodyBlock = func.blocks[guard.bodyIdx];
        if (bodyBlock.instrs.size() < 4) continue;
        if (bodyBlock.instrs.back().op != Op::Br || bodyBlock.instrs.back().label != condBlock.label) continue;

        int baseReg = -1, gepReg = -1, nextRegValue = -1;
        std::string globalName;
        bool sawFillStore = false;
        int32_t fillByte = 0;
        bool valid = true;
        std::vector<Instr> addressPrefix;
        for (size_t i = 0; i + 1 < bodyBlock.instrs.size(); ++i) {
            const auto& instr = bodyBlock.instrs[i];
            switch (instr.op) {
            case Op::Add:
                if (instr.args.empty()) {
                    if (instr.imm != 0 && instr.imm != 1 && gepReg < 0) addressPrefix.push_back(instr);
                    else if (instr.imm != 0 && instr.imm != 1) valid = false;
                } else if (instr.args.size() == 2) {
                    int32_t lhsImm = 0;
                    int32_t rhsImm = 0;
                    bool lhsOne = getConstIntImm(func, instr.args[0], lhsImm) && lhsImm == 1;
                    bool rhsOne = getConstIntImm(func, instr.args[1], rhsImm) && rhsImm == 1;
                    bool plusOne =
                        ((instr.args[0] == phi.dest && rhsOne) ||
                         (instr.args[1] == phi.dest && lhsOne));
                    if (plusOne && nextRegValue < 0) nextRegValue = instr.dest;
                    else if (gepReg < 0) addressPrefix.push_back(instr);
                    else valid = false;
                } else {
                    valid = false;
                }
                break;
            case Op::GlobalAddr:
                if (gepReg < 0) addressPrefix.push_back(instr);
                break;
            case Op::Load:
                if (instr.args.size() != 1) valid = false;
                else if (gepReg < 0) addressPrefix.push_back(instr);
                break;
            case Op::Mul:
                if (instr.args.size() != 2) valid = false;
                else if (gepReg < 0) addressPrefix.push_back(instr);
                break;
            case Op::Copy:
                if (instr.args.size() != 1) valid = false;
                else if (gepReg < 0) addressPrefix.push_back(instr);
                break;
            case Op::GEP:
                if (instr.args.size() != 2 || gepReg >= 0) {
                    valid = false;
                } else {
                    if (instr.args[1] == phi.dest) {
                        gepReg = instr.dest;
                        baseReg = instr.args[0];
                    } else {
                        addressPrefix.push_back(instr);
                    }
                }
                break;
            case Op::Store:
                if (instr.args.size() != 2 || instr.args[0] != gepReg) {
                    valid = false;
                    break;
                }
                {
                    int32_t storedImm = 0;
                    if (!getConstIntImm(func, instr.args[1], storedImm))
                        valid = false;
                    else if (!hasRepeatedBytePattern(storedImm, fillByte))
                        valid = false;
                    else
                        sawFillStore = true;
                }
                break;
            default:
                valid = false;
                break;
            }
            if (!valid) break;
        }
        if (!valid || !sawFillStore || baseReg < 0 || gepReg < 0 || nextRegValue < 0) continue;

        bool foundBodyBackedge = false;
        for (size_t i = 0; i < phi.phi_labels.size(); ++i) {
            if (phi.phi_labels[i] == guard.bodyLabel) {
                if (phi.args[i] != nextRegValue) valid = false;
                foundBodyBackedge = true;
            } else {
                const Instr* initDef = findRegDef(func, phi.args[i]).instr;
                if (!initDef || initDef->op != Op::Add || !initDef->args.empty() || initDef->imm != 0)
                    valid = false;
            }
        }
        if (!valid || !foundBodyBackedge) continue;

        std::unordered_map<int, int> clonedRegs;
        std::vector<Instr> memInstrs;
        for (auto instr : addressPrefix) {
            for (auto& arg : instr.args) {
                auto it = clonedRegs.find(arg);
                if (it != clonedRegs.end()) arg = it->second;
            }
            if (instr.dest > 0) {
                int oldDest = instr.dest;
                instr.dest = nextReg++;
                clonedRegs[oldDest] = instr.dest;
            }
            memInstrs.push_back(std::move(instr));
        }
        int zeroBaseReg = baseReg;
        auto baseIt = clonedRegs.find(baseReg);
        if (baseIt != clonedRegs.end()) zeroBaseReg = baseIt->second;
        if (zeroBaseReg <= 0) continue;

        Instr four;
        four.op = Op::Add;
        four.dest = nextReg++;
        four.imm = 4;
        four.type = common::intTy();

        Instr byteCount;
        byteCount.op = Op::Mul;
        byteCount.dest = nextReg++;
        byteCount.args = {guard.boundReg, four.dest};
        byteCount.type = common::intTy();

        memInstrs.push_back(std::move(four));
        memInstrs.push_back(std::move(byteCount));

        Instr fillByteInstr;
        fillByteInstr.op = Op::Add;
        fillByteInstr.dest = nextReg++;
        fillByteInstr.imm = fillByte;
        fillByteInstr.type = common::intTy();

        Instr fill;
        fill.op = fillByte == 0 ? Op::MemZero : Op::MemSet;
        if (fillByte == 0) {
            fill.args = {zeroBaseReg, memInstrs.back().dest};
        } else {
            fill.args = {zeroBaseReg, memInstrs.back().dest, fillByteInstr.dest};
        }
        fill.imm = 0;
        if (fillByte != 0) memInstrs.push_back(std::move(fillByteInstr));
        memInstrs.push_back(std::move(fill));

        Instr br;
        br.op = Op::Br;
        br.label = guard.exitLabel;
        memInstrs.push_back(std::move(br));

        BasicBlock memBlock;
        memBlock.label = "o1.memfill" + std::to_string(nextReg++);
        memBlock.instrs = std::move(memInstrs);

        auto& tail = condBlock.instrs.back();
        if (tail.op != Op::CondBr) continue;
        if (tail.label == guard.bodyLabel) tail.label = memBlock.label;
        else if (tail.strVal == guard.bodyLabel) tail.strVal = memBlock.label;
        else continue;

        func.blocks.push_back(std::move(memBlock));
        break;
    }
}

static bool regIsLoadFromExactAddr(const Function& func, int reg, int addrReg) {
    const Instr* def = findRegDef(func, reg).instr;
    return def && def->op == Op::Load && def->args.size() == 1 && def->args[0] == addrReg;
}

static bool regIsAddLoadExactAddrConst(
    const Function& func,
    int reg,
    int addrReg,
    int32_t expected
) {
    const Instr* def = findRegDef(func, reg).instr;
    if (!def || def->op != Op::Add || def->args.size() != 2) return false;
    int32_t imm = 0;
    return (regIsLoadFromExactAddr(func, def->args[0], addrReg) &&
            getConstIntImm(func, def->args[1], imm) && imm == expected) ||
           (regIsLoadFromExactAddr(func, def->args[1], addrReg) &&
            getConstIntImm(func, def->args[0], imm) && imm == expected);
}

static void recognizeMemoryIndexDynamicZeroFillLoops(Function& func) {
    if (func.blocks.empty()) return;

    auto labelToIndex = buildLabelToIndex(func);
    auto analysis = analyzeFunctionCFG(func);
    int nextReg = nextVirtualReg(func);

    for (size_t headerIdx = 0; headerIdx < func.blocks.size(); ++headerIdx) {
        if (headerIdx >= func.blocks.size()) return;
        auto& header = func.blocks[headerIdx];
        if (header.instrs.empty()) continue;
        Instr& condBr = header.instrs.back();
        if (condBr.op != Op::CondBr || condBr.args.size() != 1) continue;

        HeaderIntCompareMatch cmp;
        if (!extractHeaderIntCompare(func, headerIdx, condBr.args[0], cmp)) continue;

        int indexAddr = -1;
        int boundAddr = -1;
        HeaderIntCompareKind bodyKind = cmp.kind;
        const Instr* lhsLoad = findRegDef(func, cmp.lhsReg).instr;
        const Instr* rhsLoad = findRegDef(func, cmp.rhsReg).instr;
        if (lhsLoad && rhsLoad && lhsLoad->op == Op::Load && rhsLoad->op == Op::Load &&
            lhsLoad->args.size() == 1 && rhsLoad->args.size() == 1) {
            indexAddr = lhsLoad->args[0];
            boundAddr = rhsLoad->args[0];
        } else {
            continue;
        }
        if (indexAddr == boundAddr || indexAddr <= 0 || boundAddr <= 0) continue;

        if (cmp.condTrueInvertsCompare) bodyKind = negateHeaderIntCompareKind(bodyKind);

        bool trueEdgeIsBody = false;
        bool falseEdgeIsBody = false;
        auto trueIt = labelToIndex.find(condBr.label);
        auto falseIt = labelToIndex.find(condBr.strVal);
        if (trueIt == labelToIndex.end() || falseIt == labelToIndex.end()) continue;
        {
            const auto& trueBlock = func.blocks[trueIt->second];
            const auto& falseBlock = func.blocks[falseIt->second];
            trueEdgeIsBody = !trueBlock.instrs.empty() &&
                             trueBlock.instrs.back().op == Op::Br &&
                             trueBlock.instrs.back().label == header.label;
            falseEdgeIsBody = !falseBlock.instrs.empty() &&
                              falseBlock.instrs.back().op == Op::Br &&
                              falseBlock.instrs.back().label == header.label;
        }
        if (trueEdgeIsBody == falseEdgeIsBody) continue;
        if (!trueEdgeIsBody) bodyKind = negateHeaderIntCompareKind(bodyKind);
        if (bodyKind != HeaderIntCompareKind::Lt) continue;

        std::string bodyLabel = trueEdgeIsBody ? condBr.label : condBr.strVal;
        std::string exitLabel = trueEdgeIsBody ? condBr.strVal : condBr.label;
        int bodyIdx = trueEdgeIsBody ? trueIt->second : falseIt->second;
        auto& body = func.blocks[bodyIdx];
        if (body.instrs.size() < 4) continue;
        if (body.instrs.back().op != Op::Br || body.instrs.back().label != header.label) continue;

        int preIdx = -1;
        if (headerIdx >= analysis.predecessors.size()) continue;
        for (int pred : analysis.predecessors[headerIdx]) {
            if (pred == bodyIdx) continue;
            if (preIdx >= 0) {
                preIdx = -1;
                break;
            }
            preIdx = pred;
        }
        if (preIdx < 0 || preIdx >= static_cast<int>(func.blocks.size())) continue;
        const auto& preBlock = func.blocks[preIdx];
        if (preBlock.instrs.empty() || preBlock.instrs.back().op != Op::Br ||
            preBlock.instrs.back().label != header.label) {
            continue;
        }
        bool sawZeroInitStore = false;
        for (const auto& instr : preBlock.instrs) {
            if (instr.op != Op::Store || instr.args.size() != 2 || instr.args[0] != indexAddr)
                continue;
            int32_t storedImm = 0;
            sawZeroInitStore = getConstIntImm(func, instr.args[1], storedImm) && storedImm == 0;
        }
        if (!sawZeroInitStore) continue;

        int baseReg = -1;
        int finalGepReg = -1;
        int nextIndexReg = -1;
        bool sawFillStore = false;
        int32_t fillByte = 0;
        bool valid = true;
        std::unordered_set<int> gepRegs;
        std::vector<Instr> addressPrefix;
        for (size_t i = 0; i + 1 < body.instrs.size(); ++i) {
            const auto& instr = body.instrs[i];
            switch (instr.op) {
            case Op::Add:
                if (instr.args.empty()) {
                    if (finalGepReg < 0) addressPrefix.push_back(instr);
                } else if (instr.args.size() == 2) {
                    if (regIsAddLoadExactAddrConst(func, instr.dest, indexAddr, 1)) {
                        if (nextIndexReg >= 0) valid = false;
                        nextIndexReg = instr.dest;
                    } else if (finalGepReg < 0) {
                        addressPrefix.push_back(instr);
                    }
                } else {
                    valid = false;
                }
                break;
            case Op::Mul:
                if (instr.args.size() != 2) valid = false;
                else if (finalGepReg < 0) addressPrefix.push_back(instr);
                break;
            case Op::Load:
                if (instr.args.size() != 1) valid = false;
                else if (finalGepReg < 0) addressPrefix.push_back(instr);
                break;
            case Op::GlobalAddr:
                if (finalGepReg < 0) addressPrefix.push_back(instr);
                break;
            case Op::Copy:
                if (instr.args.size() != 1) valid = false;
                else if (finalGepReg < 0) addressPrefix.push_back(instr);
                break;
            case Op::GEP:
                if (instr.args.size() != 2) {
                    valid = false;
                    break;
                }
                gepRegs.insert(instr.dest);
                {
                    bool indexGep = regIsLoadFromExactAddr(func, instr.args[1], indexAddr);
                    if (indexGep) {
                    if (finalGepReg >= 0) valid = false;
                        finalGepReg = instr.dest;
                        baseReg = instr.args[0];
                    } else if (finalGepReg < 0) {
                        addressPrefix.push_back(instr);
                    }
                }
                break;
            case Op::Store:
                if (instr.args.size() != 2) {
                    valid = false;
                    break;
                }
                if (instr.args[0] == indexAddr) {
                    if (!regIsAddLoadExactAddrConst(func, instr.args[1], indexAddr, 1))
                        valid = false;
                } else if (instr.args[0] == finalGepReg) {
                    int32_t storedImm = 0;
                    if (!getConstIntImm(func, instr.args[1], storedImm))
                        valid = false;
                    else if (!hasRepeatedBytePattern(storedImm, fillByte))
                        valid = false;
                    else
                        sawFillStore = true;
                } else {
                    valid = false;
                }
                break;
            default:
                valid = false;
                break;
            }
            if (!valid) break;
        }
        if (!valid || !sawFillStore || baseReg <= 0 || finalGepReg <= 0 || nextIndexReg <= 0)
            continue;

        std::unordered_map<int, int> clonedRegs;
        std::vector<Instr> memInstrs;
        for (auto instr : addressPrefix) {
            for (auto& arg : instr.args) {
                auto it = clonedRegs.find(arg);
                if (it != clonedRegs.end()) arg = it->second;
            }
            if (instr.dest > 0) {
                int oldDest = instr.dest;
                instr.dest = nextReg++;
                clonedRegs[oldDest] = instr.dest;
            }
            memInstrs.push_back(std::move(instr));
        }
        int zeroBaseReg = baseReg;
        auto baseIt = clonedRegs.find(baseReg);
        if (baseIt != clonedRegs.end()) zeroBaseReg = baseIt->second;

        Instr boundLoad;
        boundLoad.op = Op::Load;
        boundLoad.dest = nextReg++;
        boundLoad.args = {boundAddr};
        boundLoad.type = common::intTy();

        Instr four;
        four.op = Op::Add;
        four.dest = nextReg++;
        four.imm = 4;
        four.type = common::intTy();

        Instr byteCount;
        byteCount.op = Op::Mul;
        byteCount.dest = nextReg++;
        byteCount.args = {boundLoad.dest, four.dest};
        byteCount.type = common::intTy();

        Instr fillByteInstr;
        fillByteInstr.op = Op::Add;
        fillByteInstr.dest = nextReg++;
        fillByteInstr.imm = fillByte;
        fillByteInstr.type = common::intTy();

        Instr memsetInstr;
        memsetInstr.op = fillByte == 0 ? Op::MemZero : Op::MemSet;
        if (fillByte == 0) {
            memsetInstr.args = {zeroBaseReg, byteCount.dest};
        } else {
            memsetInstr.args = {zeroBaseReg, byteCount.dest, fillByteInstr.dest};
        }

        Instr br;
        br.op = Op::Br;
        br.label = exitLabel;

        BasicBlock memBlock;
        memBlock.label = "o1.memzero" + std::to_string(nextReg++);
        memInstrs.push_back(std::move(boundLoad));
        memInstrs.push_back(std::move(four));
        memInstrs.push_back(std::move(byteCount));
        if (fillByte != 0) memInstrs.push_back(std::move(fillByteInstr));
        memInstrs.push_back(std::move(memsetInstr));
        memInstrs.push_back(std::move(br));
        memBlock.instrs = std::move(memInstrs);

        if (condBr.label == bodyLabel) condBr.label = memBlock.label;
        else if (condBr.strVal == bodyLabel) condBr.strVal = memBlock.label;
        else continue;
        func.blocks.push_back(std::move(memBlock));
        break;
    }
}

static bool loopStepIsUnitAdd(const Function& func, int nextReg, int phiReg) {
    const Instr* def = findRegDef(func, nextReg).instr;
    if (!def || def->op != Op::Add || def->args.size() != 2) return false;
    int32_t lhsImm = 0;
    int32_t rhsImm = 0;
    bool lhsOne = getConstIntImm(func, def->args[0], lhsImm) && lhsImm == 1;
    bool rhsOne = getConstIntImm(func, def->args[1], rhsImm) && rhsImm == 1;
    return (lhsOne && def->args[1] == phiReg) || (rhsOne && def->args[0] == phiReg);
}

static bool isLoopFusionSetupInstr(const Instr& instr) {
    if (instr.op == Op::GlobalAddr && instr.dest > 0) return true;
    if ((instr.op == Op::Add || instr.op == Op::FAdd) && instr.dest > 0 && instr.args.empty())
        return true;
    return false;
}

static bool memoryRootKeyForAddr(const Function& func, int addrReg, std::string& key) {
    if (addrReg <= 0) return false;
    std::unordered_set<int> seen;
    int cur = addrReg;
    while (cur > 0 && seen.insert(cur).second) {
        RegDefInfo info = findRegDef(func, cur);
        const Instr* def = info.instr;
        if (def && def->op == Op::GEP && !def->args.empty()) {
            cur = def->args[0];
            continue;
        }
        if (def && def->op == Op::GlobalAddr) {
            key = "g:" + def->strVal;
            return true;
        }
        if (def && def->op == Op::Alloca) {
            key = "a:" + std::to_string(cur);
            return true;
        }
        if (isFunctionParamReg(func, cur)) {
            key = "p:" + std::to_string(cur);
            return true;
        }
        return false;
    }
    return false;
}

struct LoopFusionMemoryRoots {
    std::unordered_set<std::string> reads;
    std::unordered_set<std::string> writes;
};

static bool collectSimpleLoopFusionMemoryRoots(
    const Function& func,
    const BasicBlock& body,
    LoopFusionMemoryRoots& roots
) {
    if (body.instrs.empty()) return false;
    for (size_t i = 0; i < body.instrs.size(); ++i) {
        const auto& instr = body.instrs[i];
        bool isTail = i + 1 == body.instrs.size();
        if (isTail) return instr.op == Op::Br;

        switch (instr.op) {
        case Op::Load:
            if (instr.args.size() != 1) return false;
            {
                std::string key;
                if (!memoryRootKeyForAddr(func, instr.args[0], key)) return false;
                roots.reads.insert(std::move(key));
            }
            break;
        case Op::Store:
            if (instr.args.size() != 2) return false;
            {
                std::string key;
                if (!memoryRootKeyForAddr(func, instr.args[0], key)) return false;
                roots.writes.insert(std::move(key));
            }
            break;
        case Op::GEP:
        case Op::GlobalAddr:
            break;
        case Op::Add:
        case Op::Sub:
        case Op::Mul:
        case Op::SDiv:
        case Op::SRem:
        case Op::SMul64RemConst:
        case Op::ShiftRemAdd:
        case Op::And:
        case Op::Or:
        case Op::Xor:
        case Op::Not:
        case Op::Copy:
        case Op::IEq:
        case Op::INe:
        case Op::ILt:
        case Op::ILe:
        case Op::IGt:
        case Op::IGe:
        case Op::SIToFP:
        case Op::FPToSI:
            break;
        default:
            return false;
        }
    }
    return false;
}

static bool loopFusionMemoryIndependent(
    const LoopFusionMemoryRoots& first,
    const LoopFusionMemoryRoots& second
) {
    for (const auto& key : first.writes) {
        if (second.reads.count(key) || second.writes.count(key)) return false;
    }
    for (const auto& key : first.reads) {
        if (second.writes.count(key)) return false;
    }
    return true;
}

static bool fuseAdjacentSameBoundSimpleLoops(Function& func) {
    if (func.blocks.empty()) return false;

    auto labelToIndex = buildLabelToIndex(func);
    for (size_t firstHeaderIdx = 0; firstHeaderIdx < func.blocks.size(); ++firstHeaderIdx) {
        DynamicForwardLoopGuardMatch first;
        if (!matchDynamicStrictForwardLoopGuard(func, firstHeaderIdx, labelToIndex, first)) continue;
        if (!first.indexPhi || !loopStepIsUnitAdd(func, first.nextIndexReg, first.indexPhi->dest))
            continue;
        int32_t firstInit = 0;
        if (!getConstIntImm(func, first.initIndexReg, firstInit) || firstInit != 0) continue;

        auto firstPreIt = labelToIndex.find(first.preheaderLabel);
        auto firstExitIt = labelToIndex.find(first.exitLabel);
        if (firstPreIt == labelToIndex.end() || firstExitIt == labelToIndex.end()) continue;
        int firstPreIdx = firstPreIt->second;
        int betweenIdx = firstExitIt->second;
        if (firstPreIdx < 0 || betweenIdx < 0 ||
            firstPreIdx >= static_cast<int>(func.blocks.size()) ||
            betweenIdx >= static_cast<int>(func.blocks.size())) {
            continue;
        }
        auto& firstPre = func.blocks[firstPreIdx];
        auto& between = func.blocks[betweenIdx];
        if (firstPre.instrs.empty() || firstPre.instrs.back().op != Op::Br ||
            firstPre.instrs.back().label != func.blocks[firstHeaderIdx].label) {
            continue;
        }
        if (between.instrs.empty() || between.instrs.back().op != Op::Br) continue;

        bool setupSafe = true;
        for (size_t i = 0; i + 1 < between.instrs.size(); ++i) {
            if (!isLoopFusionSetupInstr(between.instrs[i])) {
                setupSafe = false;
                break;
            }
        }
        if (!setupSafe) continue;

        auto secondHeaderIt = labelToIndex.find(between.instrs.back().label);
        if (secondHeaderIt == labelToIndex.end()) continue;
        int secondHeaderIdx = secondHeaderIt->second;
        DynamicForwardLoopGuardMatch second;
        if (!matchDynamicStrictForwardLoopGuard(func, secondHeaderIdx, labelToIndex, second)) continue;
        if (second.preheaderLabel != first.exitLabel) continue;
        if (!second.indexPhi || !loopStepIsUnitAdd(func, second.nextIndexReg, second.indexPhi->dest))
            continue;
        int32_t secondInit = 0;
        if (!getConstIntImm(func, second.initIndexReg, secondInit) || secondInit != 0) continue;
        if (first.boundReg != second.boundReg) continue;

        auto& firstHeader = func.blocks[firstHeaderIdx];
        auto& secondHeader = func.blocks[secondHeaderIdx];
        auto& firstBody = func.blocks[first.bodyIdx];
        auto& secondBody = func.blocks[second.bodyIdx];
        if (firstBody.instrs.empty() || secondBody.instrs.empty()) continue;
        if (firstBody.instrs.back().op != Op::Br || firstBody.instrs.back().label != firstHeader.label)
            continue;
        if (secondBody.instrs.back().op != Op::Br || secondBody.instrs.back().label != secondHeader.label)
            continue;

        LoopFusionMemoryRoots firstMem;
        LoopFusionMemoryRoots secondMem;
        if (!collectSimpleLoopFusionMemoryRoots(func, firstBody, firstMem)) continue;
        if (!collectSimpleLoopFusionMemoryRoots(func, secondBody, secondMem)) continue;
        if (!loopFusionMemoryIndependent(firstMem, secondMem)) continue;

        int firstStepPos = -1;
        for (size_t i = 0; i + 1 < firstBody.instrs.size(); ++i) {
            if (firstBody.instrs[i].dest == first.nextIndexReg) {
                firstStepPos = static_cast<int>(i);
                break;
            }
        }
        if (firstStepPos < 0) continue;

        std::vector<Instr> setupInstrs;
        setupInstrs.reserve(between.instrs.size());
        for (size_t i = 0; i + 1 < between.instrs.size(); ++i) {
            setupInstrs.push_back(std::move(between.instrs[i]));
        }
        between.instrs.erase(between.instrs.begin(), between.instrs.end() - 1);
        auto firstPreInsert = firstPre.instrs.end() - 1;
        for (auto& instr : setupInstrs) {
            firstPreInsert = firstPre.instrs.insert(firstPreInsert, std::move(instr));
            ++firstPreInsert;
        }

        std::vector<Instr> clonedSecondBody;
        for (size_t i = 0; i + 1 < secondBody.instrs.size(); ++i) {
            Instr instr = secondBody.instrs[i];
            if (instr.dest == second.nextIndexReg &&
                loopStepIsUnitAdd(func, second.nextIndexReg, second.indexPhi->dest)) {
                continue;
            }
            for (auto& arg : instr.args) {
                if (arg == second.indexPhi->dest) arg = first.indexPhi->dest;
            }
            clonedSecondBody.push_back(std::move(instr));
        }
        auto firstBodyInsert = firstBody.instrs.begin() + firstStepPos;
        for (auto& instr : clonedSecondBody) {
            firstBodyInsert = firstBody.instrs.insert(firstBodyInsert, std::move(instr));
            ++firstBodyInsert;
        }

        auto& firstTail = firstHeader.instrs.back();
        if (firstTail.op != Op::CondBr) continue;
        if (firstTail.label == first.exitLabel) firstTail.label = second.exitLabel;
        else if (firstTail.strVal == first.exitLabel) firstTail.strVal = second.exitLabel;
        else continue;

        pruneUnreachableBlocks(func);
        return true;
    }
    return false;
}

static bool reduceOneLinearLoopGep(Function& func) {
    if (func.blocks.empty()) return false;
    auto labelToIndex = buildLabelToIndex(func);
    auto analysis = analyzeFunctionCFG(func);
    int nextReg = nextVirtualReg(func);

    auto getPositiveConstImm = [&](int reg, int32_t& value) -> bool {
        if (!getConstIntImm(func, reg, value) || value <= 0) return false;
        return true;
    };
    auto regAvailableAtBlock = [&](int reg, int blockIdx) -> bool {
        if (reg <= 0) return false;
        RegDefInfo info = findRegDef(func, reg);
        if (!info.instr) return false;
        if (info.block == blockIdx) return true;
        if (blockIdx >= 0 && blockIdx < static_cast<int>(analysis.dominators.size()) &&
            analysis.dominators[blockIdx].count(info.block)) {
            return true;
        }
        return false;
    };
    auto matchAffineIndex = [&](int reg, int currentIndexReg, int preIdx, int& invariantReg) -> bool {
        invariantReg = -1;
        if (reg == currentIndexReg) return true;
        const Instr* def = findRegDef(func, reg).instr;
        if (!def || def->op != Op::Add || def->args.size() != 2) return false;
        if (def->args[0] == currentIndexReg && regAvailableAtBlock(def->args[1], preIdx)) {
            invariantReg = def->args[1];
            return true;
        }
        if (def->args[1] == currentIndexReg && regAvailableAtBlock(def->args[0], preIdx)) {
            invariantReg = def->args[0];
            return true;
        }
        return false;
    };
    auto matchSCEVAffineIndex = [&](int reg, const LoopDescriptor& loop, int& invariantReg) -> bool {
        invariantReg = -1;
        if (reg == loop.index_phi_reg) return true;
        AffineExprLite affine;
        if (!tryBuildAffineExprLite(func, analysis, loop, reg, affine)) return false;
        if (affine.iv_coeff != 1 || affine.invariant_terms != 1 || affine.const_offset != 0) return false;

        const Instr* def = findRegDef(func, reg).instr;
        if (!def || def->op != Op::Add || def->args.size() != 2) return false;
        AffineExprLite lhs;
        AffineExprLite rhs;
        bool lhsOk = tryBuildAffineExprLite(func, analysis, loop, def->args[0], lhs);
        bool rhsOk = tryBuildAffineExprLite(func, analysis, loop, def->args[1], rhs);
        if (!lhsOk || !rhsOk) return false;
        if (lhs.iv_coeff == 1 && lhs.invariant_terms == 0 && lhs.const_offset == 0 &&
            rhs.iv_coeff == 0 && rhs.invariant_terms == 1 && rhs.const_offset == 0) {
            invariantReg = def->args[1];
            return true;
        }
        if (rhs.iv_coeff == 1 && rhs.invariant_terms == 0 && rhs.const_offset == 0 &&
            lhs.iv_coeff == 0 && lhs.invariant_terms == 1 && lhs.const_offset == 0) {
            invariantReg = def->args[0];
            return true;
        }
        return false;
    };

    auto canonicalLoops = collectCanonicalLoops(func, analysis);
    for (size_t headerIdx = 0; headerIdx < func.blocks.size(); ++headerIdx) {
        ForwardLoopGuardMatch guard;
        if (!matchForwardLoopGuard(func, headerIdx, labelToIndex, guard)) continue;

        LoopDescriptor loop;
        bool hasLoopDescriptor = false;
        for (const auto& candidateLoop : canonicalLoops) {
            if (candidateLoop.header_idx == static_cast<int>(headerIdx)) {
                loop = candidateLoop;
                hasLoopDescriptor = true;
                break;
            }
        }

        auto& header = func.blocks[headerIdx];
        size_t phiPos = guard.phiPos;
        auto& body = func.blocks[guard.bodyIdx];
        if (body.instrs.empty() || body.instrs.back().op != Op::Br || body.instrs.back().label != header.label)
            continue;

        int nextIndexReg = guard.nextIndexReg;
        int initIndexReg = guard.initIndexReg;
        const Instr* initDef = findRegDef(func, initIndexReg).instr;
        if (!initDef || initDef->op != Op::Add || !initDef->args.empty()) continue;
        int32_t initIndexImm = initDef->imm;

        auto preIt = labelToIndex.find(guard.preheaderLabel);
        if (preIt == labelToIndex.end()) continue;
        int preIdx = preIt->second;
        auto& preBlock = func.blocks[preIdx];
        if (preBlock.instrs.empty()) continue;

        int stepReg = -1, currentIndexReg = -1;
        int32_t stepImm = 0;
        bool validBody = true;
        for (const auto& instr : body.instrs) {
            if (instr.op == Op::Add && instr.args.size() == 2) {
                if (instr.dest == nextIndexReg) {
                    int32_t leftImm = 0;
                    int32_t rightImm = 0;
                    bool leftIsStep = getPositiveConstImm(instr.args[0], leftImm);
                    bool rightIsStep = getPositiveConstImm(instr.args[1], rightImm);
                    if (leftIsStep == rightIsStep) {
                        validBody = false;
                        break;
                    }
                    int candidateStepReg = leftIsStep ? instr.args[0] : instr.args[1];
                    int candidateIndexReg = leftIsStep ? instr.args[1] : instr.args[0];
                    int32_t candidateStepImm = leftIsStep ? leftImm : rightImm;
                    if (stepReg >= 0 &&
                        (candidateStepReg != stepReg || candidateIndexReg != currentIndexReg ||
                         candidateStepImm != stepImm)) {
                        validBody = false;
                        break;
                    }
                    stepReg = candidateStepReg;
                    currentIndexReg = candidateIndexReg;
                    stepImm = candidateStepImm;
                }
            }
        }
        if (!validBody || stepReg < 0 || stepImm <= 0 || currentIndexReg < 0) continue;

        std::vector<LinearGepCandidate> candidates;
        std::unordered_set<int> seenGepRegs;
        std::unordered_set<int> seenRootBaseRegs;
        std::unordered_map<int, size_t> candidateIndexByGepReg;
        for (const auto& instr : body.instrs) {
            if (instr.op != Op::GEP || instr.args.size() != 2) continue;
            if (!seenGepRegs.insert(instr.dest).second) {
                validBody = false;
                break;
            }

            int invariantIndexReg = -1;
            if ((hasLoopDescriptor && matchSCEVAffineIndex(instr.args[1], loop, invariantIndexReg)) ||
                matchAffineIndex(instr.args[1], currentIndexReg, preIdx, invariantIndexReg)) {
                if (!seenRootBaseRegs.insert(instr.args[0]).second) {
                    validBody = false;
                    break;
                }
                candidateIndexByGepReg[instr.dest] = candidates.size();
                candidates.push_back({instr.args[0], instr.dest, -1, -1, invariantIndexReg, false});
                continue;
            }

            auto parentIt = candidateIndexByGepReg.find(instr.args[0]);
            if (parentIt == candidateIndexByGepReg.end()) continue;

            RegDefInfo offsetInfo = findRegDef(func, instr.args[1]);
            if (!offsetInfo.instr || offsetInfo.block != preIdx) continue;

            if (instr.args[1] == currentIndexReg) {
                validBody = false;
                break;
            }

            candidateIndexByGepReg[instr.dest] = candidates.size();
            candidates.push_back(
                {-1, instr.dest, instr.args[0], instr.args[1], -1, true}
            );
        }
        if (!validBody || candidates.empty()) continue;

        std::vector<Instr> preheaderPrep;
        std::vector<Instr> addrPhis;
        std::vector<Instr> stepInstrs;
        std::unordered_map<int, int> replacements;
        std::unordered_map<int, int> startAddrRegs;

        for (const auto& candidate : candidates) {
            int initAddrReg = -1;
            if (!candidate.isLayered) {
                RegDefInfo baseInfo = findRegDef(func, candidate.baseReg);
                const Instr* baseDef = baseInfo.instr;
                int baseDefBlock = baseInfo.block;
                int availableBaseReg = candidate.baseReg;
                if (!baseDef && !isFunctionParamReg(func, candidate.baseReg)) {
                    validBody = false;
                    break;
                }
                if (baseDefBlock != preIdx) {
                    if (isFunctionParamReg(func, candidate.baseReg)) {
                        availableBaseReg = candidate.baseReg;
                        initAddrReg = availableBaseReg;
                    } else if (baseDefBlock >= 0 && analysis.dominators[preIdx].count(baseDefBlock)) {
                        initAddrReg = availableBaseReg;
                    } else if (baseDef->op == Op::GlobalAddr) {
                        Instr clonedBase;
                        clonedBase.op = Op::GlobalAddr;
                        clonedBase.dest = nextReg++;
                        clonedBase.strVal = baseDef->strVal;
                        availableBaseReg = clonedBase.dest;
                        initAddrReg = availableBaseReg;
                        preheaderPrep.push_back(std::move(clonedBase));
                    } else {
                        validBody = false;
                        break;
                    }
                }
                if (initAddrReg < 0) initAddrReg = availableBaseReg;
                int rootIndexReg = -1;
                if (candidate.invariantIndexReg > 0) {
                    if (initIndexImm == 0) {
                        rootIndexReg = candidate.invariantIndexReg;
                    } else {
                        Instr startIndex;
                        startIndex.op = Op::Add;
                        startIndex.dest = nextReg++;
                        startIndex.args = {candidate.invariantIndexReg, initIndexReg};
                        startIndex.type = common::intTy();
                        rootIndexReg = startIndex.dest;
                        preheaderPrep.push_back(startIndex);
                    }
                } else if (initIndexImm != 0) {
                    rootIndexReg = initIndexReg;
                }
                if (rootIndexReg > 0) {
                    Instr initAddr;
                    initAddr.op = Op::GEP;
                    initAddr.dest = nextReg++;
                    initAddr.args = {availableBaseReg, rootIndexReg};
                    initAddr.type = common::ptrTy();
                    initAddrReg = initAddr.dest;
                    preheaderPrep.push_back(initAddr);
                }
            } else {
                auto parentStartIt = startAddrRegs.find(candidate.parentGepReg);
                if (parentStartIt == startAddrRegs.end()) {
                    validBody = false;
                    break;
                }

                Instr initAddr;
                initAddr.op = Op::GEP;
                initAddr.dest = nextReg++;
                initAddr.args = {parentStartIt->second, candidate.offsetReg};
                initAddr.type = common::ptrTy();
                initAddrReg = initAddr.dest;
                preheaderPrep.push_back(initAddr);
            }

            int addrPhiReg = nextReg++;
            int nextAddrReg = nextReg++;

            Instr addrPhi;
            addrPhi.op = Op::Phi;
            addrPhi.dest = addrPhiReg;
            addrPhi.type = common::ptrTy();
            addrPhi.args = {initAddrReg, nextAddrReg};
            addrPhi.phi_labels = {guard.preheaderLabel, body.label};
            addrPhis.push_back(addrPhi);

            Instr stepInstr;
            stepInstr.op = Op::GEP;
            stepInstr.dest = nextAddrReg;
            stepInstr.args = {addrPhiReg, stepReg};
            stepInstr.type = common::ptrTy();
            stepInstrs.push_back(stepInstr);

            replacements[candidate.gepReg] = addrPhiReg;
            startAddrRegs[candidate.gepReg] = initAddrReg;
        }
        if (!validBody) continue;

        if (!preheaderPrep.empty()) {
            preBlock.instrs.insert(
                preBlock.instrs.end() - 1,
                std::make_move_iterator(preheaderPrep.begin()),
                std::make_move_iterator(preheaderPrep.end())
            );
        }

        std::vector<Instr> rewrittenBody;
        rewrittenBody.reserve(body.instrs.size() + stepInstrs.size());

        for (auto instr : body.instrs) {
            if (instr.op == Op::GEP && replacements.count(instr.dest)) continue;
            for (auto& arg : instr.args) {
                auto it = replacements.find(arg);
                if (it != replacements.end()) arg = it->second;
            }
            if (instr.op == Op::Br && instr.label == header.label) {
                for (const auto& stepInstr : stepInstrs) {
                    rewrittenBody.push_back(stepInstr);
                }
            }
            rewrittenBody.push_back(std::move(instr));
        }

        header.instrs.insert(
            header.instrs.begin() + static_cast<std::ptrdiff_t>(phiPos + 1),
            std::make_move_iterator(addrPhis.begin()),
            std::make_move_iterator(addrPhis.end())
        );
        body.instrs = std::move(rewrittenBody);
        return true;
    }
    return false;
}

static bool reduceOneMemoryLinearLoopGep(Function& func) {
    if (func.blocks.empty()) return false;

    auto labelToIndex = buildLabelToIndex(func);
    auto analysis = analyzeFunctionCFG(func);
    int nextReg = nextVirtualReg(func);

    auto reachesWithoutHeader = [&](int header, int start, int target) {
        std::vector<char> seen(func.blocks.size(), 0);
        std::vector<int> worklist = {start};
        seen[start] = 1;
        while (!worklist.empty()) {
            int cur = worklist.back();
            worklist.pop_back();
            if (cur == target) return true;
            for (int succ : analysis.successors[cur]) {
                if (succ == header) continue;
                if (!seen[succ]) {
                    seen[succ] = 1;
                    worklist.push_back(succ);
                }
            }
        }
        return false;
    };

    auto scalarLoadAddr = [&](int reg, int& addrReg) -> bool {
        const Instr* def = findRegDef(func, reg).instr;
        if (!def || def->op != Op::Load || def->args.size() != 1 || def->type.isArray()) {
            return false;
        }
        addrReg = def->args[0];
        return true;
    };

    auto findIndexAddrInCond = [&](int condReg, int headerIdx, int& indexAddr) -> bool {
        RegDefInfo condInfo = findRegDef(func, condReg);
        if (!condInfo.instr || condInfo.block != headerIdx) return false;
        const Instr& cond = *condInfo.instr;
        switch (cond.op) {
        case Op::IEq:
        case Op::INe:
        case Op::ILt:
        case Op::ILe:
        case Op::IGt:
        case Op::IGe:
            break;
        default:
            return false;
        }
        int lhsAddr = -1;
        int rhsAddr = -1;
        bool lhsLoad = cond.args.size() == 2 && scalarLoadAddr(cond.args[0], lhsAddr);
        bool rhsLoad = cond.args.size() == 2 && scalarLoadAddr(cond.args[1], rhsAddr);
        if (lhsLoad == rhsLoad) return false;
        indexAddr = lhsLoad ? lhsAddr : rhsAddr;
        return true;
    };

    auto findLastPreheaderStore = [&](int preIdx, int indexAddr, int& initValue) -> bool {
        initValue = -1;
        const auto& preBlock = func.blocks[preIdx];
        for (const auto& instr : preBlock.instrs) {
            if (instr.op == Op::Store && instr.args.size() == 2 &&
                instr.args[0] == indexAddr && !instr.type.isArray()) {
                initValue = instr.args[1];
            }
        }
        return initValue > 0;
    };

    auto matchStepStore = [&](const BasicBlock& body,
                              int indexAddr,
                              int& updatePos,
                              int& stepReg,
                              int32_t& stepImm) -> bool {
        updatePos = -1;
        int updateValue = -1;
        for (size_t i = 0; i < body.instrs.size(); ++i) {
            const auto& instr = body.instrs[i];
            if (instr.op != Op::Store || instr.args.size() != 2 ||
                instr.args[0] != indexAddr || instr.type.isArray()) {
                continue;
            }
            if (updatePos >= 0) return false;
            updatePos = static_cast<int>(i);
            updateValue = instr.args[1];
        }
        if (updatePos < 0) return false;

        const Instr* updateDef = findRegDef(func, updateValue).instr;
        if (!updateDef || updateDef->op != Op::Add || updateDef->args.size() != 2) return false;

        int32_t lhsImm = 0;
        int32_t rhsImm = 0;
        bool lhsStep = getConstIntImm(func, updateDef->args[0], lhsImm) && lhsImm > 0;
        bool rhsStep = getConstIntImm(func, updateDef->args[1], rhsImm) && rhsImm > 0;
        if (lhsStep == rhsStep) return false;

        int indexLoadReg = lhsStep ? updateDef->args[1] : updateDef->args[0];
        int actualAddr = -1;
        if (!scalarLoadAddr(indexLoadReg, actualAddr) || actualAddr != indexAddr) return false;

        stepReg = lhsStep ? updateDef->args[0] : updateDef->args[1];
        stepImm = lhsStep ? lhsImm : rhsImm;
        return true;
    };

    struct MemoryLinearGepCandidate {
        int baseReg = -1;
        int gepReg = -1;
    };

    for (size_t headerIdx = 0; headerIdx < func.blocks.size(); ++headerIdx) {
        const auto& header = func.blocks[headerIdx];
        if (header.instrs.empty()) continue;
        const Instr& condBr = header.instrs.back();
        if (condBr.op != Op::CondBr || condBr.args.size() != 1) continue;

        const auto& preds = analysis.predecessors[headerIdx];
        if (preds.size() != 2) continue;
        int preIdx = -1;
        int latchIdx = -1;
        for (int pred : preds) {
            if (pred != static_cast<int>(headerIdx) &&
                analysis.dominators[pred].count(static_cast<int>(headerIdx))) {
                latchIdx = pred;
            } else {
                preIdx = pred;
            }
        }
        if (preIdx < 0 || latchIdx < 0) continue;

        int bodyIdx = -1;
        for (int succ : analysis.successors[headerIdx]) {
            if (reachesWithoutHeader(static_cast<int>(headerIdx), succ, latchIdx)) {
                if (bodyIdx >= 0) {
                    bodyIdx = -1;
                    break;
                }
                bodyIdx = succ;
            }
        }
        if (bodyIdx < 0 || bodyIdx != latchIdx) continue;

        auto& body = func.blocks[bodyIdx];
        if (body.instrs.empty() || body.instrs.back().op != Op::Br ||
            body.instrs.back().label != header.label) {
            continue;
        }

        int indexAddr = -1;
        if (!findIndexAddrInCond(condBr.args[0], static_cast<int>(headerIdx), indexAddr)) continue;

        int initValue = -1;
        if (!findLastPreheaderStore(preIdx, indexAddr, initValue)) continue;

        int updatePos = -1;
        int stepReg = -1;
        int32_t stepImm = 0;
        if (!matchStepStore(body, indexAddr, updatePos, stepReg, stepImm)) continue;

        std::vector<MemoryLinearGepCandidate> candidates;
        std::unordered_set<int> seenGepRegs;
        bool valid = true;
        for (int i = 0; i < updatePos; ++i) {
            const auto& instr = body.instrs[i];
            if (instr.op != Op::GEP || instr.args.size() != 2) continue;
            if (!seenGepRegs.insert(instr.dest).second) {
                valid = false;
                break;
            }
            int actualAddr = -1;
            if (!scalarLoadAddr(instr.args[1], actualAddr) || actualAddr != indexAddr) continue;
            candidates.push_back({instr.args[0], instr.dest});
        }
        if (!valid || candidates.empty()) continue;

        std::vector<Instr> preheaderPrep;
        std::vector<Instr> addrPhis;
        std::vector<Instr> stepInstrs;
        std::unordered_map<int, int> replacements;

        for (const auto& candidate : candidates) {
            RegDefInfo baseInfo = findRegDef(func, candidate.baseReg);
            const Instr* baseDef = baseInfo.instr;
            if (!baseDef) {
                valid = false;
                break;
            }

            int availableBaseReg = candidate.baseReg;
            if (baseInfo.block != preIdx) {
                if (baseInfo.block >= 0 && analysis.dominators[preIdx].count(baseInfo.block)) {
                    availableBaseReg = candidate.baseReg;
                } else if (baseDef->op == Op::GlobalAddr) {
                    Instr clonedBase;
                    clonedBase.op = Op::GlobalAddr;
                    clonedBase.dest = nextReg++;
                    clonedBase.strVal = baseDef->strVal;
                    availableBaseReg = clonedBase.dest;
                    preheaderPrep.push_back(std::move(clonedBase));
                } else {
                    valid = false;
                    break;
                }
            }

            int initAddrReg = availableBaseReg;
            int32_t initImm = 0;
            if (!(getConstIntImm(func, initValue, initImm) && initImm == 0)) {
                Instr initAddr;
                initAddr.op = Op::GEP;
                initAddr.dest = nextReg++;
                initAddr.args = {availableBaseReg, initValue};
                initAddr.type = common::ptrTy();
                initAddrReg = initAddr.dest;
                preheaderPrep.push_back(std::move(initAddr));
            }

            int addrPhiReg = nextReg++;
            int nextAddrReg = nextReg++;

            Instr addrPhi;
            addrPhi.op = Op::Phi;
            addrPhi.dest = addrPhiReg;
            addrPhi.type = common::ptrTy();
            addrPhi.args = {initAddrReg, nextAddrReg};
            addrPhi.phi_labels = {func.blocks[preIdx].label, body.label};
            addrPhis.push_back(std::move(addrPhi));

            Instr stepInstr;
            stepInstr.op = Op::GEP;
            stepInstr.dest = nextAddrReg;
            stepInstr.args = {addrPhiReg, stepReg};
            stepInstr.type = common::ptrTy();
            stepInstrs.push_back(std::move(stepInstr));

            replacements[candidate.gepReg] = addrPhiReg;
        }
        if (!valid) continue;

        auto& preBlock = func.blocks[preIdx];
        if (!preheaderPrep.empty()) {
            preBlock.instrs.insert(
                preBlock.instrs.end() - 1,
                std::make_move_iterator(preheaderPrep.begin()),
                std::make_move_iterator(preheaderPrep.end())
            );
        }

        std::vector<Instr> rewrittenBody;
        rewrittenBody.reserve(body.instrs.size() + stepInstrs.size());
        for (auto instr : body.instrs) {
            if (instr.op == Op::GEP && replacements.count(instr.dest)) continue;
            for (auto& arg : instr.args) {
                auto it = replacements.find(arg);
                if (it != replacements.end()) arg = it->second;
            }
            if (instr.op == Op::Br && instr.label == header.label) {
                for (const auto& stepInstr : stepInstrs) rewrittenBody.push_back(stepInstr);
            }
            rewrittenBody.push_back(std::move(instr));
        }

        auto& headerBlock = func.blocks[headerIdx];
        headerBlock.instrs.insert(
            headerBlock.instrs.begin(),
            std::make_move_iterator(addrPhis.begin()),
            std::make_move_iterator(addrPhis.end())
        );
        body.instrs = std::move(rewrittenBody);
        return true;
    }

    return false;
}

static void reduceLinearLoopGeps(Function& func) {
    if (func.blocks.empty()) return;
    for (const auto& block : func.blocks) {
        for (const auto& instr : block.instrs) {
            if (instr.op == Op::Call || instr.op == Op::SysYCall) return;
        }
    }

    constexpr int kMaxLinearGepReductionRounds = 8;
    for (int round = 0; round < kMaxLinearGepReductionRounds; ++round) {
        if (reduceOneLinearLoopGep(func)) continue;
        if (reduceOneMemoryLinearLoopGep(func)) continue;
        break;
    }
}

static bool isSimpleLoopInvariantInstr(const Instr& instr) {
    if (instr.dest <= 0) return false;
    switch (instr.op) {
    case Op::Copy:
        return instr.args.size() == 1;
    case Op::Add:
        return instr.args.empty() || instr.args.size() == 2;
    case Op::Sub:
        return instr.args.size() == 1 || instr.args.size() == 2;
    case Op::Mul:
    case Op::SMul64RemConst:
    case Op::ShiftRemAdd:
    case Op::IEq:
    case Op::INe:
    case Op::ILt:
    case Op::ILe:
    case Op::IGt:
    case Op::IGe:
    case Op::GEP:
        return instr.args.size() == 2;
    default:
        return false;
    }
}

static void hoistSimpleLoopInvariantComputations(Function& func) {
    if (func.blocks.empty()) return;

    auto analysis = analyzeFunctionCFG(func);
    std::unordered_set<int> paramRegs(func.paramRegs.begin(), func.paramRegs.end());
    std::unordered_set<int> definedRegs;
    for (const auto& block : func.blocks) {
        for (const auto& instr : block.instrs) {
            if (instr.dest > 0) definedRegs.insert(instr.dest);
        }
    }

    auto reachesWithoutHeader = [&](int header, int start, int target) {
        std::vector<char> seen(func.blocks.size(), 0);
        std::vector<int> worklist = {start};
        seen[start] = 1;
        while (!worklist.empty()) {
            int cur = worklist.back();
            worklist.pop_back();
            if (cur == target) return true;
            for (int succ : analysis.successors[cur]) {
                if (succ == header) continue;
                if (!seen[succ]) {
                    seen[succ] = 1;
                    worklist.push_back(succ);
                }
            }
        }
        return false;
    };

    for (size_t header = 0; header < func.blocks.size(); ++header) {
        const auto& preds = analysis.predecessors[header];
        if (preds.size() < 2) continue;

        std::vector<int> latches;
        int preheader = -1;
        for (int pred : preds) {
            if (pred != static_cast<int>(header) &&
                analysis.dominators[pred].count(static_cast<int>(header))) {
                latches.push_back(pred);
            } else {
                if (preheader >= 0) {
                    preheader = -1;
                    break;
                }
                preheader = pred;
            }
        }
        if (preheader < 0 || latches.empty()) continue;

        bool validLatchSet = true;
        for (int latch : latches) {
            if (analysis.successors[latch].size() != 1 ||
                analysis.successors[latch][0] != static_cast<int>(header)) {
                validLatchSet = false;
                break;
            }
        }
        if (!validLatchSet) continue;

        const auto& succs = analysis.successors[header];
        if (succs.size() != 2) continue;

        int bodyEntry = -1;
        for (int succ : succs) {
            bool reachesLatch = false;
            for (int latch : latches) {
                if (reachesWithoutHeader(static_cast<int>(header), succ, latch)) {
                    reachesLatch = true;
                    break;
                }
            }
            if (reachesLatch) {
                if (bodyEntry >= 0) {
                    bodyEntry = -1;
                    break;
                }
                bodyEntry = succ;
            }
        }
        if (bodyEntry < 0) continue;
        if (analysis.predecessors[bodyEntry].size() != 1 ||
            analysis.predecessors[bodyEntry][0] != static_cast<int>(header)) {
            continue;
        }

        std::vector<char> inRegion(func.blocks.size(), 0);
        std::vector<int> regionBlocks;
        {
            std::vector<int> worklist = {bodyEntry};
            inRegion[bodyEntry] = 1;
            while (!worklist.empty()) {
                int cur = worklist.back();
                worklist.pop_back();
                regionBlocks.push_back(cur);
                for (int succ : analysis.successors[cur]) {
                    if (succ == static_cast<int>(header)) continue;
                    bool reachesLatch = false;
                    for (int latch : latches) {
                        if (reachesWithoutHeader(static_cast<int>(header), succ, latch)) {
                            reachesLatch = true;
                            break;
                        }
                    }
                    if (reachesLatch && !inRegion[succ]) {
                        inRegion[succ] = 1;
                        worklist.push_back(succ);
                    }
                }
            }
        }
        std::sort(regionBlocks.begin(), regionBlocks.end());

        std::unordered_set<int> loopDefs;
        for (const auto& instr : func.blocks[header].instrs) {
            if (instr.dest > 0) loopDefs.insert(instr.dest);
        }
        for (int blockIndex : regionBlocks) {
            for (const auto& instr : func.blocks[blockIndex].instrs) {
                if (instr.dest > 0) loopDefs.insert(instr.dest);
            }
        }

        std::unordered_set<int> hoistedRegs;
        bool changed = true;
        while (changed) {
            changed = false;
            for (int blockIndex : regionBlocks) {
                for (const auto& instr : func.blocks[blockIndex].instrs) {
                    if (!isSimpleLoopInvariantInstr(instr) || hoistedRegs.count(instr.dest)) continue;

                    bool operandsInvariant = true;
                    for (int arg : instr.args) {
                        if (arg <= 0) continue;
                        if (!definedRegs.count(arg) && !paramRegs.count(arg) &&
                            !hoistedRegs.count(arg)) {
                            operandsInvariant = false;
                            break;
                        }
                        if (!loopDefs.count(arg)) continue;
                        if (!hoistedRegs.count(arg)) {
                            operandsInvariant = false;
                            break;
                        }
                    }
                    if (!operandsInvariant) continue;
                    hoistedRegs.insert(instr.dest);
                    changed = true;
                }
            }
        }
        if (hoistedRegs.empty()) continue;

        std::unordered_map<int, Instr> hoistedByReg;
        std::vector<int> encounterOrder;
        for (int blockIndex : regionBlocks) {
            for (const auto& instr : func.blocks[blockIndex].instrs) {
                if (!hoistedRegs.count(instr.dest)) continue;
                hoistedByReg[instr.dest] = instr;
                encounterOrder.push_back(instr.dest);
            }
        }

        for (int blockIndex : regionBlocks) {
            auto& block = func.blocks[blockIndex];
            std::vector<Instr> kept;
            kept.reserve(block.instrs.size());
            for (auto& instr : block.instrs) {
                if (hoistedRegs.count(instr.dest)) continue;
                kept.push_back(std::move(instr));
            }
            block.instrs = std::move(kept);
        }

        std::vector<Instr> orderedHoisted;
        orderedHoisted.reserve(encounterOrder.size());
        std::unordered_set<int> emitted;
        while (emitted.size() < hoistedByReg.size()) {
            bool progressed = false;
            for (int reg : encounterOrder) {
                if (emitted.count(reg)) continue;
                const auto& instr = hoistedByReg.at(reg);
                bool depsReady = true;
                for (int arg : instr.args) {
                    if (hoistedRegs.count(arg) && !emitted.count(arg)) {
                        depsReady = false;
                        break;
                    }
                }
                if (!depsReady) continue;
                orderedHoisted.push_back(instr);
                emitted.insert(reg);
                progressed = true;
            }
            if (progressed) continue;
            for (int reg : encounterOrder) {
                if (!emitted.count(reg)) {
                    orderedHoisted.push_back(hoistedByReg.at(reg));
                    emitted.insert(reg);
                }
            }
        }

        auto& preBlock = func.blocks[preheader];
        size_t insertPos = preBlock.instrs.size();
        if (!preBlock.instrs.empty()) {
            Op tail = preBlock.instrs.back().op;
            if (tail == Op::Br || tail == Op::CondBr || tail == Op::Ret)
                insertPos = preBlock.instrs.size() - 1;
        }
        preBlock.instrs.insert(
            preBlock.instrs.begin() + static_cast<std::ptrdiff_t>(insertPos),
            orderedHoisted.begin(),
            orderedHoisted.end()
        );
    }
}

struct TinyHelperSummary {
    std::vector<Instr> body;
    std::unordered_map<int, int> paramAllocaToArgIndex;
    std::unordered_set<int> paramAllocas;
    int returnReg = -1;
};

static bool isTinyHelperPureScalarOp(Op op) {
    switch (op) {
    case Op::Add:
    case Op::Sub:
    case Op::Mul:
    case Op::SMul64RemConst:
    case Op::ShiftRemAdd:
    case Op::SDiv:
    case Op::SRem:
    case Op::FAdd:
    case Op::FSub:
    case Op::FMul:
    case Op::FDiv:
    case Op::Copy:
    case Op::IEq:
    case Op::INe:
    case Op::ILt:
    case Op::ILe:
    case Op::IGt:
    case Op::IGe:
    case Op::FEq:
    case Op::FNe:
    case Op::FLt:
    case Op::FLe:
    case Op::FGt:
    case Op::FGe:
    case Op::And:
    case Op::Or:
    case Op::Xor:
    case Op::Not:
    case Op::SIToFP:
    case Op::FPToSI:
        return true;
    default:
        return false;
    }
}

static int computeMaxRegister(const Function& func) {
    int maxReg = 0;
    for (int reg : func.paramRegs) {
        maxReg = std::max(maxReg, reg);
    }
    for (const auto& block : func.blocks) {
        for (const auto& instr : block.instrs) {
            maxReg = std::max(maxReg, instr.dest);
            for (int arg : instr.args) {
                maxReg = std::max(maxReg, arg);
            }
        }
    }
    return maxReg;
}

enum class BitLoopKind {
    None,
    And,
    Or,
    Xor,
};

static const BasicBlock* findBlockByLabel(const Function& func, const std::string& label) {
    for (const auto& block : func.blocks) {
        if (block.label == label) return &block;
    }
    return nullptr;
}

static bool regIsLoadFrom(const Function& func, int reg, int addrReg) {
    auto def = findRegDef(func, reg).instr;
    return def && def->op == Op::Load && def->args.size() == 1 && def->args[0] == addrReg;
}

static bool regIsConstInt(const Function& func, int reg, int32_t expected) {
    int32_t value = 0;
    return getConstIntImm(func, reg, value) && value == expected;
}

static bool regIsBinaryLoadConst(
    const Function& func,
    int reg,
    Op op,
    int sourceAddr,
    int32_t constant
) {
    auto def = findRegDef(func, reg).instr;
    if (!def || def->op != op || def->args.size() != 2) return false;
    return regIsLoadFrom(func, def->args[0], sourceAddr) &&
           regIsConstInt(func, def->args[1], constant);
}

static bool isStoreOfBinaryLoadConst(
    const Function& func,
    const Instr& instr,
    int dstAddr,
    Op op,
    int sourceAddr,
    int32_t constant
) {
    return instr.op == Op::Store && instr.args.size() == 2 && instr.args[0] == dstAddr &&
           regIsBinaryLoadConst(func, instr.args[1], op, sourceAddr, constant);
}

static bool isStoreOfCommutedLoadConstMul(
    const Function& func,
    const Instr& instr,
    int dstAddr,
    int sourceAddr,
    int32_t constant
) {
    if (instr.op != Op::Store || instr.args.size() != 2 || instr.args[0] != dstAddr) return false;
    auto def = findRegDef(func, instr.args[1]).instr;
    if (!def || def->op != Op::Mul || def->args.size() != 2) return false;
    return (regIsLoadFrom(func, def->args[0], sourceAddr) && regIsConstInt(func, def->args[1], constant)) ||
           (regIsLoadFrom(func, def->args[1], sourceAddr) && regIsConstInt(func, def->args[0], constant));
}

static bool isStoreOfResultPlusPower(
    const Function& func,
    const Instr& instr,
    int resultAddr,
    int powerAddr
) {
    if (instr.op != Op::Store || instr.args.size() != 2 || instr.args[0] != resultAddr) return false;
    auto def = findRegDef(func, instr.args[1]).instr;
    if (!def || def->op != Op::Add || def->args.size() != 2) return false;
    return (regIsLoadFrom(func, def->args[0], resultAddr) && regIsLoadFrom(func, def->args[1], powerAddr)) ||
           (regIsLoadFrom(func, def->args[1], resultAddr) && regIsLoadFrom(func, def->args[0], powerAddr));
}

static bool regIsEqOneOnAddr(const Function& func, int reg, int addrReg) {
    auto def = findRegDef(func, reg).instr;
    if (!def || def->op != Op::IEq || def->args.size() != 2) return false;
    return (regIsLoadFrom(func, def->args[0], addrReg) && regIsConstInt(func, def->args[1], 1)) ||
           (regIsLoadFrom(func, def->args[1], addrReg) && regIsConstInt(func, def->args[0], 1));
}

static bool regIsNeBetweenAddrs(const Function& func, int reg, int lhsAddr, int rhsAddr) {
    auto def = findRegDef(func, reg).instr;
    if (!def || def->op != Op::INe || def->args.size() != 2) return false;
    return (regIsLoadFrom(func, def->args[0], lhsAddr) && regIsLoadFrom(func, def->args[1], rhsAddr)) ||
           (regIsLoadFrom(func, def->args[0], rhsAddr) && regIsLoadFrom(func, def->args[1], lhsAddr));
}

static bool blockEndsWithBrTo(const BasicBlock& block, const std::string& label) {
    return !block.instrs.empty() && block.instrs.back().op == Op::Br && block.instrs.back().label == label;
}

static bool blockHasResultAccumulateStore(
    const Function& func,
    const BasicBlock& block,
    int resultAddr,
    int powerAddr
) {
    for (const auto& instr : block.instrs) {
        if (isStoreOfResultPlusPower(func, instr, resultAddr, powerAddr)) return true;
    }
    return false;
}

static bool blockHasLoopUpdates(
    const Function& func,
    const BasicBlock& block,
    int lenAddr,
    int powerAddr,
    const std::string& condLabel
) {
    bool sawPowerUpdate = false;
    bool sawLenUpdate = false;
    for (const auto& instr : block.instrs) {
        if (isStoreOfCommutedLoadConstMul(func, instr, powerAddr, powerAddr, 2)) {
            sawPowerUpdate = true;
        } else if (isStoreOfBinaryLoadConst(func, instr, lenAddr, Op::Sub, lenAddr, 1)) {
            sawLenUpdate = true;
        }
    }
    return sawPowerUpdate && sawLenUpdate && blockEndsWithBrTo(block, condLabel);
}

static bool matchBitLoopCondition(
    const Function& func,
    const BasicBlock& body,
    int bitAAddr,
    int bitBAddr,
    const std::string& updateLabel,
    std::string& thenLabel,
    BitLoopKind& kind
) {
    if (body.instrs.empty()) return false;
    const Instr& bodyTail = body.instrs.back();
    if (bodyTail.op != Op::CondBr || bodyTail.args.size() != 1) return false;

    if (regIsNeBetweenAddrs(func, bodyTail.args[0], bitAAddr, bitBAddr)) {
        if (bodyTail.strVal != updateLabel) return false;
        thenLabel = bodyTail.label;
        kind = BitLoopKind::Xor;
        return true;
    }

    if (!regIsEqOneOnAddr(func, bodyTail.args[0], bitAAddr)) return false;

    const BasicBlock* mid = nullptr;
    if (bodyTail.strVal == updateLabel) {
        mid = findBlockByLabel(func, bodyTail.label);
        kind = BitLoopKind::And;
    } else {
        mid = findBlockByLabel(func, bodyTail.strVal);
        thenLabel = bodyTail.label;
        kind = BitLoopKind::Or;
    }
    if (!mid || mid->instrs.empty()) return false;

    const Instr& midTail = mid->instrs.back();
    if (midTail.op != Op::CondBr || midTail.args.size() != 1 ||
        !regIsEqOneOnAddr(func, midTail.args[0], bitBAddr)) {
        return false;
    }

    if (kind == BitLoopKind::And) {
        if (midTail.strVal != updateLabel) return false;
        thenLabel = midTail.label;
        return true;
    }

    if (midTail.strVal != updateLabel) return false;
    return midTail.label == thenLabel;
}

static bool matchBitLoopHelper(const Function& func, BitLoopKind& kind) {
    kind = BitLoopKind::None;
    if (func.retType.prim != PrimType::Int || func.retType.isArray()) return false;
    if (func.paramRegs.size() != 2 || func.paramTypes.size() != 2) return false;
    if (func.paramTypes[0].prim != PrimType::Int || func.paramTypes[0].isArray() ||
        func.paramTypes[1].prim != PrimType::Int || func.paramTypes[1].isArray()) {
        return false;
    }
    if (func.blocks.empty()) return false;

    int lenAddr = -1;
    int resultAddr = -1;
    int powerAddr = -1;
    const BasicBlock& entry = func.blocks.front();
    if (entry.instrs.empty() || entry.instrs.back().op != Op::Br) return false;
    const std::string condLabel = entry.instrs.back().label;

    for (const auto& instr : entry.instrs) {
        if (instr.op != Op::Store || instr.args.size() != 2) continue;
        if (regIsConstInt(func, instr.args[1], 32)) {
            if (lenAddr != -1) return false;
            lenAddr = instr.args[0];
        } else if (regIsConstInt(func, instr.args[1], 0)) {
            if (resultAddr != -1) return false;
            resultAddr = instr.args[0];
        } else if (regIsConstInt(func, instr.args[1], 1)) {
            if (powerAddr != -1) return false;
            powerAddr = instr.args[0];
        }
    }
    if (lenAddr < 0 || resultAddr < 0 || powerAddr < 0) return false;

    const BasicBlock* cond = findBlockByLabel(func, condLabel);
    if (!cond || cond->instrs.size() < 2) return false;
    const Instr& condTail = cond->instrs.back();
    if (condTail.op != Op::CondBr || condTail.args.size() != 1 ||
        !regIsLoadFrom(func, condTail.args[0], lenAddr)) {
        return false;
    }
    const std::string bodyLabel = condTail.label;
    const std::string exitLabel = condTail.strVal;

    const BasicBlock* body = findBlockByLabel(func, bodyLabel);
    const BasicBlock* exit = findBlockByLabel(func, exitLabel);
    if (!body || !exit) return false;

    int bitAAddr = -1;
    int bitBAddr = -1;
    bool sawADiv = false;
    bool sawBDiv = false;
    for (const auto& instr : body->instrs) {
        if (instr.op != Op::Store || instr.args.size() != 2) continue;
        if (regIsBinaryLoadConst(func, instr.args[1], Op::SRem, func.paramRegs[0], 2)) {
            bitAAddr = instr.args[0];
        } else if (regIsBinaryLoadConst(func, instr.args[1], Op::SRem, func.paramRegs[1], 2)) {
            bitBAddr = instr.args[0];
        } else if (isStoreOfBinaryLoadConst(func, instr, func.paramRegs[0], Op::SDiv, func.paramRegs[0], 2)) {
            sawADiv = true;
        } else if (isStoreOfBinaryLoadConst(func, instr, func.paramRegs[1], Op::SDiv, func.paramRegs[1], 2)) {
            sawBDiv = true;
        }
    }
    if (bitAAddr < 0 || bitBAddr < 0 || !sawADiv || !sawBDiv) return false;

    std::string updateLabel;
    for (const auto& block : func.blocks) {
        if (blockHasLoopUpdates(func, block, lenAddr, powerAddr, condLabel)) {
            if (!updateLabel.empty()) return false;
            updateLabel = block.label;
        }
    }
    if (updateLabel.empty()) return false;

    std::string thenLabel;
    if (!matchBitLoopCondition(func, *body, bitAAddr, bitBAddr, updateLabel, thenLabel, kind)) {
        return false;
    }

    const BasicBlock* thenBlock = findBlockByLabel(func, thenLabel);
    if (!thenBlock || !blockHasResultAccumulateStore(func, *thenBlock, resultAddr, powerAddr) ||
        !blockEndsWithBrTo(*thenBlock, updateLabel)) {
        return false;
    }

    if (exit->instrs.size() < 2) return false;
    const Instr& ret = exit->instrs.back();
    if (ret.op != Op::Ret || ret.args.size() != 1 || !regIsLoadFrom(func, ret.args[0], resultAddr)) {
        return false;
    }

    return kind != BitLoopKind::None;
}

static Op opForBitLoopKind(BitLoopKind kind) {
    switch (kind) {
    case BitLoopKind::And: return Op::And;
    case BitLoopKind::Or: return Op::Or;
    case BitLoopKind::Xor: return Op::Xor;
    default: return Op::Copy;
    }
}

static void rewriteBitLoopHelper(Function& func, BitLoopKind kind) {
    int nextReg = computeMaxRegister(func) + 1;
    int zero = nextReg++;
    int lhsForFirstCheck = nextReg++;
    int lhsNonNegative = nextReg++;
    int rhsForSecondCheck = nextReg++;
    int rhsNonNegative = nextReg++;
    int lhs = nextReg++;
    int rhs = nextReg++;
    int result = nextReg++;

    const std::string originalEntryLabel = func.blocks.empty() ? "entry" : func.blocks.front().label;
    const std::string guardLabel = originalEntryLabel + ".bitguard";
    const std::string checkRhsLabel = originalEntryLabel + ".bitguard.rhs";
    const std::string fastLabel = originalEntryLabel + ".bitfast";

    BasicBlock guard;
    guard.label = guardLabel;
    Instr aAlloca;
    aAlloca.op = Op::Alloca;
    aAlloca.dest = func.paramRegs[0];
    aAlloca.imm = 8;
    guard.instrs.push_back(std::move(aAlloca));

    Instr bAlloca;
    bAlloca.op = Op::Alloca;
    bAlloca.dest = func.paramRegs[1];
    bAlloca.imm = 8;
    guard.instrs.push_back(std::move(bAlloca));

    Instr zeroConst;
    zeroConst.op = Op::Add;
    zeroConst.dest = zero;
    zeroConst.imm = 0;
    zeroConst.type = intTy();
    guard.instrs.push_back(std::move(zeroConst));

    Instr loadAForCheck;
    loadAForCheck.op = Op::Load;
    loadAForCheck.dest = lhsForFirstCheck;
    loadAForCheck.args = {func.paramRegs[0]};
    loadAForCheck.type = intTy();
    guard.instrs.push_back(std::move(loadAForCheck));

    Instr checkA;
    checkA.op = Op::IGe;
    checkA.dest = lhsNonNegative;
    checkA.args = {lhsForFirstCheck, zero};
    checkA.type = intTy();
    guard.instrs.push_back(std::move(checkA));

    Instr branchA;
    branchA.op = Op::CondBr;
    branchA.args = {lhsNonNegative};
    branchA.label = checkRhsLabel;
    branchA.strVal = originalEntryLabel;
    branchA.type = intTy();
    guard.instrs.push_back(std::move(branchA));

    BasicBlock checkRhs;
    checkRhs.label = checkRhsLabel;

    Instr loadBForCheck;
    loadBForCheck.op = Op::Load;
    loadBForCheck.dest = rhsForSecondCheck;
    loadBForCheck.args = {func.paramRegs[1]};
    loadBForCheck.type = intTy();
    checkRhs.instrs.push_back(std::move(loadBForCheck));

    Instr checkB;
    checkB.op = Op::IGe;
    checkB.dest = rhsNonNegative;
    checkB.args = {rhsForSecondCheck, zero};
    checkB.type = intTy();
    checkRhs.instrs.push_back(std::move(checkB));

    Instr branchB;
    branchB.op = Op::CondBr;
    branchB.args = {rhsNonNegative};
    branchB.label = fastLabel;
    branchB.strVal = originalEntryLabel;
    branchB.type = intTy();
    checkRhs.instrs.push_back(std::move(branchB));

    BasicBlock fast;
    fast.label = fastLabel;

    Instr loadA;
    loadA.op = Op::Load;
    loadA.dest = lhs;
    loadA.args = {func.paramRegs[0]};
    loadA.type = intTy();
    fast.instrs.push_back(std::move(loadA));

    Instr loadB;
    loadB.op = Op::Load;
    loadB.dest = rhs;
    loadB.args = {func.paramRegs[1]};
    loadB.type = intTy();
    fast.instrs.push_back(std::move(loadB));

    Instr bitOp;
    bitOp.op = opForBitLoopKind(kind);
    bitOp.dest = result;
    bitOp.args = {lhs, rhs};
    bitOp.type = intTy();
    fast.instrs.push_back(std::move(bitOp));

    Instr ret;
    ret.op = Op::Ret;
    ret.args = {result};
    fast.instrs.push_back(std::move(ret));

    std::vector<BasicBlock> rewritten;
    rewritten.push_back(std::move(guard));
    rewritten.push_back(std::move(checkRhs));
    rewritten.push_back(std::move(fast));
    for (auto& block : func.blocks) {
        rewritten.push_back(std::move(block));
    }
    func.blocks = std::move(rewritten);
}

static void rewriteBitLoopHelpers(hir::Module& module) {
    for (auto& func : module.funcs) {
        BitLoopKind kind = BitLoopKind::None;
        if (matchBitLoopHelper(func, kind)) {
            rewriteBitLoopHelper(func, kind);
        }
    }
}

static std::unordered_map<std::string, BitLoopKind> collectBitLoopHelperKinds(
    const hir::Module& module
) {
    std::unordered_map<std::string, BitLoopKind> kinds;
    for (const auto& func : module.funcs) {
        BitLoopKind kind = BitLoopKind::None;
        if (matchBitLoopHelper(func, kind)) {
            kinds[func.name] = kind;
        }
    }
    return kinds;
}

static std::vector<std::string> blockSuccessorLabels(
    const Function& func,
    size_t blockIndex
) {
    std::vector<std::string> labels;
    if (blockIndex >= func.blocks.size()) return labels;
    const auto& instrs = func.blocks[blockIndex].instrs;
    if (instrs.empty()) {
        if (blockIndex + 1 < func.blocks.size()) labels.push_back(func.blocks[blockIndex + 1].label);
        return labels;
    }
    const Instr& tail = instrs.back();
    if (tail.op == Op::Br) {
        labels.push_back(tail.label);
    } else if (tail.op == Op::CondBr) {
        labels.push_back(tail.label);
        if (tail.strVal != tail.label) labels.push_back(tail.strVal);
    } else if (tail.op != Op::Ret) {
        if (blockIndex + 1 < func.blocks.size()) labels.push_back(func.blocks[blockIndex + 1].label);
    }
    return labels;
}

static std::string makeUniqueBlockLabel(
    const Function& func,
    const std::string& base,
    std::unordered_set<std::string>& reserved
) {
    auto existing = buildLabelToIndex(func);
    std::string candidate = base;
    int suffix = 0;
    while (existing.count(candidate) || reserved.count(candidate)) {
        candidate = base + "." + std::to_string(++suffix);
    }
    reserved.insert(candidate);
    return candidate;
}

static void replacePhiPredecessorLabel(
    Function& func,
    const std::vector<std::string>& successorLabels,
    const std::string& oldLabel,
    const std::string& newLabel
) {
    if (successorLabels.empty()) return;
    auto labelToIndex = buildLabelToIndex(func);
    std::unordered_set<std::string> uniqueSuccessors(successorLabels.begin(), successorLabels.end());
    for (const auto& succLabel : uniqueSuccessors) {
        auto it = labelToIndex.find(succLabel);
        if (it == labelToIndex.end()) continue;
        for (auto& instr : func.blocks[it->second].instrs) {
            if (instr.op != Op::Phi) continue;
            for (auto& label : instr.phi_labels) {
                if (label == oldLabel) label = newLabel;
            }
        }
    }
}

static bool inlineOneBitLoopFastPathInFunction(
    Function& func,
    const std::unordered_map<std::string, BitLoopKind>& helperKinds
    ,
    const std::unordered_map<std::string, const Function*>& helperFuncs
) {
    int nextReg = computeMaxRegister(func) + 1;
    auto isGeneratedSlowFallbackBlock = [](const std::string& label) {
        return label.find(".bitinline") != std::string::npos &&
               label.find(".slow") != std::string::npos;
    };

    for (size_t blockIndex = 0; blockIndex < func.blocks.size(); ++blockIndex) {
        auto& block = func.blocks[blockIndex];
        if (isGeneratedSlowFallbackBlock(block.label)) continue;
        for (size_t instrIndex = 0; instrIndex < block.instrs.size(); ++instrIndex) {
            const auto& instr = block.instrs[instrIndex];
            if (instr.op != Op::Call || instr.dest <= 0 || instr.args.size() != 2 ||
                instr.argTypes.size() != 2 || instr.type.prim != PrimType::Int ||
                instr.type.isArray()) {
                continue;
            }
            auto it = helperKinds.find(instr.funcName);
            if (it == helperKinds.end()) {
                continue;
            }
            auto helperIt = helperFuncs.find(instr.funcName);
            if (helperIt == helperFuncs.end()) continue;
            const Function& callee = *helperIt->second;
            if (instr.argTypes[0].prim != PrimType::Int || instr.argTypes[0].isArray() ||
                instr.argTypes[1].prim != PrimType::Int || instr.argTypes[1].isArray()) {
                continue;
            }
            if (callee.paramRegs.size() != instr.args.size() ||
                callee.paramTypes.size() != instr.argTypes.size() ||
                !(callee.retType == instr.type)) {
                continue;
            }
            int paramAllocaCount = countLeadingParamAllocas(callee);
            if (paramAllocaCount < 0) continue;

            int zero = nextReg++;
            int lhsOk = nextReg++;
            int rhsOk = nextReg++;
            int bothOk = nextReg++;
            int fastResult = nextReg++;

            std::unordered_set<std::string> reservedLabels;
            const std::string base = block.label + ".bitinline" + std::to_string(instrIndex);
            const std::string fastLabel = makeUniqueBlockLabel(func, base + ".fast", reservedLabels);
            const std::string slowLabel = makeUniqueBlockLabel(func, base + ".slow", reservedLabels);
            const std::string contLabel = makeUniqueBlockLabel(func, base + ".cont", reservedLabels);

            const std::string originalLabel = block.label;
            std::vector<std::string> oldSuccessors = blockSuccessorLabels(func, blockIndex);

            std::vector<Instr> prefix;
            prefix.reserve(instrIndex + 5);
            for (size_t i = 0; i < instrIndex; ++i) prefix.push_back(block.instrs[i]);

            Instr zeroConst;
            zeroConst.op = Op::Add;
            zeroConst.dest = zero;
            zeroConst.imm = 0;
            zeroConst.type = intTy();
            prefix.push_back(std::move(zeroConst));

            Instr checkLhs;
            checkLhs.op = Op::IGe;
            checkLhs.dest = lhsOk;
            checkLhs.args = {instr.args[0], zero};
            checkLhs.type = intTy();
            prefix.push_back(std::move(checkLhs));

            Instr checkRhs;
            checkRhs.op = Op::IGe;
            checkRhs.dest = rhsOk;
            checkRhs.args = {instr.args[1], zero};
            checkRhs.type = intTy();
            prefix.push_back(std::move(checkRhs));

            Instr both;
            both.op = Op::And;
            both.dest = bothOk;
            both.args = {lhsOk, rhsOk};
            both.type = intTy();
            prefix.push_back(std::move(both));

            Instr branch;
            branch.op = Op::CondBr;
            branch.args = {bothOk};
            branch.label = fastLabel;
            branch.strVal = slowLabel;
            branch.type = intTy();
            prefix.push_back(std::move(branch));

            BasicBlock fast;
            fast.label = fastLabel;
            Instr bit;
            bit.op = opForBitLoopKind(it->second);
            bit.dest = fastResult;
            bit.args = instr.args;
            bit.type = intTy();
            fast.instrs.push_back(std::move(bit));
            Instr fastBr;
            fastBr.op = Op::Br;
            fastBr.label = contLabel;
            fast.instrs.push_back(std::move(fastBr));

            std::unordered_map<int, int> regMap;
            for (const auto& calleeBlock : callee.blocks) {
                for (const auto& calleeInstr : calleeBlock.instrs) {
                    if (calleeInstr.dest > 0 && !regMap.count(calleeInstr.dest)) {
                        regMap[calleeInstr.dest] = nextReg++;
                    }
                }
            }

            std::unordered_map<std::string, std::string> labelMap;
            for (size_t calleeBlockIdx = 0; calleeBlockIdx < callee.blocks.size(); ++calleeBlockIdx) {
                const auto& calleeBlock = callee.blocks[calleeBlockIdx];
                if (calleeBlockIdx == 0) {
                    labelMap[calleeBlock.label] = slowLabel;
                } else {
                    labelMap[calleeBlock.label] =
                        makeUniqueBlockLabel(func, slowLabel + "." + calleeBlock.label, reservedLabels);
                }
            }
            auto remapLabel = [&](const std::string& label) {
                auto labelIt = labelMap.find(label);
                return labelIt == labelMap.end() ? label : labelIt->second;
            };

            std::vector<BasicBlock> slowClones;
            std::vector<int> returnRegs;
            std::vector<std::string> returnLabels;
            slowClones.reserve(callee.blocks.size());
            for (size_t calleeBlockIdx = 0; calleeBlockIdx < callee.blocks.size(); ++calleeBlockIdx) {
                const auto& calleeBlock = callee.blocks[calleeBlockIdx];
                BasicBlock cloned;
                cloned.label = labelMap[calleeBlock.label];
                for (size_t calleeInstrIdx = 0; calleeInstrIdx < calleeBlock.instrs.size(); ++calleeInstrIdx) {
                    Instr clonedInstr = calleeBlock.instrs[calleeInstrIdx];
                    if (clonedInstr.op == Op::Ret) {
                        if (clonedInstr.args.size() != 1) return false;
                        auto retIt = regMap.find(clonedInstr.args[0]);
                        if (retIt == regMap.end()) return false;

                        Instr copy;
                        copy.op = Op::Copy;
                        copy.dest = nextReg++;
                        copy.args = {retIt->second};
                        copy.type = instr.type;
                        returnRegs.push_back(copy.dest);
                        returnLabels.push_back(cloned.label);
                        cloned.instrs.push_back(std::move(copy));

                        Instr retBr;
                        retBr.op = Op::Br;
                        retBr.label = contLabel;
                        cloned.instrs.push_back(std::move(retBr));
                        continue;
                    }

                    if (clonedInstr.dest > 0) {
                        auto regIt = regMap.find(clonedInstr.dest);
                        if (regIt == regMap.end()) return false;
                        clonedInstr.dest = regIt->second;
                    }
                    for (int& arg : clonedInstr.args) {
                        auto regIt = regMap.find(arg);
                        if (regIt != regMap.end()) arg = regIt->second;
                    }
                    if (clonedInstr.op == Op::Br) {
                        clonedInstr.label = remapLabel(clonedInstr.label);
                    } else if (clonedInstr.op == Op::CondBr) {
                        clonedInstr.label = remapLabel(clonedInstr.label);
                        clonedInstr.strVal = remapLabel(clonedInstr.strVal);
                    }
                    for (auto& label : clonedInstr.phi_labels) {
                        label = remapLabel(label);
                    }
                    cloned.instrs.push_back(std::move(clonedInstr));

                    if (calleeBlockIdx == 0 &&
                        calleeInstrIdx + 1 == static_cast<size_t>(paramAllocaCount)) {
                        for (size_t arg = 0; arg < instr.args.size(); ++arg) {
                            auto paramIt = regMap.find(callee.paramRegs[arg]);
                            if (paramIt == regMap.end()) return false;
                            Instr store;
                            store.op = Op::Store;
                            store.args = {paramIt->second, instr.args[arg]};
                            store.type = callee.paramTypes[arg];
                            cloned.instrs.push_back(std::move(store));
                        }
                    }
                }
                slowClones.push_back(std::move(cloned));
            }
            if (returnRegs.empty()) return false;

            BasicBlock cont;
            cont.label = contLabel;
            Instr phi;
            phi.op = Op::Phi;
            phi.dest = instr.dest;
            phi.args = {fastResult};
            phi.args.insert(phi.args.end(), returnRegs.begin(), returnRegs.end());
            phi.phi_labels = {fastLabel};
            phi.phi_labels.insert(phi.phi_labels.end(), returnLabels.begin(), returnLabels.end());
            phi.type = instr.type;
            cont.instrs.push_back(std::move(phi));
            for (size_t i = instrIndex + 1; i < block.instrs.size(); ++i) {
                cont.instrs.push_back(block.instrs[i]);
            }

            block.instrs = std::move(prefix);
            auto insertPos = func.blocks.begin() + static_cast<std::ptrdiff_t>(blockIndex + 1);
            insertPos = func.blocks.insert(insertPos, std::move(fast));
            ++insertPos;
            insertPos = func.blocks.insert(
                insertPos,
                std::make_move_iterator(slowClones.begin()),
                std::make_move_iterator(slowClones.end())
            );
            insertPos += static_cast<std::ptrdiff_t>(slowClones.size());
            func.blocks.insert(insertPos, std::move(cont));
            replacePhiPredecessorLabel(func, oldSuccessors, originalLabel, contLabel);
            return true;
        }
    }

    return false;
}

static bool inlineBitLoopFastPathsInFunction(
    Function& func,
    const std::unordered_map<std::string, BitLoopKind>& helperKinds
    ,
    const std::unordered_map<std::string, const Function*>& helperFuncs
) {
    if (helperKinds.count(func.name)) return false;
    bool changed = false;
    while (inlineOneBitLoopFastPathInFunction(func, helperKinds, helperFuncs)) {
        changed = true;
    }
    return changed;
}

static void inlineBitLoopFastPaths(
    hir::Module& module,
    const std::unordered_map<std::string, BitLoopKind>& helperKinds
) {
    if (helperKinds.empty()) return;
    std::unordered_map<std::string, const Function*> helperFuncs;
    for (const auto& func : module.funcs) {
        if (helperKinds.count(func.name)) helperFuncs[func.name] = &func;
    }
    for (auto& func : module.funcs) {
        inlineBitLoopFastPathsInFunction(func, helperKinds, helperFuncs);
    }
}
static bool matchRecursiveModMulHelper(const Function& func, int32_t& modulus);
static void rewriteRecursiveModMulHelper(Function& func, int32_t modulus);

static void rewriteRecursiveModMulHelpers(hir::Module& module) {
    for (auto& func : module.funcs) {
        int32_t modulus = 0;
        if (matchRecursiveModMulHelper(func, modulus)) {
            rewriteRecursiveModMulHelper(func, modulus);
        }
    }
}

struct TailRecSite {
    int block_index = -1;
    size_t call_pos = 0;
};

static bool isK1TailRecScalarType(const common::Type& type) {
    return !type.isArray() &&
           (type.prim == PrimType::Int || type.prim == PrimType::Float);
}

static bool collectSelfTailRecursionSites(
    const Function& func,
    std::vector<TailRecSite>& sites
) {
    sites.clear();
    if (func.retType.prim == PrimType::Void || func.retType.isArray()) return false;
    if (func.paramRegs.size() != func.paramTypes.size()) return false;
    for (const auto& type : func.paramTypes) {
        if (!isK1TailRecScalarType(type)) return false;
    }

    for (size_t blockIdx = 0; blockIdx < func.blocks.size(); ++blockIdx) {
        const auto& instrs = func.blocks[blockIdx].instrs;
        for (size_t pos = 0; pos < instrs.size(); ++pos) {
            const Instr& instr = instrs[pos];
            if (instr.op != Op::Call || instr.funcName != func.name) continue;

            if (instr.dest <= 0 ||
                instr.args.size() != func.paramRegs.size() ||
                instr.argTypes.size() != instr.args.size() ||
                !(instr.type == func.retType) ||
                pos + 1 >= instrs.size()) {
                return false;
            }
            for (size_t arg = 0; arg < instr.argTypes.size(); ++arg) {
                if (!(instr.argTypes[arg] == func.paramTypes[arg]) ||
                    !isK1TailRecScalarType(instr.argTypes[arg])) {
                    return false;
                }
            }

            const Instr& ret = instrs[pos + 1];
            if (ret.op != Op::Ret || ret.args.size() != 1 || ret.args[0] != instr.dest) {
                return false;
            }
            for (size_t tail = pos + 2; tail < instrs.size(); ++tail) {
                if (instrs[tail].op == Op::Call && instrs[tail].funcName == func.name)
                    return false;
            }
            sites.push_back({static_cast<int>(blockIdx), pos});
            ++pos;
        }
    }

    return !sites.empty();
}

static int countLeadingParamAllocas(const Function& func) {
    if (func.blocks.empty()) return 0;
    const auto& instrs = func.blocks.front().instrs;
    int count = 0;
    while (count < static_cast<int>(instrs.size()) &&
           count < static_cast<int>(func.paramRegs.size())) {
        const Instr& instr = instrs[count];
        if (instr.op != Op::Alloca || instr.dest != func.paramRegs[count]) break;
        ++count;
    }
    return count == static_cast<int>(func.paramRegs.size()) ? count : -1;
}

static bool rewriteSelfTailRecursion(Function& func) {
    std::vector<TailRecSite> sites;
    if (!collectSelfTailRecursionSites(func, sites)) return false;
    if (func.blocks.empty()) return false;
    int paramAllocaCount = countLeadingParamAllocas(func);
    if (paramAllocaCount < 0) return false;

    const std::string originalEntry = func.blocks.front().label;
    const std::string loopEntry = originalEntry + ".tailrec.loop";
    if (buildLabelToIndex(func).count(loopEntry)) return false;
    int nextReg = computeMaxRegister(func) + 1;

    for (auto& block : func.blocks) {
        std::vector<Instr> rewritten;
        rewritten.reserve(block.instrs.size() + func.paramRegs.size() * 2 + 1);
        for (size_t pos = 0; pos < block.instrs.size(); ++pos) {
            Instr instr = block.instrs[pos];
            if (instr.op == Op::Call && instr.funcName == func.name &&
                pos + 1 < block.instrs.size() &&
                block.instrs[pos + 1].op == Op::Ret &&
                block.instrs[pos + 1].args.size() == 1 &&
                block.instrs[pos + 1].args[0] == instr.dest) {
                std::vector<int> tmpRegs;
                tmpRegs.reserve(instr.args.size());
                for (size_t arg = 0; arg < instr.args.size(); ++arg) {
                    Instr tmp;
                    tmp.op = Op::Copy;
                    tmp.dest = nextReg++;
                    tmp.args = {instr.args[arg]};
                    tmp.type = func.paramTypes[arg];
                    tmpRegs.push_back(tmp.dest);
                    rewritten.push_back(std::move(tmp));
                }
                for (size_t arg = 0; arg < tmpRegs.size(); ++arg) {
                    Instr store;
                    store.op = Op::Store;
                    store.args = {func.paramRegs[arg], tmpRegs[arg]};
                    store.type = func.paramTypes[arg];
                    rewritten.push_back(std::move(store));
                }
                Instr br;
                br.op = Op::Br;
                br.label = loopEntry;
                rewritten.push_back(std::move(br));
                ++pos;
                continue;
            }
            rewritten.push_back(std::move(instr));
        }
        block.instrs = std::move(rewritten);
    }

    BasicBlock loopBlock;
    loopBlock.label = loopEntry;
    auto& entry = func.blocks.front();
    auto splitIt = entry.instrs.begin() + paramAllocaCount;
    loopBlock.instrs.assign(
        std::make_move_iterator(splitIt),
        std::make_move_iterator(entry.instrs.end())
    );
    entry.instrs.erase(splitIt, entry.instrs.end());
    Instr entryBr;
    entryBr.op = Op::Br;
    entryBr.label = loopEntry;
    entry.instrs.push_back(std::move(entryBr));
    func.blocks.insert(func.blocks.begin() + 1, std::move(loopBlock));
    return true;
}

static std::unordered_set<std::string> rewriteSelfTailRecursions(hir::Module& module) {
    std::unordered_set<std::string> rewritten;
    for (auto& func : module.funcs) {
        if (rewriteSelfTailRecursion(func)) {
            rewritten.insert(func.name);
        }
    }
    return rewritten;
}

static bool isInlineableTailRecHelper(const Function& func) {
    if (func.blocks.empty()) return false;
    if (func.retType.prim == PrimType::Void || func.retType.isArray()) return false;
    if (func.paramRegs.size() != func.paramTypes.size()) return false;
    if (func.blocks.size() > 64) return false;

    int instrCount = 0;
    for (const auto& type : func.paramTypes) {
        if (!isK1TailRecScalarType(type)) return false;
    }
    for (const auto& block : func.blocks) {
        instrCount += static_cast<int>(block.instrs.size());
        if (instrCount > 512) return false;
        for (const auto& instr : block.instrs) {
            if (instr.op == Op::Call || instr.op == Op::SysYCall) return false;
        }
    }
    return true;
}

static bool inlineOneTailRecHelperCall(
    Function& caller,
    const Function& callee,
    int& inlineSerial
) {
    if (caller.name == callee.name) return false;
    if (!isInlineableTailRecHelper(callee)) return false;

    for (size_t blockIdx = 0; blockIdx < caller.blocks.size(); ++blockIdx) {
        auto& block = caller.blocks[blockIdx];
        for (size_t pos = 0; pos < block.instrs.size(); ++pos) {
            const Instr& call = block.instrs[pos];
            if (call.op != Op::Call || call.funcName != callee.name) continue;
            if (call.dest <= 0 ||
                call.args.size() != callee.paramRegs.size() ||
                call.argTypes.size() != call.args.size() ||
                !(call.type == callee.retType)) {
                continue;
            }
            bool argsMatch = true;
            for (size_t arg = 0; arg < call.argTypes.size(); ++arg) {
                if (!(call.argTypes[arg] == callee.paramTypes[arg])) {
                    argsMatch = false;
                    break;
                }
            }
            if (!argsMatch) continue;

            int paramAllocaCount = countLeadingParamAllocas(callee);
            if (paramAllocaCount < 0) continue;

            int nextReg = computeMaxRegister(caller) + 1;
            std::unordered_map<int, int> regMap;
            for (const auto& calleeBlock : callee.blocks) {
                for (const auto& instr : calleeBlock.instrs) {
                    if (instr.dest > 0 && !regMap.count(instr.dest)) {
                        regMap[instr.dest] = nextReg++;
                    }
                }
            }

            const int serial = inlineSerial++;
            const std::string prefix =
                block.label + ".tailrec.inline" + std::to_string(serial) + ".";
            std::unordered_map<std::string, std::string> labelMap;
            for (const auto& calleeBlock : callee.blocks) {
                labelMap[calleeBlock.label] = prefix + calleeBlock.label;
            }
            const std::string contLabel = prefix + "cont";
            std::vector<int> returnRegs;
            std::vector<std::string> returnLabels;

            auto remapLabel = [&](const std::string& label) {
                auto it = labelMap.find(label);
                return it == labelMap.end() ? label : it->second;
            };

            std::vector<BasicBlock> clonedBlocks;
            clonedBlocks.reserve(callee.blocks.size() + 1);
            for (size_t calleeBlockIdx = 0; calleeBlockIdx < callee.blocks.size(); ++calleeBlockIdx) {
                const auto& calleeBlock = callee.blocks[calleeBlockIdx];
                BasicBlock cloned;
                cloned.label = labelMap[calleeBlock.label];
                for (size_t instrIdx = 0; instrIdx < calleeBlock.instrs.size(); ++instrIdx) {
                    Instr clonedInstr = calleeBlock.instrs[instrIdx];
                    if (clonedInstr.op == Op::Ret) {
                        if (clonedInstr.args.size() != 1) return false;
                        auto retIt = regMap.find(clonedInstr.args[0]);
                        if (retIt == regMap.end()) return false;

                        Instr copy;
                        copy.op = Op::Copy;
                        copy.dest = nextReg++;
                        copy.args = {retIt->second};
                        copy.type = call.type;
                        returnRegs.push_back(copy.dest);
                        returnLabels.push_back(cloned.label);
                        cloned.instrs.push_back(std::move(copy));

                        Instr br;
                        br.op = Op::Br;
                        br.label = contLabel;
                        cloned.instrs.push_back(std::move(br));
                        continue;
                    }

                    if (clonedInstr.dest > 0) {
                        auto it = regMap.find(clonedInstr.dest);
                        if (it == regMap.end()) return false;
                        clonedInstr.dest = it->second;
                    }
                    for (int& arg : clonedInstr.args) {
                        auto it = regMap.find(arg);
                        if (it != regMap.end()) arg = it->second;
                    }
                    if (clonedInstr.op == Op::Br) {
                        clonedInstr.label = remapLabel(clonedInstr.label);
                    } else if (clonedInstr.op == Op::CondBr) {
                        clonedInstr.label = remapLabel(clonedInstr.label);
                        clonedInstr.strVal = remapLabel(clonedInstr.strVal);
                    }
                    for (auto& label : clonedInstr.phi_labels) {
                        label = remapLabel(label);
                    }
                    cloned.instrs.push_back(std::move(clonedInstr));

                    if (calleeBlockIdx == 0 && instrIdx + 1 == static_cast<size_t>(paramAllocaCount)) {
                        for (size_t arg = 0; arg < call.args.size(); ++arg) {
                            auto paramIt = regMap.find(callee.paramRegs[arg]);
                            if (paramIt == regMap.end()) return false;
                            Instr store;
                            store.op = Op::Store;
                            store.args = {paramIt->second, call.args[arg]};
                            store.type = callee.paramTypes[arg];
                            cloned.instrs.push_back(std::move(store));
                        }
                    }
                }
                clonedBlocks.push_back(std::move(cloned));
            }

            BasicBlock continuation;
            continuation.label = contLabel;
            if (returnRegs.empty()) return false;
            if (returnRegs.size() == 1) {
                Instr copy;
                copy.op = Op::Copy;
                copy.dest = call.dest;
                copy.args = {returnRegs.front()};
                copy.type = call.type;
                continuation.instrs.push_back(std::move(copy));
            } else {
                Instr phi;
                phi.op = Op::Phi;
                phi.dest = call.dest;
                phi.args = returnRegs;
                phi.phi_labels = returnLabels;
                phi.type = call.type;
                continuation.instrs.push_back(std::move(phi));
            }
            continuation.instrs.insert(
                continuation.instrs.end(),
                std::make_move_iterator(block.instrs.begin() + pos + 1),
                std::make_move_iterator(block.instrs.end())
            );

            block.instrs.erase(block.instrs.begin() + pos, block.instrs.end());
            Instr brToInline;
            brToInline.op = Op::Br;
            brToInline.label = labelMap[callee.blocks.front().label];
            block.instrs.push_back(std::move(brToInline));

            std::vector<BasicBlock> insertion;
            insertion.reserve(clonedBlocks.size() + 1);
            for (auto& cloned : clonedBlocks) insertion.push_back(std::move(cloned));
            insertion.push_back(std::move(continuation));
            caller.blocks.insert(
                caller.blocks.begin() + static_cast<std::ptrdiff_t>(blockIdx + 1),
                std::make_move_iterator(insertion.begin()),
                std::make_move_iterator(insertion.end())
            );
            return true;
        }
    }
    return false;
}

static void inlineSelfTailRecHelperCalls(
    hir::Module& module,
    const std::unordered_set<std::string>& helperNames
) {
    if (helperNames.empty()) return;
    int inlineSerial = 0;
    for (int round = 0; round < 8; ++round) {
        bool changed = false;
        std::unordered_map<std::string, const Function*> helpers;
        for (const auto& func : module.funcs) {
            if (helperNames.count(func.name) && isInlineableTailRecHelper(func)) {
                helpers[func.name] = &func;
            }
        }
        if (helpers.empty()) return;

        for (auto& caller : module.funcs) {
            bool callerChanged = false;
            for (const auto& [name, callee] : helpers) {
                if (inlineOneTailRecHelperCall(caller, *callee, inlineSerial)) {
                    changed = true;
                    callerChanged = true;
                    break;
                }
            }
            if (callerChanged) break;
        }
        if (!changed) break;
    }
}

static bool regIsLoadFromParam(const Function& func, int reg, size_t paramIndex) {
    return paramIndex < func.paramRegs.size() && regIsLoadFrom(func, reg, func.paramRegs[paramIndex]);
}

static bool regIsParamConstCompare(
    const Function& func,
    int reg,
    size_t paramIndex,
    int32_t constant
) {
    auto def = findRegDef(func, reg).instr;
    if (!def || def->op != Op::IEq || def->args.size() != 2) return false;
    return (regIsLoadFromParam(func, def->args[0], paramIndex) && regIsConstInt(func, def->args[1], constant)) ||
           (regIsLoadFromParam(func, def->args[1], paramIndex) && regIsConstInt(func, def->args[0], constant));
}

static bool regIsParamDiv2(const Function& func, int reg, size_t paramIndex) {
    auto def = findRegDef(func, reg).instr;
    if (!def || def->op != Op::SDiv || def->args.size() != 2) return false;
    return regIsLoadFromParam(func, def->args[0], paramIndex) && regIsConstInt(func, def->args[1], 2);
}

static bool regIsParamOddCheck(const Function& func, int reg, size_t paramIndex) {
    auto def = findRegDef(func, reg).instr;
    if (!def || def->op != Op::IEq || def->args.size() != 2) return false;

    auto isParamRem2 = [&](int valueReg) {
        auto rem = findRegDef(func, valueReg).instr;
        return rem && rem->op == Op::SRem && rem->args.size() == 2 &&
               regIsLoadFromParam(func, rem->args[0], paramIndex) &&
               regIsConstInt(func, rem->args[1], 2);
    };

    return (isParamRem2(def->args[0]) && regIsConstInt(func, def->args[1], 1)) ||
           (isParamRem2(def->args[1]) && regIsConstInt(func, def->args[0], 1));
}

static bool regIsParamRemMod(
    const Function& func,
    int reg,
    size_t paramIndex,
    int32_t& modulus
) {
    auto def = findRegDef(func, reg).instr;
    if (!def || def->op != Op::SRem || def->args.size() != 2) return false;
    int32_t candidate = 0;
    if (!regIsLoadFromParam(func, def->args[0], paramIndex) ||
        !getConstIntImm(func, def->args[1], candidate) ||
        candidate <= 1) {
        return false;
    }
    if (modulus == 0) {
        modulus = candidate;
        return true;
    }
    return modulus == candidate;
}

static bool regIsDoubleRemMod(
    const Function& func,
    int reg,
    int sourceReg,
    int32_t& modulus
) {
    auto rem = findRegDef(func, reg).instr;
    if (!rem || rem->op != Op::SRem || rem->args.size() != 2) return false;

    int32_t candidate = 0;
    if (!getConstIntImm(func, rem->args[1], candidate) || candidate <= 1) return false;
    if (modulus != 0 && modulus != candidate) return false;

    auto add = findRegDef(func, rem->args[0]).instr;
    if (!add || add->op != Op::Add || add->args.size() != 2) return false;
    if (add->args[0] != sourceReg || add->args[1] != sourceReg) return false;

    modulus = candidate;
    return true;
}

static bool regIsAddParamRemMod(
    const Function& func,
    int reg,
    int lhsReg,
    size_t paramIndex,
    int32_t& modulus
) {
    auto rem = findRegDef(func, reg).instr;
    if (!rem || rem->op != Op::SRem || rem->args.size() != 2) return false;

    int32_t candidate = 0;
    if (!getConstIntImm(func, rem->args[1], candidate) || candidate <= 1) return false;
    if (modulus != 0 && modulus != candidate) return false;

    auto add = findRegDef(func, rem->args[0]).instr;
    if (!add || add->op != Op::Add || add->args.size() != 2) return false;

    bool matches = (add->args[0] == lhsReg && regIsLoadFromParam(func, add->args[1], paramIndex)) ||
                   (add->args[1] == lhsReg && regIsLoadFromParam(func, add->args[0], paramIndex));
    if (!matches) return false;

    modulus = candidate;
    return true;
}

static bool blockReturnsConst(const BasicBlock& block, const Function& func, int32_t expected) {
    if (block.instrs.empty()) return false;
    const Instr& ret = block.instrs.back();
    return ret.op == Op::Ret && ret.args.size() == 1 && regIsConstInt(func, ret.args[0], expected);
}

static bool blockReturnsReg(const BasicBlock& block, int reg) {
    if (block.instrs.empty()) return false;
    const Instr& ret = block.instrs.back();
    return ret.op == Op::Ret && ret.args.size() == 1 && ret.args[0] == reg;
}

static bool matchRecursiveModMulHelper(const Function& func, int32_t& modulus) {
    modulus = 0;
    if (func.retType.prim != PrimType::Int || func.retType.isArray()) return false;
    if (func.paramRegs.size() != 2 || func.paramTypes.size() != 2) return false;
    if (func.paramTypes[0].prim != PrimType::Int || func.paramTypes[0].isArray() ||
        func.paramTypes[1].prim != PrimType::Int || func.paramTypes[1].isArray()) {
        return false;
    }
    if (func.blocks.empty()) return false;

    const BasicBlock& entry = func.blocks.front();
    if (entry.instrs.empty()) return false;
    const Instr& zeroBranch = entry.instrs.back();
    if (zeroBranch.op != Op::CondBr || zeroBranch.args.size() != 1 ||
        !regIsParamConstCompare(func, zeroBranch.args[0], 1, 0)) {
        return false;
    }

    const BasicBlock* zeroBlock = findBlockByLabel(func, zeroBranch.label);
    const BasicBlock* oneCheckBlock = findBlockByLabel(func, zeroBranch.strVal);
    if (!zeroBlock || !oneCheckBlock || !blockReturnsConst(*zeroBlock, func, 0) ||
        oneCheckBlock->instrs.empty()) {
        return false;
    }

    const Instr& oneBranch = oneCheckBlock->instrs.back();
    if (oneBranch.op != Op::CondBr || oneBranch.args.size() != 1 ||
        !regIsParamConstCompare(func, oneBranch.args[0], 1, 1)) {
        return false;
    }

    const BasicBlock* baseBlock = findBlockByLabel(func, oneBranch.label);
    const BasicBlock* recursiveBlock = findBlockByLabel(func, oneBranch.strVal);
    if (!baseBlock || !recursiveBlock || baseBlock->instrs.empty() || recursiveBlock->instrs.empty()) {
        return false;
    }
    const Instr& baseRet = baseBlock->instrs.back();
    if (baseRet.op != Op::Ret || baseRet.args.size() != 1 ||
        !regIsParamRemMod(func, baseRet.args[0], 0, modulus)) {
        return false;
    }

    int selfCallReg = -1;
    for (const auto& instr : recursiveBlock->instrs) {
        if (instr.op != Op::Call || instr.funcName != func.name || instr.args.size() != 2) continue;
        if (!regIsLoadFromParam(func, instr.args[0], 0) || !regIsParamDiv2(func, instr.args[1], 1)) {
            return false;
        }
        if (selfCallReg != -1) return false;
        selfCallReg = instr.dest;
    }
    if (selfCallReg <= 0) return false;

    int doubledReg = -1;
    for (const auto& instr : recursiveBlock->instrs) {
        if (instr.dest > 0 && regIsDoubleRemMod(func, instr.dest, selfCallReg, modulus)) {
            if (doubledReg != -1) return false;
            doubledReg = instr.dest;
        }
    }
    if (doubledReg <= 0) return false;

    const Instr& oddBranch = recursiveBlock->instrs.back();
    if (oddBranch.op != Op::CondBr || oddBranch.args.size() != 1 ||
        !regIsParamOddCheck(func, oddBranch.args[0], 1)) {
        return false;
    }

    const BasicBlock* oddBlock = findBlockByLabel(func, oddBranch.label);
    const BasicBlock* evenBlock = findBlockByLabel(func, oddBranch.strVal);
    if (!oddBlock || !evenBlock || oddBlock->instrs.empty()) return false;

    const Instr& oddRet = oddBlock->instrs.back();
    if (oddRet.op != Op::Ret || oddRet.args.size() != 1 ||
        !regIsAddParamRemMod(func, oddRet.args[0], doubledReg, 0, modulus)) {
        return false;
    }

    return blockReturnsReg(*evenBlock, doubledReg);
}

static void rewriteRecursiveModMulHelper(Function& func, int32_t modulus) {
    int nextReg = computeMaxRegister(func) + 1;
    int zero = nextReg++;
    int rhsForCheck = nextReg++;
    int rhsNonNegative = nextReg++;
    int lhs = nextReg++;
    int rhs = nextReg++;
    int result = nextReg++;

    const std::string originalEntryLabel = func.blocks.empty() ? "entry" : func.blocks.front().label;
    const std::string guardLabel = originalEntryLabel + ".modmulguard";
    const std::string fastLabel = originalEntryLabel + ".modmulfast";

    BasicBlock guard;
    guard.label = guardLabel;

    Instr aAlloca;
    aAlloca.op = Op::Alloca;
    aAlloca.dest = func.paramRegs[0];
    aAlloca.imm = 8;
    guard.instrs.push_back(std::move(aAlloca));

    Instr bAlloca;
    bAlloca.op = Op::Alloca;
    bAlloca.dest = func.paramRegs[1];
    bAlloca.imm = 8;
    guard.instrs.push_back(std::move(bAlloca));

    Instr zeroConst;
    zeroConst.op = Op::Add;
    zeroConst.dest = zero;
    zeroConst.imm = 0;
    zeroConst.type = intTy();
    guard.instrs.push_back(std::move(zeroConst));

    Instr loadBForCheck;
    loadBForCheck.op = Op::Load;
    loadBForCheck.dest = rhsForCheck;
    loadBForCheck.args = {func.paramRegs[1]};
    loadBForCheck.type = intTy();
    guard.instrs.push_back(std::move(loadBForCheck));

    Instr checkB;
    checkB.op = Op::IGe;
    checkB.dest = rhsNonNegative;
    checkB.args = {rhsForCheck, zero};
    checkB.type = intTy();
    guard.instrs.push_back(std::move(checkB));

    Instr branch;
    branch.op = Op::CondBr;
    branch.args = {rhsNonNegative};
    branch.label = fastLabel;
    branch.strVal = originalEntryLabel;
    branch.type = intTy();
    guard.instrs.push_back(std::move(branch));

    BasicBlock fast;
    fast.label = fastLabel;

    Instr loadA;
    loadA.op = Op::Load;
    loadA.dest = lhs;
    loadA.args = {func.paramRegs[0]};
    loadA.type = intTy();
    fast.instrs.push_back(std::move(loadA));

    Instr loadB;
    loadB.op = Op::Load;
    loadB.dest = rhs;
    loadB.args = {func.paramRegs[1]};
    loadB.type = intTy();
    fast.instrs.push_back(std::move(loadB));

    Instr mulRem;
    mulRem.op = Op::SMul64RemConst;
    mulRem.dest = result;
    mulRem.args = {lhs, rhs};
    mulRem.imm = modulus;
    mulRem.type = intTy();
    fast.instrs.push_back(std::move(mulRem));

    Instr ret;
    ret.op = Op::Ret;
    ret.args = {result};
    fast.instrs.push_back(std::move(ret));

    std::vector<BasicBlock> rewritten;
    rewritten.push_back(std::move(guard));
    rewritten.push_back(std::move(fast));
    for (auto& block : func.blocks) {
        rewritten.push_back(std::move(block));
    }
    func.blocks = std::move(rewritten);
}

static bool summarizeTinyHelper(const Function& func, TinyHelperSummary& summary) {
    if (func.blocks.size() != 1) return false;
    if (func.retType.prim == PrimType::Void || func.retType.isArray()) return false;
    if (func.paramRegs.size() != func.paramTypes.size()) return false;

    for (size_t i = 0; i < func.paramRegs.size(); ++i) {
        if (func.paramTypes[i].prim == PrimType::Void || func.paramTypes[i].isArray()) return false;
        summary.paramAllocaToArgIndex[func.paramRegs[i]] = static_cast<int>(i);
        summary.paramAllocas.insert(func.paramRegs[i]);
    }

    const auto& block = func.blocks.front();
    if (block.instrs.empty()) return false;
    const Instr& tail = block.instrs.back();
    if (tail.op != Op::Ret || tail.args.size() != 1) return false;
    summary.returnReg = tail.args[0];

    std::unordered_set<int> availableRegs(func.paramRegs.begin(), func.paramRegs.end());
    std::unordered_set<int> producedRegs;

    for (size_t idx = 0; idx + 1 < block.instrs.size(); ++idx) {
        const Instr& instr = block.instrs[idx];
        if (instr.op == Op::Alloca) {
            if (!summary.paramAllocas.count(instr.dest)) return false;
            continue;
        }

        if (instr.op == Op::Load) {
            if (instr.dest <= 0 || instr.args.size() != 1) return false;
            if (!summary.paramAllocas.count(instr.args[0]) && !availableRegs.count(instr.args[0]))
                return false;
            if (instr.type.prim == PrimType::Void || instr.type.isArray()) return false;
            summary.body.push_back(instr);
            availableRegs.insert(instr.dest);
            producedRegs.insert(instr.dest);
            continue;
        }

        if (instr.op == Op::GlobalAddr) {
            if (instr.dest <= 0 || instr.strVal.empty()) return false;
            summary.body.push_back(instr);
            availableRegs.insert(instr.dest);
            producedRegs.insert(instr.dest);
            continue;
        }

        if (instr.op == Op::Store) {
            if (instr.args.size() != 2 || instr.type.isArray()) return false;
            for (int arg : instr.args) {
                if (summary.paramAllocas.count(arg)) return false;
                if (!availableRegs.count(arg)) return false;
            }
            summary.body.push_back(instr);
            continue;
        }

        if (!isTinyHelperPureScalarOp(instr.op)) return false;
        if (instr.dest <= 0 || instr.type.isArray()) return false;
        for (int arg : instr.args) {
            if (summary.paramAllocas.count(arg)) return false;
            if (!availableRegs.count(arg)) return false;
        }
        summary.body.push_back(instr);
        availableRegs.insert(instr.dest);
        producedRegs.insert(instr.dest);
    }

    return producedRegs.count(summary.returnReg) != 0;
}

static std::unordered_map<std::string, TinyHelperSummary> collectTinyHelperSummaries(
    const hir::Module& module
) {
    std::unordered_map<std::string, TinyHelperSummary> summaries;
    for (const auto& func : module.funcs) {
        TinyHelperSummary summary;
        if (summarizeTinyHelper(func, summary)) {
            summaries.emplace(func.name, std::move(summary));
        }
    }
    return summaries;
}

static bool inlineTinyHelperCallInto(
    const Instr& call,
    const TinyHelperSummary& summary,
    std::vector<Instr>& rewritten,
    int& nextReg
) {
    if (call.op != Op::Call) return false;
    if (call.type.prim == PrimType::Void || call.type.isArray()) return false;
    if (call.args.size() != summary.paramAllocaToArgIndex.size()) return false;
    if (call.argTypes.size() != call.args.size()) return false;

    std::unordered_map<int, int> valueMap;

    for (const auto& instr : summary.body) {
        if (instr.op == Op::Load) {
            auto it = summary.paramAllocaToArgIndex.find(instr.args[0]);
            if (it == summary.paramAllocaToArgIndex.end()) {
                Instr cloned = instr;
                cloned.dest = (instr.dest == summary.returnReg && call.dest > 0) ? call.dest : nextReg++;
                for (int& arg : cloned.args) {
                    auto mapped = valueMap.find(arg);
                    if (mapped == valueMap.end()) return false;
                    arg = mapped->second;
                }
                rewritten.push_back(std::move(cloned));
                valueMap[instr.dest] = rewritten.back().dest;
                continue;
            }

            Instr copy;
            copy.op = Op::Copy;
            copy.dest = (instr.dest == summary.returnReg && call.dest > 0) ? call.dest : nextReg++;
            copy.args = {call.args[it->second]};
            copy.type = instr.type;
            rewritten.push_back(std::move(copy));
            valueMap[instr.dest] = rewritten.back().dest;
            continue;
        }

        Instr cloned = instr;
        if (instr.dest > 0) {
            cloned.dest = (instr.dest == summary.returnReg && call.dest > 0) ? call.dest : nextReg++;
            valueMap[instr.dest] = cloned.dest;
        }
        for (int& arg : cloned.args) {
            auto it = valueMap.find(arg);
            if (it == valueMap.end()) return false;
            arg = it->second;
        }
        rewritten.push_back(std::move(cloned));
    }

    auto retIt = valueMap.find(summary.returnReg);
    if (retIt == valueMap.end()) return false;
    if (call.dest > 0 && retIt->second != call.dest) {
        Instr copy;
        copy.op = Op::Copy;
        copy.dest = call.dest;
        copy.args = {retIt->second};
        copy.type = call.type;
        rewritten.push_back(std::move(copy));
    }
    return true;
}

static bool inlineTinyHelperCallsInFunction(
    Function& func,
    const std::unordered_map<std::string, TinyHelperSummary>& summaries
) {
    bool changed = false;
    int nextReg = computeMaxRegister(func) + 1;

    for (auto& block : func.blocks) {
        std::vector<Instr> rewritten;
        rewritten.reserve(block.instrs.size());

        for (const auto& instr : block.instrs) {
            if (instr.op == Op::Call) {
                auto it = summaries.find(instr.funcName);
                if (it != summaries.end() &&
                    inlineTinyHelperCallInto(instr, it->second, rewritten, nextReg)) {
                    changed = true;
                    continue;
                }
            }
            rewritten.push_back(instr);
        }

        block.instrs = std::move(rewritten);
    }

    return changed;
}

static void inlineTinyHelpers(hir::Module& module) {
    bool changed = true;
    while (changed) {
        changed = false;
        auto summaries = collectTinyHelperSummaries(module);
        if (summaries.empty()) break;
        for (auto& func : module.funcs) {
            if (inlineTinyHelperCallsInFunction(func, summaries)) {
                changed = true;
            }
        }
    }
}

CFGAnalysis analyzeFunctionCFG(const Function& func) {
    CFGAnalysis analysis;
    analysis.label_to_index = buildLabelToIndex(func);
    analysis.successors = buildSuccessors(func, analysis.label_to_index);
    analysis.predecessors = buildPredecessors(analysis.successors);
    auto reachable = computeEntryReachableBlocks(analysis.successors);
    discardUnreachableCFGEdges(analysis.successors, analysis.predecessors, reachable);
    analysis.dominators = computeDominators(analysis.predecessors);
    analysis.immediate_dominator = computeImmediateDominators(analysis.dominators);
    analysis.dominance_frontier = computeDominanceFrontier(
        analysis.predecessors, analysis.immediate_dominator
    );
    analysis.mem2reg_candidates = findMem2RegCandidates(func);
    return analysis;
}

std::vector<LoopSCEVPreview> previewLoopSCEVForTesting(const Function& func) {
    std::vector<LoopSCEVPreview> previews;
    auto analysis = analyzeFunctionCFG(func);
    auto loops = collectCanonicalLoops(func, analysis);

    for (const auto& loop : loops) {
        LoopSCEVPreview preview;
        preview.header_idx = loop.header_idx;
        preview.preheader_idx = loop.preheader_idx;
        preview.latch_idx = loop.latch_idx;
        preview.body_entry_idx = loop.body_entry_idx;
        preview.exit_idx = loop.exit_idx;
        preview.index_phi_reg = loop.index_phi_reg;
        preview.step_imm = loop.step_imm;
        preview.has_call = loop.has_call;
        preview.has_unknown_store = loop.has_unknown_store;
        preview.region_blocks = loop.region_blocks;

        std::unordered_set<int> seenRegs;
        for (int blockIdx : loop.region_blocks) {
            for (const auto& instr : func.blocks[blockIdx].instrs) {
                if (instr.dest <= 0 || !seenRegs.insert(instr.dest).second) continue;
                AffineExprLite affine;
                if (!tryBuildAffineExprLite(func, analysis, loop, instr.dest, affine)) continue;
                if (affine.iv_coeff == 0 && affine.invariant_terms == 0) continue;

                AffineExprPreview item;
                item.reg = instr.dest;
                item.iv_coeff = affine.iv_coeff;
                item.invariant_terms = affine.invariant_terms;
                item.const_offset = affine.const_offset;
                preview.affine_values.push_back(item);
            }
        }

        previews.push_back(std::move(preview));
    }
    return previews;
}

hir::Function previewMem2RegForTesting(hir::Function func) {
    promoteReadOnlyArrayParamBaseLoads(func);
    promoteSingleBlockAllocas(func);
    promoteDominatedSingleStoreAllocas(func);
    promoteSimpleLoopHeaderPhiAllocas(func);
    promoteAcyclicScalarAllocas(func);
    insertMergePointPhiNodes(func);
    simplifyTrivialPhiNodes(func);
    eliminateDeadPhiNodes(func);
    return func;
}

hir::Function previewPhiLoweringForTesting(hir::Function func) {
    func = previewMem2RegForTesting(std::move(func));
    lowerPhiNodesToCopies(func);
    simplifyCopyChains(func);
    eliminateDeadPhiNodes(func);
    return func;
}

static bool foldIntBinary(Op op, int32_t lhs, int32_t rhs, int32_t& out) {
    switch (op) {
    case Op::Add: out = lhs + rhs; return true;
    case Op::Sub: out = lhs - rhs; return true;
    case Op::Mul: out = lhs * rhs; return true;
    case Op::SMul64RemConst:
    case Op::ShiftRemAdd:
        return false;
    case Op::SDiv:
        if (rhs == 0) return false;
        out = lhs / rhs;
        return true;
    case Op::SRem:
        if (rhs == 0) return false;
        out = lhs % rhs;
        return true;
    case Op::IEq: out = lhs == rhs; return true;
    case Op::INe: out = lhs != rhs; return true;
    case Op::ILt: out = lhs < rhs; return true;
    case Op::ILe: out = lhs <= rhs; return true;
    case Op::IGt: out = lhs > rhs; return true;
    case Op::IGe: out = lhs >= rhs; return true;
    default: return false;
    }
}

static bool foldFloatBinary(Op op, float lhs, float rhs, Instr& instr) {
    switch (op) {
    case Op::FAdd: replaceWithFloatConst(instr, lhs + rhs); return true;
    case Op::FSub: replaceWithFloatConst(instr, lhs - rhs); return true;
    case Op::FMul: replaceWithFloatConst(instr, lhs * rhs); return true;
    case Op::FDiv:
        if (rhs == 0.0f) return false;
        replaceWithFloatConst(instr, lhs / rhs);
        return true;
    case Op::FEq: replaceWithIntConst(instr, lhs == rhs); return true;
    case Op::FNe: replaceWithIntConst(instr, lhs != rhs); return true;
    case Op::FLt: replaceWithIntConst(instr, lhs < rhs); return true;
    case Op::FLe: replaceWithIntConst(instr, lhs <= rhs); return true;
    case Op::FGt: replaceWithIntConst(instr, lhs > rhs); return true;
    case Op::FGe: replaceWithIntConst(instr, lhs >= rhs); return true;
    default: return false;
    }
}

struct LocalConstTableLoopMatch {
    int header_idx = -1;
    int preheader_idx = -1;
    int body_entry_idx = -1;
    int exit_idx = -1;
    int latch_idx = -1;
    int index_addr = -1;
    int32_t init_value = 0;
    int32_t exclusive_upper_bound = 0;
    std::vector<int> region_blocks;
    std::vector<char> in_region;
};

static bool getAllocaSizeBytes(const Function& func, int reg, int& sizeBytes) {
    for (const auto& block : func.blocks) {
        for (const auto& instr : block.instrs) {
            if (instr.op == Op::Alloca && instr.dest == reg) {
                sizeBytes = instr.imm;
                return true;
            }
        }
    }
    return false;
}

static bool matchConstIntFromReg(const Function& func, int reg, int32_t& value) {
    return getConstIntImm(func, reg, value);
}

static bool matchHeaderLoadCompareConstLoop(
    const Function& func,
    int headerIdx,
    const std::unordered_map<std::string, int>& labelToIndex,
    int& indexAddr,
    int32_t& exclusiveUpperBound,
    int& bodyEntryIdx,
    int& exitIdx
) {
    if (headerIdx < 0 || headerIdx >= static_cast<int>(func.blocks.size())) return false;
    const auto& header = func.blocks[headerIdx];
    if (header.instrs.empty()) return false;

    const Instr& tail = header.instrs.back();
    if (tail.op != Op::CondBr || tail.args.size() != 1) return false;

    RegDefInfo cmpInfo = findRegDef(func, tail.args[0]);
    if (!cmpInfo.instr || cmpInfo.block != headerIdx) return false;
    const Instr& cmp = *cmpInfo.instr;
    if (cmp.args.size() != 2) return false;

    int loadReg = -1;
    int constReg = -1;
    bool swapped = false;
    {
        RegDefInfo lhsInfo = findRegDef(func, cmp.args[0]);
        RegDefInfo rhsInfo = findRegDef(func, cmp.args[1]);
        if (lhsInfo.instr && lhsInfo.block == headerIdx &&
            lhsInfo.instr->op == Op::Load && lhsInfo.instr->args.size() == 1 &&
            matchConstIntFromReg(func, cmp.args[1], exclusiveUpperBound)) {
            loadReg = cmp.args[0];
            constReg = cmp.args[1];
        } else if (rhsInfo.instr && rhsInfo.block == headerIdx &&
                   rhsInfo.instr->op == Op::Load && rhsInfo.instr->args.size() == 1 &&
                   matchConstIntFromReg(func, cmp.args[0], exclusiveUpperBound)) {
            loadReg = cmp.args[1];
            constReg = cmp.args[0];
            swapped = true;
        } else {
            return false;
        }
    }

    const Instr* loadInstr = findRegDef(func, loadReg).instr;
    if (!loadInstr || loadInstr->op != Op::Load || loadInstr->args.size() != 1) return false;
    indexAddr = loadInstr->args[0];

    bool bodyOnTrue = true;
    switch (cmp.op) {
    case Op::ILt:
        if (swapped) return false;
        break;
    case Op::ILe:
        if (swapped) return false;
        if (exclusiveUpperBound == std::numeric_limits<int32_t>::max()) return false;
        exclusiveUpperBound += 1;
        break;
    case Op::IGt:
        if (!swapped) return false;
        break;
    case Op::IGe:
        if (!swapped) return false;
        if (exclusiveUpperBound == std::numeric_limits<int32_t>::max()) return false;
        exclusiveUpperBound += 1;
        break;
    default:
        return false;
    }

    auto bodyIt = labelToIndex.find(bodyOnTrue ? tail.label : tail.strVal);
    auto exitIt = labelToIndex.find(bodyOnTrue ? tail.strVal : tail.label);
    if (bodyIt == labelToIndex.end() || exitIt == labelToIndex.end()) return false;
    bodyEntryIdx = bodyIt->second;
    exitIdx = exitIt->second;
    (void) constReg;
    return true;
}

static bool collectSingleLatchLoopRegion(
    const Function& func,
    const CFGAnalysis& analysis,
    int headerIdx,
    int bodyEntryIdx,
    int exitIdx,
    int& preheaderIdx,
    int& latchIdx,
    std::vector<int>& regionBlocks,
    std::vector<char>& inRegion
) {
    if (headerIdx < 0 || bodyEntryIdx < 0 || exitIdx < 0) return false;

    std::vector<int> latches;
    preheaderIdx = -1;
    for (int pred : analysis.predecessors[headerIdx]) {
        if (pred != headerIdx && analysis.dominators[pred].count(headerIdx)) {
            latches.push_back(pred);
        } else {
            if (preheaderIdx >= 0) return false;
            preheaderIdx = pred;
        }
    }
    if (preheaderIdx < 0 || latches.size() != 1) return false;
    latchIdx = latches[0];
    if (analysis.successors[latchIdx].size() != 1 || analysis.successors[latchIdx][0] != headerIdx)
        return false;
    if (analysis.successors[headerIdx].size() != 2) return false;
    if (analysis.predecessors[bodyEntryIdx].size() != 1 ||
        analysis.predecessors[bodyEntryIdx][0] != headerIdx) {
        return false;
    }

    auto reachesTargetWithoutHeader = [&](int start, int target) {
        std::vector<char> seen(func.blocks.size(), 0);
        std::vector<int> worklist = {start};
        seen[start] = 1;
        while (!worklist.empty()) {
            int cur = worklist.back();
            worklist.pop_back();
            if (cur == target) return true;
            for (int succ : analysis.successors[cur]) {
                if (succ == headerIdx) continue;
                if (!seen[succ]) {
                    seen[succ] = 1;
                    worklist.push_back(succ);
                }
            }
        }
        return false;
    };

    inRegion.assign(func.blocks.size(), 0);
    regionBlocks.clear();
    {
        std::vector<int> worklist = {bodyEntryIdx};
        inRegion[bodyEntryIdx] = 1;
        while (!worklist.empty()) {
            int cur = worklist.back();
            worklist.pop_back();
            regionBlocks.push_back(cur);
            for (int succ : analysis.successors[cur]) {
                if (succ == headerIdx || succ == exitIdx) continue;
                if (!reachesTargetWithoutHeader(succ, latchIdx)) continue;
                if (!inRegion[succ]) {
                    inRegion[succ] = 1;
                    worklist.push_back(succ);
                }
            }
        }
    }
    if (!inRegion[latchIdx]) return false;

    std::unordered_set<int> regionSet(regionBlocks.begin(), regionBlocks.end());
    for (int blockIdx : regionBlocks) {
        if (!analysis.dominators[blockIdx].count(headerIdx)) return false;
        for (int pred : analysis.predecessors[blockIdx]) {
            if (pred != headerIdx && !regionSet.count(pred)) return false;
        }
        for (int succ : analysis.successors[blockIdx]) {
            if (succ != headerIdx && succ != exitIdx && !regionSet.count(succ)) return false;
        }
    }

    std::unordered_map<int, int> nodeIndex;
    for (size_t i = 0; i < regionBlocks.size(); ++i) nodeIndex[regionBlocks[i]] = static_cast<int>(i);
    std::vector<int> indegree(regionBlocks.size(), 0);
    for (size_t i = 0; i < regionBlocks.size(); ++i) {
        int blockIdx = regionBlocks[i];
        for (int pred : analysis.predecessors[blockIdx]) {
            if (pred == headerIdx) continue;
            auto it = nodeIndex.find(pred);
            if (it != nodeIndex.end()) indegree[i]++;
        }
    }
    std::vector<int> topo;
    std::vector<int> queue;
    for (size_t i = 0; i < regionBlocks.size(); ++i) {
        if (indegree[i] == 0) queue.push_back(regionBlocks[i]);
    }
    while (!queue.empty()) {
        int cur = queue.back();
        queue.pop_back();
        topo.push_back(cur);
        for (int succ : analysis.successors[cur]) {
            auto it = nodeIndex.find(succ);
            if (it == nodeIndex.end()) continue;
            if (--indegree[it->second] == 0) queue.push_back(succ);
        }
    }
    return topo.size() == regionBlocks.size();
}

static bool matchLoopInitStore(
    const Function& func,
    const BasicBlock& preheader,
    int indexAddr,
    int32_t& initValue
) {
    bool sawStore = false;
    for (const auto& instr : preheader.instrs) {
        if (instr.op != Op::Store || instr.args.size() != 2 || instr.args[0] != indexAddr) continue;
        if (!matchConstIntFromReg(func, instr.args[1], initValue)) return false;
        sawStore = true;
    }
    return sawStore;
}

static bool matchLoopStepOneUpdate(
    const Function& func,
    const std::vector<int>& regionBlocks,
    int latchIdx,
    int indexAddr
) {
    int storeBlock = -1;
    int storeValue = -1;
    for (int blockIdx : regionBlocks) {
        const auto& block = func.blocks[blockIdx];
        for (const auto& instr : block.instrs) {
            if (instr.op == Op::Store && instr.args.size() == 2 && instr.args[0] == indexAddr) {
                if (storeBlock >= 0) return false;
                storeBlock = blockIdx;
                storeValue = instr.args[1];
            }
        }
    }
    if (storeBlock != latchIdx || storeValue < 0) return false;
    const Instr* def = findRegDef(func, storeValue).instr;
    if (!def || def->op != Op::Add || def->args.size() != 2) return false;

    int32_t stepImm = 0;
    const Instr* lhs = findRegDef(func, def->args[0]).instr;
    const Instr* rhs = findRegDef(func, def->args[1]).instr;
    bool lhsIsLoad = lhs && lhs->op == Op::Load && lhs->args.size() == 1 && lhs->args[0] == indexAddr;
    bool rhsIsLoad = rhs && rhs->op == Op::Load && rhs->args.size() == 1 && rhs->args[0] == indexAddr;
    if (lhsIsLoad == rhsIsLoad) return false;
    int constReg = lhsIsLoad ? def->args[1] : def->args[0];
    return matchConstIntFromReg(func, constReg, stepImm) && stepImm == 1;
}

static bool collectLocalConstTableCandidates(
    const Function& func,
    const std::vector<char>& inRegion,
    int indexAddr,
    int tripCount,
    std::unordered_map<int, int>& candidateLengths
) {
    candidateLengths.clear();
    std::unordered_map<int, std::unordered_set<int>> derivedGeps;

    for (size_t blockIdx = 0; blockIdx < func.blocks.size(); ++blockIdx) {
        const auto& block = func.blocks[blockIdx];
        for (const auto& instr : block.instrs) {
            if (instr.op == Op::GEP && instr.args.size() == 2) {
                int baseReg = instr.args[0];
                int sizeBytes = 0;
                if (!getAllocaSizeBytes(func, baseReg, sizeBytes)) continue;
                if (sizeBytes <= 4 || sizeBytes % 4 != 0) continue;
                if (sizeBytes / 4 != tripCount) continue;
                derivedGeps[baseReg].insert(instr.dest);
            }
        }
    }

    for (size_t blockIdx = 0; blockIdx < func.blocks.size(); ++blockIdx) {
        const auto& block = func.blocks[blockIdx];
        for (const auto& instr : block.instrs) {
            if (instr.op == Op::Store && instr.args.size() == 2 && instr.args[0] == indexAddr) continue;

            for (size_t argIndex = 0; argIndex < instr.args.size(); ++argIndex) {
                int arg = instr.args[argIndex];
                for (const auto& [baseReg, geps] : derivedGeps) {
                    if (arg == baseReg) {
                        if (!(instr.op == Op::GEP && argIndex == 0)) return false;
                    }
                    if (!geps.count(arg)) continue;
                    if (argIndex != 0) return false;
                    if (instr.op == Op::Store) {
                        if (!inRegion[blockIdx]) return false;
                        candidateLengths[baseReg] = tripCount;
                    } else if (instr.op == Op::Load) {
                        if (inRegion[blockIdx]) return false;
                    } else {
                        return false;
                    }
                }
            }
        }
    }

    return !candidateLengths.empty();
}

static bool simulateLocalConstTableLoop(
    const Function& func,
    const std::unordered_map<std::string, int>& labelToIndex,
    const LocalConstTableLoopMatch& match,
    const std::unordered_map<int, int>& candidateLengths,
    std::unordered_map<int, std::vector<int32_t>>& values
) {
    values.clear();
    std::unordered_map<int, std::vector<char>> seen;
    for (const auto& [baseReg, len] : candidateLengths) {
        values[baseReg] = std::vector<int32_t>(len, 0);
        seen[baseReg] = std::vector<char>(len, 0);
    }

    std::unordered_map<int, int32_t> constCache;
    std::unordered_set<int> missingConsts;
    auto resolveConstOutside = [&](int reg, int32_t& out) {
        auto it = constCache.find(reg);
        if (it != constCache.end()) {
            out = it->second;
            return true;
        }
        if (missingConsts.count(reg)) return false;
        int32_t value = 0;
        if (!matchConstIntFromReg(func, reg, value)) {
            missingConsts.insert(reg);
            return false;
        }
        constCache[reg] = value;
        out = value;
        return true;
    };

    auto computeBinary = [&](Op op, int32_t lhs, int32_t rhs, int32_t& out) {
        switch (op) {
        case Op::Add: return narrowConstInt(static_cast<int64_t>(lhs) + static_cast<int64_t>(rhs), out);
        case Op::Sub: return narrowConstInt(static_cast<int64_t>(lhs) - static_cast<int64_t>(rhs), out);
        case Op::Mul: return narrowConstInt(static_cast<int64_t>(lhs) * static_cast<int64_t>(rhs), out);
        case Op::SDiv:
            if (rhs == 0) return false;
            out = lhs / rhs;
            return true;
        case Op::SRem:
            if (rhs == 0) return false;
            out = lhs % rhs;
            return true;
        case Op::IEq: out = lhs == rhs; return true;
        case Op::INe: out = lhs != rhs; return true;
        case Op::ILt: out = lhs < rhs; return true;
        case Op::ILe: out = lhs <= rhs; return true;
        case Op::IGt: out = lhs > rhs; return true;
        case Op::IGe: out = lhs >= rhs; return true;
        default:
            return false;
        }
    };

    for (int32_t iter = match.init_value; iter < match.exclusive_upper_bound; ++iter) {
        std::unordered_map<int, int32_t> regValues;
        std::unordered_map<int, std::pair<int, int32_t>> gepValues;
        int32_t indexValue = iter;
        int blockIdx = match.body_entry_idx;
        int stepBudget = static_cast<int>(match.region_blocks.size()) + 4;
        while (true) {
            if (stepBudget-- <= 0) return false;
            if (blockIdx == match.header_idx) {
                if (indexValue != iter + 1) return false;
                break;
            }
            if (blockIdx == match.exit_idx || blockIdx < 0 ||
                blockIdx >= static_cast<int>(func.blocks.size()) ||
                !match.in_region[blockIdx]) {
                return false;
            }

            const auto& block = func.blocks[blockIdx];
            int nextBlock = -1;
            for (const auto& instr : block.instrs) {
                auto resolveInt = [&](int reg, int32_t& out) {
                    auto it = regValues.find(reg);
                    if (it != regValues.end()) {
                        out = it->second;
                        return true;
                    }
                    return resolveConstOutside(reg, out);
                };

                switch (instr.op) {
                case Op::Add:
                    if (instr.dest > 0) {
                        if (instr.args.empty()) {
                            regValues[instr.dest] = instr.imm;
                        } else if (instr.args.size() == 2) {
                            int32_t lhs = 0, rhs = 0, result = 0;
                            if (!resolveInt(instr.args[0], lhs) ||
                                !resolveInt(instr.args[1], rhs) ||
                                !computeBinary(instr.op, lhs, rhs, result)) {
                                return false;
                            }
                            regValues[instr.dest] = result;
                        } else {
                            return false;
                        }
                    }
                    break;
                case Op::Copy:
                    if (instr.dest <= 0 || instr.args.size() != 1) return false;
                    {
                        int32_t value = 0;
                        if (!resolveInt(instr.args[0], value)) return false;
                        regValues[instr.dest] = value;
                    }
                    break;
                case Op::Sub:
                    if (instr.dest <= 0) return false;
                    if (instr.args.size() == 1) {
                        int32_t operand = 0, result = 0;
                        if (!resolveInt(instr.args[0], operand) ||
                            !narrowConstInt(-static_cast<int64_t>(operand), result)) {
                            return false;
                        }
                        regValues[instr.dest] = result;
                    } else if (instr.args.size() == 2) {
                        int32_t lhs = 0, rhs = 0, result = 0;
                        if (!resolveInt(instr.args[0], lhs) ||
                            !resolveInt(instr.args[1], rhs) ||
                            !computeBinary(instr.op, lhs, rhs, result)) {
                            return false;
                        }
                        regValues[instr.dest] = result;
                    } else {
                        return false;
                    }
                    break;
                case Op::Mul:
                case Op::SDiv:
                case Op::SRem:
                case Op::IEq:
                case Op::INe:
                case Op::ILt:
                case Op::ILe:
                case Op::IGt:
                case Op::IGe:
                    if (instr.dest <= 0 || instr.args.size() != 2) return false;
                    {
                        int32_t lhs = 0, rhs = 0, result = 0;
                        if (!resolveInt(instr.args[0], lhs) ||
                            !resolveInt(instr.args[1], rhs) ||
                            !computeBinary(instr.op, lhs, rhs, result)) {
                            return false;
                        }
                        regValues[instr.dest] = result;
                    }
                    break;
                case Op::Load:
                    if (instr.dest <= 0 || instr.args.size() != 1) return false;
                    if (instr.args[0] != match.index_addr) return false;
                    regValues[instr.dest] = indexValue;
                    break;
                case Op::GEP:
                    if (instr.dest <= 0 || instr.args.size() != 2) return false;
                    if (!candidateLengths.count(instr.args[0])) return false;
                    {
                        int32_t offset = 0;
                        if (!resolveInt(instr.args[1], offset)) return false;
                        gepValues[instr.dest] = {instr.args[0], offset};
                    }
                    break;
                case Op::Store:
                    if (instr.args.size() != 2) return false;
                    if (instr.args[0] == match.index_addr) {
                        int32_t nextValue = 0;
                        if (!resolveInt(instr.args[1], nextValue)) return false;
                        indexValue = nextValue;
                        break;
                    }
                    {
                        auto gepIt = gepValues.find(instr.args[0]);
                        if (gepIt == gepValues.end()) return false;
                        int baseReg = gepIt->second.first;
                        int32_t offset = gepIt->second.second;
                        int32_t storedValue = 0;
                        if (!resolveInt(instr.args[1], storedValue)) return false;
                        auto valIt = values.find(baseReg);
                        auto seenIt = seen.find(baseReg);
                        if (valIt == values.end() || seenIt == seen.end()) return false;
                        if (offset < 0 || offset >= static_cast<int32_t>(valIt->second.size())) return false;
                        if (seenIt->second[offset]) return false;
                        seenIt->second[offset] = 1;
                        valIt->second[offset] = storedValue;
                    }
                    break;
                case Op::Br:
                    nextBlock = labelToIndex.at(instr.label);
                    break;
                case Op::CondBr:
                    if (instr.args.size() != 1) return false;
                    {
                        int32_t condValue = 0;
                        if (!resolveInt(instr.args[0], condValue)) return false;
                        nextBlock = labelToIndex.at(condValue ? instr.label : instr.strVal);
                    }
                    break;
                default:
                    return false;
                }
                if (instr.op == Op::Br || instr.op == Op::CondBr) break;
            }
            if (nextBlock < 0) return false;
            blockIdx = nextBlock;
        }
    }

    for (const auto& [baseReg, table] : values) {
        const auto& baseSeen = seen[baseReg];
        for (char flag : baseSeen) {
            if (!flag) return false;
        }
        if (table.empty()) return false;
    }
    return true;
}

static std::string makeLocalConstTableGlobalName(
    const hir::Module& module,
    const std::string& funcName,
    int serial
) {
    auto exists = [&](const std::string& name) {
        for (const auto& [globalName, _] : module.globals) {
            if (globalName == name) return true;
        }
        for (const auto& [globalName, _] : module.globalInits) {
            if (globalName == name) return true;
        }
        return false;
    };

    std::string base = "__o1_local_const_table_" + funcName + "_" + std::to_string(serial);
    if (!exists(base)) return base;
    int suffix = 1;
    while (exists(base + "_" + std::to_string(suffix))) ++suffix;
    return base + "_" + std::to_string(suffix);
}

static bool tryStaticizeLocalConstTableLoop(
    hir::Module& module,
    Function& func,
    int& syntheticSerial
) {
    if (func.blocks.empty()) return false;

    auto analysis = analyzeFunctionCFG(func);
    auto labelToIndex = buildLabelToIndex(func);

    for (size_t headerIdx = 0; headerIdx < func.blocks.size(); ++headerIdx) {
        LocalConstTableLoopMatch match;
        match.header_idx = static_cast<int>(headerIdx);
        if (!matchHeaderLoadCompareConstLoop(
                func,
                static_cast<int>(headerIdx),
                labelToIndex,
                match.index_addr,
                match.exclusive_upper_bound,
                match.body_entry_idx,
                match.exit_idx
            )) {
            continue;
        }
        if (!collectSingleLatchLoopRegion(
                func,
                analysis,
                static_cast<int>(headerIdx),
                match.body_entry_idx,
                match.exit_idx,
                match.preheader_idx,
                match.latch_idx,
                match.region_blocks,
                match.in_region
            )) {
            continue;
        }
        if (!matchLoopInitStore(
                func,
                func.blocks[match.preheader_idx],
                match.index_addr,
                match.init_value
            )) {
            continue;
        }
        if (!matchLoopStepOneUpdate(func, match.region_blocks, match.latch_idx, match.index_addr))
            continue;
        if (match.init_value != 0) continue;
        if (match.exclusive_upper_bound <= 0 || match.exclusive_upper_bound > 256) continue;

        std::unordered_map<int, int> candidateLengths;
        if (!collectLocalConstTableCandidates(
                func,
                match.in_region,
                match.index_addr,
                match.exclusive_upper_bound - match.init_value,
                candidateLengths
            )) {
            continue;
        }

        std::unordered_map<int, std::vector<int32_t>> values;
        if (!simulateLocalConstTableLoop(func, labelToIndex, match, candidateLengths, values))
            continue;

        std::unordered_map<int, std::string> promotedNames;
        for (const auto& [baseReg, table] : values) {
            std::string globalName = makeLocalConstTableGlobalName(module, func.name, syntheticSerial++);
            promotedNames[baseReg] = globalName;
            module.globals.push_back({globalName, common::Type{common::PrimType::Int, {static_cast<int>(table.size())}}});
            module.globalInits.push_back({globalName, table});
        }

        for (auto& block : func.blocks) {
            std::vector<Instr> rewritten;
            rewritten.reserve(block.instrs.size() + 2);
            bool isPreheader = block.label == func.blocks[match.preheader_idx].label;
            bool insertedFinalIndex = false;
            for (auto instr : block.instrs) {
                if (instr.op == Op::Alloca && promotedNames.count(instr.dest)) {
                    instr.op = Op::GlobalAddr;
                    instr.imm = 0;
                    instr.args.clear();
                    instr.type = common::ptrTy();
                    instr.label.clear();
                    instr.strVal = promotedNames[instr.dest];
                    rewritten.push_back(std::move(instr));
                    continue;
                }
                if (isPreheader && instr.op == Op::Store && instr.args.size() == 2 &&
                    instr.args[0] == match.index_addr) {
                    continue;
                }
                if (isPreheader && !insertedFinalIndex &&
                    instr.op == Op::Br && instr.label == func.blocks[match.header_idx].label) {
                    Instr finalConst;
                    finalConst.op = Op::Add;
                    finalConst.dest = nextVirtualReg(func);
                    finalConst.imm = match.exclusive_upper_bound;
                    finalConst.type = intTy();
                    rewritten.push_back(std::move(finalConst));

                    Instr finalStore;
                    finalStore.op = Op::Store;
                    finalStore.args = {match.index_addr, rewritten.back().dest};
                    finalStore.type = intTy();
                    rewritten.push_back(std::move(finalStore));

                    instr.label = func.blocks[match.exit_idx].label;
                    insertedFinalIndex = true;
                }
                rewritten.push_back(std::move(instr));
            }
            block.instrs = std::move(rewritten);
        }

        pruneUnreachableBlocks(func);
        return true;
    }

    return false;
}

static void staticizeLocalConstTables(hir::Module& module) {
    int syntheticSerial = 0;
    bool changed = true;
    while (changed) {
        changed = false;
        for (auto& func : module.funcs) {
            if (tryStaticizeLocalConstTableLoop(module, func, syntheticSerial)) {
                changed = true;
            }
        }
    }
}

void PassManager::runO1(hir::Module& module) {
    auto bitLoopHelperKinds = collectBitLoopHelperKinds(module);
    rewriteBitLoopHelpers(module);
    inlineBitLoopFastPaths(module, bitLoopHelperKinds);
    auto tailRecHelpers = rewriteSelfTailRecursions(module);
    inlineSelfTailRecHelperCalls(module, tailRecHelpers);
    inlineTinyHelpers(module);
    staticizeLocalConstTables(module);
    for (auto& func : module.funcs) {
        promoteReadOnlyArrayParamBaseLoads(func);
        promoteSingleBlockAllocas(func);
        promoteDominatedSingleStoreAllocas(func);
        promoteSimpleLoopHeaderPhiAllocas(func);
        promoteAcyclicScalarAllocas(func);
        insertMergePointPhiNodes(func);
        simplifyTrivialPhiNodes(func);
        eliminateDeadPhiNodes(func);
        hoistLoopInvariantGlobalAddrs(func);
        for (auto& block : func.blocks) {
            std::unordered_map<int, int32_t> intConsts;
            std::unordered_map<int, float> floatConsts;

            for (auto& instr : block.instrs) {
                if (instr.dest > 0) {
                    intConsts.erase(instr.dest);
                    floatConsts.erase(instr.dest);
                }

                if (instr.op == Op::Add && instr.args.empty()) {
                    if (instr.dest > 0) intConsts[instr.dest] = instr.imm;
                    continue;
                }
                if (instr.op == Op::FAdd && instr.args.empty()) {
                    if (instr.dest > 0) floatConsts[instr.dest] = instr.fImm;
                    continue;
                }

                if (instr.op == Op::CondBr && instr.args.size() == 1) {
                    auto ii = intConsts.find(instr.args[0]);
                    if (ii != intConsts.end()) {
                        replaceWithBranch(instr, ii->second ? instr.label : instr.strVal);
                        continue;
                    }
                    auto fi = floatConsts.find(instr.args[0]);
                    if (fi != floatConsts.end()) {
                        replaceWithBranch(instr, fi->second != 0.0f ? instr.label : instr.strVal);
                        continue;
                    }
                }

                if (instr.args.size() == 1) {
                    auto ii = intConsts.find(instr.args[0]);
                    auto fi = floatConsts.find(instr.args[0]);
                    if (instr.op == Op::Copy && ii != intConsts.end()) {
                        replaceWithIntConst(instr, ii->second);
                        intConsts[instr.dest] = instr.imm;
                    } else if (instr.op == Op::Copy && fi != floatConsts.end()) {
                        replaceWithFloatConst(instr, fi->second);
                        floatConsts[instr.dest] = instr.fImm;
                    } else if (instr.op == Op::Sub && ii != intConsts.end()) {
                        replaceWithIntConst(instr, -ii->second);
                        intConsts[instr.dest] = instr.imm;
                    } else if (instr.op == Op::FSub && fi != floatConsts.end()) {
                        replaceWithFloatConst(instr, -fi->second);
                        floatConsts[instr.dest] = instr.fImm;
                    } else if (instr.op == Op::SIToFP && ii != intConsts.end()) {
                        replaceWithFloatConst(instr, static_cast<float>(ii->second));
                        floatConsts[instr.dest] = instr.fImm;
                    } else if (instr.op == Op::FPToSI && fi != floatConsts.end()) {
                        replaceWithIntConst(instr, static_cast<int32_t>(fi->second));
                        intConsts[instr.dest] = instr.imm;
                    }
                    continue;
                }

                if (instr.args.size() == 2) {
                    auto li = intConsts.find(instr.args[0]);
                    auto ri = intConsts.find(instr.args[1]);
                    if (li != intConsts.end() && ri != intConsts.end()) {
                        int32_t value = 0;
                        if (foldIntBinary(instr.op, li->second, ri->second, value)) {
                            replaceWithIntConst(instr, value);
                            intConsts[instr.dest] = instr.imm;
                            continue;
                        }
                    }

                    auto lf = floatConsts.find(instr.args[0]);
                    auto rf = floatConsts.find(instr.args[1]);
                    if (lf != floatConsts.end() && rf != floatConsts.end()) {
                        if (foldFloatBinary(instr.op, lf->second, rf->second, instr)) {
                            if (instr.op == Op::FAdd && instr.args.empty())
                                floatConsts[instr.dest] = instr.fImm;
                            else
                                intConsts[instr.dest] = instr.imm;
                        }
                    }
                }
            }
        }
        recognizeZeroFillLoops(func);
        recognizeFixedTripBytePatternFillLoops(func);
        recognizeDynamicZeroFillLoops(func);
        recognizeMemoryIndexDynamicZeroFillLoops(func);
        for (int i = 0; i < 4 && fuseAdjacentSameBoundSimpleLoops(func); ++i) {}
        reduceLinearLoopGeps(func);
        pruneUnreachableBlocks(func);
        hoistSimpleLoopInvariantComputations(func);
        recognizeZeroFillLoops(func);
        recognizeFixedTripBytePatternFillLoops(func);
        recognizeDynamicZeroFillLoops(func);
        recognizeMemoryIndexDynamicZeroFillLoops(func);
        for (int i = 0; i < 4 && fuseAdjacentSameBoundSimpleLoops(func); ++i) {}
        pruneUnreachableBlocks(func);
        reduceLinearLoopGeps(func);
        collapseTrivialBranchOnlyBlocks(func);
        collapseSelfLoopTrampolineBlocks(func);
        pruneUnreachableBlocks(func);
        combineShiftRemAdds(func);
        promoteLoopLocalRmwAccumulators(func);
        simplifyBlockLocalScalarComputations(func);
        splitBlockLocalRmwGepAddresses(func);
        simplifyCopyChains(func);
        eliminateDeadScalarComputations(func);
    }
    rewriteStateStepModLoops(module);
    rewriteRecursiveModMulHelpers(module);
}

} // namespace opt
