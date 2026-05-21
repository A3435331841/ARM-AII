#include "opt/pass.h"
#include "ir/hir.h"

#include <algorithm>
#include <unordered_map>
#include <vector>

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

int computeMaxReg(const Function& func) {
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

bool isCloneablePure(const Instr& inst) {
    switch (inst.op) {
        case Op::Copy:
        case Op::Add:
        case Op::Sub:
        case Op::Mul:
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
        case Op::Load:
        case Op::GEP:
        case Op::SIToFP:
        case Op::FPToSI:
            return true;
        default:
            return false;
    }
}

bool cloneBranchPrefix(const BasicBlock& branch,
                       size_t count,
                       std::vector<Instr>& clones,
                       int& nextReg,
                       std::unordered_map<int, int>& regMap) {
    for (size_t ii = 0; ii < count; ++ii) {
        const auto& inst = branch.instrs[ii];
        if (!isCloneablePure(inst)) return false;

        Instr cloned = inst;
        for (int& arg : cloned.args) {
            auto it = regMap.find(arg);
            if (it != regMap.end()) arg = it->second;
        }
        if (inst.dest > 0) {
            int newDest = nextReg++;
            regMap[inst.dest] = newDest;
            cloned.dest = newDest;
        }
        clones.push_back(std::move(cloned));
    }
    return true;
}

int remapValue(int reg, const std::unordered_map<int, int>& regMap) {
    auto it = regMap.find(reg);
    return it != regMap.end() ? it->second : reg;
}

struct IfConvCandidate {
    int header = -1;
    int thenBlock = -1;
    int elseBlock = -1;
    int mergeBlock = -1;
    bool returnCase = false;
    int sharedAddr = -1;
    int thenValue = -1;
    int elseValue = -1;
    common::Type resultType;
    std::vector<Instr> thenClones;
    std::vector<Instr> elseClones;
};

bool matchIfConversionCandidate(const Function& func,
                                int headerIdx,
                                const std::unordered_map<std::string, int>& labelToIndex,
                                int& nextReg,
                                IfConvCandidate& candidate) {
    if (headerIdx < 0 || headerIdx >= static_cast<int>(func.blocks.size())) return false;
    const auto& header = func.blocks[headerIdx];
    if (header.instrs.empty()) return false;
    const auto& term = header.instrs.back();
    if (term.op != Op::CondBr || term.args.size() != 1 || term.label.empty() || term.strVal.empty()) return false;

    auto thenIt = labelToIndex.find(term.label);
    auto elseIt = labelToIndex.find(term.strVal);
    if (thenIt == labelToIndex.end() || elseIt == labelToIndex.end()) return false;

    const int thenIdx = thenIt->second;
    const int elseIdx = elseIt->second;
    const auto& thenBlock = func.blocks[thenIdx];
    const auto& elseBlock = func.blocks[elseIdx];
    if (thenBlock.instrs.empty() || elseBlock.instrs.empty()) return false;

    candidate = {};
    candidate.header = headerIdx;
    candidate.thenBlock = thenIdx;
    candidate.elseBlock = elseIdx;

    if (thenBlock.instrs.back().op == Op::Ret && elseBlock.instrs.back().op == Op::Ret) {
        if (thenBlock.instrs.back().args.size() != 1 || elseBlock.instrs.back().args.size() != 1) return false;
        std::unordered_map<int, int> thenMap;
        std::unordered_map<int, int> elseMap;
        if (!cloneBranchPrefix(thenBlock, thenBlock.instrs.size() - 1, candidate.thenClones, nextReg, thenMap)) return false;
        if (!cloneBranchPrefix(elseBlock, elseBlock.instrs.size() - 1, candidate.elseClones, nextReg, elseMap)) return false;

        candidate.returnCase = true;
        candidate.thenValue = remapValue(thenBlock.instrs.back().args[0], thenMap);
        candidate.elseValue = remapValue(elseBlock.instrs.back().args[0], elseMap);
        candidate.resultType = func.retType;
        return true;
    }

    if (thenBlock.instrs.size() < 2 || elseBlock.instrs.size() < 2) return false;
    const auto& thenTerm = thenBlock.instrs.back();
    const auto& elseTerm = elseBlock.instrs.back();
    const auto& thenStore = thenBlock.instrs[thenBlock.instrs.size() - 2];
    const auto& elseStore = elseBlock.instrs[elseBlock.instrs.size() - 2];
    if (thenTerm.op != Op::Br || elseTerm.op != Op::Br || thenTerm.label != elseTerm.label) return false;
    if (thenStore.op != Op::Store || elseStore.op != Op::Store) return false;
    if (thenStore.args.size() != 2 || elseStore.args.size() != 2) return false;
    if (thenStore.args[0] != elseStore.args[0]) return false;

    std::unordered_map<int, int> thenMap;
    std::unordered_map<int, int> elseMap;
    if (!cloneBranchPrefix(thenBlock, thenBlock.instrs.size() - 2, candidate.thenClones, nextReg, thenMap)) return false;
    if (!cloneBranchPrefix(elseBlock, elseBlock.instrs.size() - 2, candidate.elseClones, nextReg, elseMap)) return false;

    candidate.mergeBlock = labelToIndex.at(thenTerm.label);
    candidate.sharedAddr = thenStore.args[0];
    candidate.thenValue = remapValue(thenStore.args[1], thenMap);
    candidate.elseValue = remapValue(elseStore.args[1], elseMap);
    candidate.resultType = thenStore.type;
    return true;
}

} // namespace

