#pragma once
#include "ir/hir.h"
#include "ir/scf_ir.h"

namespace lowering {

hir::Function& lowerSCFToCF(scf::SCFFunctionView& view);

} // namespace lowering
