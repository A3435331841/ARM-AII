#pragma once

#include "HIR/HIRModule.h"
#include <cstdio>

namespace sycc { namespace hir {

void printHIR(HModule& m, FILE* out);

} } // namespace sycc::hir
