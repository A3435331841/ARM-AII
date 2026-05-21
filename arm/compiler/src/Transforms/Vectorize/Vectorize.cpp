#include "CodeGen/Vectorize/NEONVectorizer.h"
#include "CodeGen/Vectorize/SLPVectorizer.h"
#include "Transforms/Passes.h"
#include "Analysis/LoopInfo.h"
#include "Analysis/SCEV.h"

namespace sycc { namespace mir {

// Default vectorization wrapper. The real pass mutates supported loops into
// MIR vector ops, and the MIR AArch64 printer emits the matching NEON asm.
class LoopVectorize : public FunctionPassBase {
public:
    const char* name() const override { return "LoopVectorize"; }
    PreservedAnalyses runOnFunction(Function& f, AnalysisManager& am) override {
        codegen::NEONVectorizer vectorizer;
        return vectorizer.run(f, am) ? PreservedAnalyses::none() : PreservedAnalyses::all();
    }
};
FunctionPassBase* createLoopVectorize() { return new LoopVectorize(); }

class SLPVectorize : public FunctionPassBase {
public:
    const char* name() const override { return "SLPVectorize"; }
    PreservedAnalyses runOnFunction(Function& f, AnalysisManager& am) override {
        codegen::SLPVectorizer vectorizer;
        return vectorizer.run(f, am) ? PreservedAnalyses::none() : PreservedAnalyses::all();
    }
};
FunctionPassBase* createSLPVectorize() { return new SLPVectorize(); }

} }
