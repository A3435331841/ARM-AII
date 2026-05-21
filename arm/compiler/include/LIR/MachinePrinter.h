#pragma once

#include "LIR/MachineModule.h"
#include <cstdio>

namespace sycc { namespace lir {

void printLIR(LModule& m, FILE* out);

} } // namespace sycc::lir
