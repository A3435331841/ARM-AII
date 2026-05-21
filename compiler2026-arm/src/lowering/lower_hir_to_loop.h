#pragma once
#include "ir/hir.h"
#include "ir/loop_ir.h"

namespace lowering {

loop::LoopFunctionView lowerHIRToLoop(hir::Function& func);

} // namespace lowering