class IfConversionPass : public Pass {
public:
    std::string name() const override { return "if-conversion"; }
    AnalysisKey invalidates() const override {
        return AnalysisKey::CFG | AnalysisKey::DominatorTree | AnalysisKey::LoopInfo | AnalysisKey::UseCount;
    }

    bool run(Function& func, AnalysisManager& /*am*/) override {
        if (func.blocks.empty()) return false;

        std::unordered_map<std::string, int> labelToIndex;
        for (int bi = 0; bi < static_cast<int>(func.blocks.size()); ++bi) {
            labelToIndex[func.blocks[bi].label] = bi;
        }

        int nextReg = computeMaxReg(func) + 1;
        for (int bi = 0; bi < static_cast<int>(func.blocks.size()); ++bi) {
            IfConvCandidate candidate;
            if (!matchIfConversionCandidate(func, bi, labelToIndex, nextReg, candidate)) continue;

            auto& header = func.blocks[candidate.header];
            auto insertPos = header.instrs.end() - 1;

            for (auto& inst : candidate.thenClones) {
                insertPos = header.instrs.insert(insertPos, std::move(inst));
                ++insertPos;
            }
            for (auto& inst : candidate.elseClones) {
                insertPos = header.instrs.insert(insertPos, std::move(inst));
                ++insertPos;
            }

            Instr select;
            select.op = Op::Select;
            select.dest = nextReg++;
            select.args = {header.instrs.back().args[0], candidate.thenValue, candidate.elseValue};
            select.type = candidate.resultType;
            const int selectDest = select.dest;
            insertPos = header.instrs.insert(insertPos, std::move(select));
            ++insertPos;

            if (candidate.returnCase) {
                Instr ret;
                ret.op = Op::Ret;
                ret.args = {selectDest};
                ret.type = func.retType;
                header.instrs.back() = std::move(ret);
            } else {
                Instr store;
                store.op = Op::Store;
                store.args = {candidate.sharedAddr, selectDest};
                store.type = candidate.resultType;
                insertPos = header.instrs.insert(insertPos, std::move(store));
                ++insertPos;

                Instr br;
                br.op = Op::Br;
                br.label = func.blocks[candidate.mergeBlock].label;
                header.instrs.back() = std::move(br);
            }
            return true;
        }
        return false;
    }
};

REGISTER_PASS(IfConversionPass);
