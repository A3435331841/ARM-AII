#include "CodeGen/Vectorize/NEONVectorizer.h"

#include "PassManager/AnalysisManager.h"
#include "Transforms/Passes.h"
#include <memory>

namespace sycc { namespace codegen {

bool NEONVectorizer::run(mir::Function& function, mir::AnalysisManager& am) const {
    std::unique_ptr<mir::FunctionPassBase> pass(mir::createLoopVectorizeReal());
    mir::PreservedAnalyses result = pass->runOnFunction(function, am);
    return result.isInvalidated();
}

} } // namespace sycc::codegen
