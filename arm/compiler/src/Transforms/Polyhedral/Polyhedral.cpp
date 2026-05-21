#include "Transforms/Passes.h"

namespace sycc { namespace mir {

// Compatibility wrapper for the original polyhedral factory name. The active
// default pipeline delegates to the pattern-based PolyhedralTile pass.
class PolyhedralOpt : public FunctionPassBase {
public:
    const char* name() const override { return "PolyhedralOpt"; }
    PreservedAnalyses runOnFunction(Function& f, AnalysisManager& am) override {
        auto p = std::unique_ptr<FunctionPassBase>(createPolyhedralTile());
        return p->runOnFunction(f, am);
    }
};
FunctionPassBase* createPolyhedralOpt() { return createPolyhedralTile(); }

} }
