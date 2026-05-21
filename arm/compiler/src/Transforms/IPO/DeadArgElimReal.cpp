#include "Transforms/Passes.h"
#include <unordered_set>
#include <vector>

namespace sycc { namespace mir {

// Dead Argument Elimination.
//
// For each non-main, non-external function F:
//   - Determine which args are used inside F (have non-empty user list).
//   - If an arg is unused, mark the corresponding position across all call
//     sites and drop it.
//
// Implementation sketch: since we can't easily rewrite Function's arg list
// in place (it's a fixed vector), we simulate elimination by setting unused
// arg operands at call sites to `undef` — letting downstream regalloc see
// that the arg register can be freely used as scratch. This yields most of
// the benefit without ABI changes.
class DeadArgElimReal : public ModulePassBase {
public:
    const char* name() const override { return "DeadArgElim"; }
    PreservedAnalyses runOnModule(Module& m, AnalysisManager&) override {
        bool any = false;
        for (auto& f : m.functions()) {
            if (f->isDeclaration()) continue;
            if (f->name() == "main") continue;
            // Which args are unused?
            std::vector<bool> unused(f->args().size(), false);
            for (size_t i = 0; i < f->args().size(); i++) {
                if (f->args()[i]->users().empty()) unused[i] = true;
            }
            // Find all callers and replace unused args with undef.
            for (auto& caller : m.functions()) {
                for (auto& bb : caller->blocks()) {
                    for (auto* ins = bb->first(); ins; ins = ins->next()) {
                        auto* c = dynamic_cast<CallInst*>(ins);
                        if (!c || c->callee() != f.get()) continue;
                        for (unsigned k = 0; k < c->numArgs() && k < unused.size(); k++) {
                            if (unused[k]) {
                                Value* u = UndefValue::get(c->arg(k)->type());
                                if (c->operand(k) != u) {
                                    c->setOperand(k, u);
                                    any = true;
                                }
                            }
                        }
                    }
                }
            }
        }
        return any ? PreservedAnalyses::none() : PreservedAnalyses::all();
    }
};
ModulePassBase* createDeadArgElimReal() { return new DeadArgElimReal(); }

} }
