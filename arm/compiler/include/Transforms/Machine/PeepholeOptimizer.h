#pragma once

#include "LIR/MachineFunction.h"

namespace sycc { namespace lir {

class PeepholeOptimizer {
public:
    bool run(LFunction& function) const;

private:
    bool foldMove(LBlock& block) const;
    bool foldCompareBranch(LBlock& block) const;
    bool foldAddressMode(LBlock& block) const;
};

} } // namespace sycc::lir
