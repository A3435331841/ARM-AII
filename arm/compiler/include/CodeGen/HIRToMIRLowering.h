#pragma once

#include "HIR/HIRModule.h"
#include "MIR/HIRLowering.h"
#include <memory>
#include <string>

namespace sycc { namespace codegen {

class HIRToMIRLowering {
public:
    std::unique_ptr<mir::Module> lower(hir::HModule& module,
                                       const std::string& moduleName = "module") const;
};

} } // namespace sycc::codegen
