#include "CodeGen/RegAlloc/HopfieldRegAlloc.h"

#include "CodeGen/RegAlloc/RegAllocGreedy.h"

namespace sycc { namespace codegen {

void HopfieldRegAlloc::run(lir::LModule& module) const {
    RegAllocGreedy fallback;
    fallback.run(module);
}

} } // namespace sycc::codegen
