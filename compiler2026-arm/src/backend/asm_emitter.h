#pragma once
#include "ir/lir.h"
#include <string>

namespace arm {
std::string emitModule(const ArmModule& mod);
}
