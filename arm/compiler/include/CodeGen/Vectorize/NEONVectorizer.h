#pragma once

#include "MIR/MIR.h"
#include "PassManager/AnalysisManager.h"

namespace sycc { namespace codegen {

class NEONVectorizer {
public:
    bool run(mir::Function& function, mir::AnalysisManager& am) const;
};

} } // namespace sycc::codegen
