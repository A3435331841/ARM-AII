#include "Transforms/Passes.h"
#include "Analysis/LoopInfo.h"
#include "Analysis/AliasAnalysis.h"

namespace sycc { namespace mir {

// Compatibility wrapper for the v5 auto-parallel factory name.
// AutoParallelReal is gated by SYCC_ENABLE_PARALLEL and is not part of the
// contest default path.
class AutoParallelize2 : public FunctionPassBase {
public:
    const char* name() const override { return "AutoParallelize"; }
    PreservedAnalyses runOnFunction(Function& f, AnalysisManager& am) override {
        auto p = std::unique_ptr<FunctionPassBase>(createAutoParallelReal());
        return p->runOnFunction(f, am);
    }
};
FunctionPassBase* createAutoParallelize2() { return createAutoParallelReal(); }

} }
