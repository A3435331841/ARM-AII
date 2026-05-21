#pragma once

#include "CodeGen/SelectionDAG/SelectionDAG.h"

namespace sycc { namespace codegen {

class SelectionDAGBuilder {
public:
    SelectionDAG build(mir::Module& module) const;
};

} } // namespace sycc::codegen
