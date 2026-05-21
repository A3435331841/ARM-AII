#pragma once

#include "CodeGen/SelectionDAG/SelectionDAG.h"

namespace sycc { namespace codegen {

class LegalizeDAG {
public:
    bool run(SelectionDAG& dag) const;
};

} } // namespace sycc::codegen
