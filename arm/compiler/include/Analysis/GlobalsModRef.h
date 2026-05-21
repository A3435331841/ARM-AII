#pragma once

#include "MIR/MIR.h"
#include "PassManager/AnalysisManager.h"

namespace sycc { namespace mir {

class GlobalsModRef {
public:
    void setTouchesGlobals(bool value) { touchesGlobals_ = value; }
    bool mayReadOrWriteGlobals(const Function&) const { return touchesGlobals_; }

private:
    bool touchesGlobals_ = false;
};

class GlobalsModRefAnalysis : public FunctionAnalysis<GlobalsModRefAnalysis, GlobalsModRef> {
public:
    GlobalsModRef runImpl(Function& f, AnalysisManager& am);
};

} } // namespace sycc::mir
