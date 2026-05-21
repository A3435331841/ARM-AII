#pragma once

#include "CodeGen/SelectionDAG/SelectionDAG.h"

namespace sycc { namespace codegen {

class DAGCombiner {
public:
    bool run(SelectionDAG& dag) const;
};

} } // namespace sycc::codegen
