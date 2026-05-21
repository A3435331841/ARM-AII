#pragma once
#include "ir/scf_ir.h"

namespace lowering {

scf::SCFFunctionView lowerAffineToSCF(affine::AffineFunctionView& view);

} // namespace lowering
