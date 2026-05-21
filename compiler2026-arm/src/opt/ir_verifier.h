#pragma once
#include "ir/hir.h"

namespace verify {

bool verifyFunctionCFGShape(const hir::Function& func);
bool verifyModuleCFGShape(const hir::Module& mod);

} // namespace verify
