#include "MIR/HIRLowering.h"

#include "CodeGen/HIRToMIRLowering.h"

namespace sycc { namespace mir {

std::unique_ptr<Module> lowerHIRToMIR(hir::HModule& hm, const std::string& name) {
    codegen::HIRToMIRLowering lowering;
    return lowering.lower(hm, name);
}

} } // namespace sycc::mir
