#include "Analysis/CallGraph.h"

namespace sycc { namespace mir {

CallGraph CallGraphAnalysis::runImpl(Module& m, AnalysisManager&) {
    CallGraph result;
    result.build(m);
    return result;
}

} } // namespace sycc::mir
