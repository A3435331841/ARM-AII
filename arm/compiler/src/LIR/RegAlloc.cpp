#include "LIR/PhiElim.h"
#include "CodeGen/RegAlloc/RegAllocGreedy.h"

namespace sycc { namespace lir {

void regAlloc(LModule& m) {
    codegen::RegAllocGreedy regAllocGreedy;
    regAllocGreedy.run(m);
}

} } // namespace sycc::lir
