#include "Transforms/Passes.h"
#include <memory>

namespace sycc { namespace mir {

// Compatibility wrapper for the original factory name. The active
// implementation is LoopSimplify2.
class LoopSimplify : public FunctionPassBase {
public:
    const char* name() const override { return "LoopSimplify"; }
    PreservedAnalyses runOnFunction(Function& f, AnalysisManager& am) override {
        auto p = std::unique_ptr<FunctionPassBase>(createLoopSimplify2());
        return p->runOnFunction(f, am);
    }
};
FunctionPassBase* createLoopSimplify() { return createLoopSimplify2(); }

// Compatibility wrapper for the original factory name. The active
// implementation is LoopRotateReal.
class LoopRotate : public FunctionPassBase {
public:
    const char* name() const override { return "LoopRotate"; }
    PreservedAnalyses runOnFunction(Function& f, AnalysisManager& am) override {
        auto p = std::unique_ptr<FunctionPassBase>(createLoopRotateReal());
        return p->runOnFunction(f, am);
    }
};
FunctionPassBase* createLoopRotate() { return createLoopRotateReal(); }

// Compatibility wrapper for the original factory name. The active
// implementation is IndVarSimplify2.
class IndVarSimplify : public FunctionPassBase {
public:
    const char* name() const override { return "IndVarSimplify"; }
    PreservedAnalyses runOnFunction(Function& f, AnalysisManager& am) override {
        auto p = std::unique_ptr<FunctionPassBase>(createIndVarSimplify2());
        return p->runOnFunction(f, am);
    }
};
FunctionPassBase* createIndVarSimplify() { return createIndVarSimplify2(); }

} }
