#include "CodeGen/RegAlloc/RegAllocPBQP.h"

#include "CodeGen/RegAlloc/RegAllocGreedy.h"

namespace sycc { namespace codegen {

void RegAllocPBQP::run(lir::LModule& module) const {
    RegAllocGreedy fallback;
    fallback.run(module);
}

} } // namespace sycc::codegen
