#pragma once

#include "MIR/MIR.h"
#include "PassManager/AnalysisManager.h"
#include "Transforms/Passes.h"
#include <memory>

namespace sycc { namespace codegen {

class SLPVectorizer {
public:
    bool run(mir::Function& function, mir::AnalysisManager& am) const {
        std::unique_ptr<mir::FunctionPassBase> pass(mir::createSLPVectorize2());
        mir::PreservedAnalyses result = pass->runOnFunction(function, am);
        return result.isInvalidated();
    }
};

} } // namespace sycc::codegen
