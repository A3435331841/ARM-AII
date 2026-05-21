#include "Analysis/GlobalsModRef.h"

namespace sycc { namespace mir {

GlobalsModRef GlobalsModRefAnalysis::runImpl(Function& f, AnalysisManager&) {
    GlobalsModRef result;
    bool touches = false;
    for (auto& block : f.blocks()) {
        for (auto* inst = block->first(); inst; inst = inst->next()) {
            for (unsigned i = 0; i < inst->numOperands(); ++i) {
                if (dynamic_cast<GlobalVariable*>(inst->operand(i))) {
                    touches = true;
                    break;
                }
            }
            if (touches) break;
        }
        if (touches) break;
    }
    result.setTouchesGlobals(touches);
    return result;
}

} } // namespace sycc::mir
