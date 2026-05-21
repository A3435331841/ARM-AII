#include "Transforms/Passes.h"
#include <memory>

namespace sycc { namespace mir {

class SCCP : public FunctionPassBase {
public:
    const char* name() const override { return "SCCP"; }
    PreservedAnalyses runOnFunction(Function& f, AnalysisManager& am) override {
        auto p = std::unique_ptr<FunctionPassBase>(createSCCP2());
        return p->runOnFunction(f, am);
    }
};

FunctionPassBase* createSCCP() { return createSCCP2(); }

} } // namespace sycc::mir
