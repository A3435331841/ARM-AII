#pragma once

#include "CodeGen/RegAlloc/RegAllocBase.h"

namespace sycc { namespace codegen {

class RegAllocGraphColoring : public RegAllocBase {
public:
    void run(lir::LModule& module) const override;
};

} } // namespace sycc::codegen
