#include "Transforms/Passes.h"
#include <memory>

namespace sycc { namespace mir {

class LSR : public FunctionPassBase {
public:
    const char* name() const override { return "LSR"; }
    PreservedAnalyses runOnFunction(Function& f, AnalysisManager& am) override {
        auto p = std::unique_ptr<FunctionPassBase>(createLSR2());
        return p->runOnFunction(f, am);
    }
};

FunctionPassBase* createLSR() { return createLSR2(); }

} } // namespace sycc::mir
