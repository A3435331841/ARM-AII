#pragma once

#include "LIR/MachineFunction.h"
#include <cstdio>
#include <memory>
#include <vector>

namespace sycc { namespace mir {
class GlobalVariable;
class Module;
} }

namespace sycc { namespace lir {

struct LModule {
    std::vector<std::unique_ptr<LFunction>> funcs;
    std::vector<mir::GlobalVariable*> globals;
};

std::unique_ptr<LModule> selectInstructions(mir::Module& m);

} } // namespace sycc::lir
