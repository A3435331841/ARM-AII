#include "Transforms/Passes.h"

namespace sycc { namespace mir {

// Compatibility wrapper for the original auto-parallel factory name.
// AutoParallelReal is gated by SYCC_ENABLE_PARALLEL and is not part of the
// contest default path.
class AutoParallelize : public FunctionPassBase {
public:
    const char* name() const override { return "AutoParallelize"; }
    PreservedAnalyses runOnFunction(Function& f, AnalysisManager& am) override {
        auto p = std::unique_ptr<FunctionPassBase>(createAutoParallelReal());
        return p->runOnFunction(f, am);
    }
};
FunctionPassBase* createAutoParallelize() { return createAutoParallelReal(); }

} }
