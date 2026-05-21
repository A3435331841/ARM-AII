#include "Analysis/LoopNestAnalysis.h"

namespace sycc { namespace mir {

LoopNestAnalysis LoopNestAnalysisPass::runImpl(Function& f, AnalysisManager& am) {
    LoopNestAnalysis result;
    if (auto* loopInfo = am.getFunctionResult<LoopInfoAnalysis>(f)) {
        result.import(*loopInfo);
    }
    return result;
}

} } // namespace sycc::mir
