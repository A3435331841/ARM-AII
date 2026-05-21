#include "LIR/LIR.h"
#include "Target/AArch64/AArch64ISelPattern.h"

namespace sycc { namespace lir {

std::unique_ptr<LModule> selectInstructions(mir::Module& m) {
    aarch64::AArch64ISelPattern selector;
    return selector.select(m);
}

} } // namespace sycc::lir
