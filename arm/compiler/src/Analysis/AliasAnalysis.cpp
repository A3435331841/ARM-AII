#include "Analysis/AliasAnalysis.h"

namespace sycc { namespace mir {

// The query() and helper methods are defined inline in AliasAnalysis.h.

AliasInfo AliasAnalysis::runImpl(Function&, AnalysisManager&) { return {}; }

} } // namespace sycc::mir
