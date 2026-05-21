#pragma once

#include "CodeGen/SelectionDAG/SelectionDAG.h"
#include "LIR/MachineModule.h"
#include "Target/AArch64/AArch64ISelPattern.h"
#include <memory>

namespace sycc { namespace aarch64 {

class AArch64ISelDAG {
public:
    std::unique_ptr<lir::LModule> lower(codegen::SelectionDAG& dag) const {
        AArch64ISelPattern selector;
        return selector.select(dag.module());
    }
};

} } // namespace sycc::aarch64
