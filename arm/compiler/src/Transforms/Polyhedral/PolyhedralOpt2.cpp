#include "Transforms/Passes.h"
#include "Analysis/LoopInfo.h"
#include "Analysis/SCEV.h"

namespace sycc { namespace mir {

// Compatibility wrapper for the v5 polyhedral factory name. The active
// implementation is PolyhedralTile, which performs pattern-based rewriting
// when it recognizes a supported loop nest.
class PolyhedralOpt2 : public FunctionPassBase {
public:
    const char* name() const override { return "Polyhedral"; }
    PreservedAnalyses runOnFunction(Function& f, AnalysisManager& am) override {
        auto p = std::unique_ptr<FunctionPassBase>(createPolyhedralTile());
        return p->runOnFunction(f, am);
    }
};
FunctionPassBase* createPolyhedralOpt2() { return createPolyhedralTile(); }

} }
