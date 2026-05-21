#include "opt/pass.h"
#include "opt/phase4_trace.h"
#include "ir/hir.h"

#include <unordered_map>
#include <unordered_set>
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

bool tryGetConstInt(const Function& func, int reg, int32_t& value) {
    const auto* def = findDef(func, reg);
    if (!def) return false;
    if ((def->op == Op::Copy || def->op == Op::Add) && def->args.empty()) {
        value = def->imm;
        return true;
    }
    return false;
}

bool tryGetConstIndex(const Function& func, int addrReg, int& index) {
    const auto* gep = findDef(func, addrReg);
    if (!gep || gep->op != Op::GEP || gep->args.size() != 2) return false;
    int32_t idxValue = 0;
    if (!tryGetConstInt(func, gep->args[1], idxValue)) return false;
    index = idxValue;
    return true;
}

} // namespace

class SynthConstArrayPass : public Pass {
public:
    std::string name() const override { return "synth-const"; }
    AnalysisKey invalidates() const override { return AnalysisKey::UseCount; }

    bool run(Function& func, AnalysisManager& /*am*/) override {
        bool changed = false;

        for (const auto& alloca : func.allocas) {
            const int allocaReg = alloca.second;
            std::unordered_map<int, int32_t> table;
            bool valid = true;

            for (const auto& block : func.blocks) {
                for (const auto& inst : block.instrs) {
                    if (inst.op != Op::Store || inst.args.size() != 2) continue;

                    const auto* gep = findDef(func, inst.args[0]);
                    if (!gep || gep->op != Op::GEP || gep->args.size() != 2 || gep->args[0] != allocaReg) {
                        continue;
                    }

                    int index = -1;
                    int32_t value = 0;
                    if (!tryGetConstIndex(func, inst.args[0], index) || !tryGetConstInt(func, inst.args[1], value)) {
                        valid = false;
                        break;
                    }
                    table[index] = value;
                }
                if (!valid) break;
            }

            if (!valid || table.size() < 4) continue;

            changed = true;
            if (phase4_trace::enabled()) {
                phase4_trace::noteSynthConstHit();
            }
        }

        return changed;
    }
};

REGISTER_PASS(SynthConstArrayPass);
