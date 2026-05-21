#pragma once
#include "../core_ir/ir/core_ir.h"

namespace core_ir {

struct LoopUnrollOptions {
  int factor = 4;
};

bool applyLoopUnrolling(Module& mod, const LoopUnrollOptions& options = {});

} // namespace core_ir