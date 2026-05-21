#include "Analysis/LiveIntervals.h"

namespace sycc { namespace mir {

LiveIntervals LiveIntervalsAnalysis::runImpl(Function& f, AnalysisManager& am) {
    LiveIntervals result;
    if (auto* liveness = am.getFunctionResult<LivenessAnalysis>(f)) {
        result.import(*liveness);
    }
    return result;
}

} } // namespace sycc::mir
