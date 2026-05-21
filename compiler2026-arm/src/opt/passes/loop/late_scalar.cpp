#include "opt/pass.h"
#include "ir/hir.h"

#include <unordered_map>

using namespace hir;

class LoadStoreForwardPass : public Pass {
public:
    std::string name() const override { return "load-store-forward"; }
    AnalysisKey invalidates() const override { return AnalysisKey::UseCount; }

    bool run(Function& func, AnalysisManager& /*am*/) override {
        bool changed = false;
        for (auto& block : func.blocks) {
            std::unordered_map<int, int> lastStored;
            for (auto& inst : block.instrs) {
                if (inst.op == Op::Store && inst.args.size() == 2) {
                    lastStored[inst.args[0]] = inst.args[1];
                } else if (inst.op == Op::Load && inst.args.size() == 1) {
                    auto it = lastStored.find(inst.args[0]);
                    if (it != lastStored.end()) {
                        inst.op = Op::Copy;
                        inst.args = {it->second};
                        changed = true;
                    }
                } else if (inst.op == Op::Call || inst.op == Op::SysYCall ||
                           inst.op == Op::MemZero || inst.op == Op::MemSet || inst.op == Op::MemCopy) {
                    lastStored.clear();
                }
            }
        }
        return changed;
    }
};

REGISTER_PASS(LoadStoreForwardPass);

class DeadStoreElimPass : public Pass {
public:
    std::string name() const override { return "dead-store-elim"; }
    AnalysisKey invalidates() const override { return AnalysisKey::UseCount; }

    bool run(Function& func, AnalysisManager& /*am*/) override {
        bool changed = false;
        for (auto& block : func.blocks) {
            std::unordered_map<int, size_t> lastStoreIndex;
            std::vector<char> remove(block.instrs.size(), 0);
            for (size_t i = 0; i < block.instrs.size(); ++i) {
                auto& inst = block.instrs[i];
                if (inst.op == Op::Store && inst.args.size() == 2) {
                    auto it = lastStoreIndex.find(inst.args[0]);
                    if (it != lastStoreIndex.end()) {
                        remove[it->second] = 1;
                    }
                    lastStoreIndex[inst.args[0]] = i;
                } else if (inst.op == Op::Load && inst.args.size() == 1) {
                    lastStoreIndex.erase(inst.args[0]);
                } else if (inst.op == Op::Call || inst.op == Op::SysYCall ||
                           inst.op == Op::MemZero || inst.op == Op::MemSet || inst.op == Op::MemCopy) {
                    lastStoreIndex.clear();
                }
            }

            std::vector<Instr> kept;
            kept.reserve(block.instrs.size());
            for (size_t i = 0; i < block.instrs.size(); ++i) {
                if (remove[i]) {
                    changed = true;
                    continue;
                }
                kept.push_back(std::move(block.instrs[i]));
            }
            block.instrs = std::move(kept);
        }
        return changed;
    }
};

REGISTER_PASS(DeadStoreElimPass);
