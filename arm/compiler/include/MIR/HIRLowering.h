#pragma once
#include "HIR/HIRModule.h"
#include "MIR/MIR.h"
namespace sycc { namespace mir {
// HIR → MIR lowering. Uses alloca-based storage for locals/params; Mem2Reg
// pass turns them into SSA later.
std::unique_ptr<Module> lowerHIRToMIR(hir::HModule& hm, const std::string& name);
} }
