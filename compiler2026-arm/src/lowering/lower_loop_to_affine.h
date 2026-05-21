#pragma once
#include "ir/affine_ir.h"

namespace lowering {

affine::AffineFunctionView lowerLoopToAffine(loop::LoopFunctionView& view);

} // namespace lowering
