#include "Transforms/Passes.h"
#include "Analysis/LoopInfo.h"
#include "Analysis/SCEV.h"
#include <cstdio>

namespace sycc { namespace mir {

// Compatibility wrapper for the v4 vectorizer factory name. The active
// implementation is LoopVectorizeReal, which rewrites supported loops.
class LoopVectorizeV2 : public FunctionPassBase {
public:
    const char* name() const override { return "LoopVectorize"; }
    PreservedAnalyses runOnFunction(Function& f, AnalysisManager& am) override {
        auto p = std::unique_ptr<FunctionPassBase>(createLoopVectorizeReal());
        return p->runOnFunction(f, am);
    }
};
FunctionPassBase* createLoopVectorizeV2() { return createLoopVectorizeReal(); }

} }
