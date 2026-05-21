#include "LIR/PhiElim.h"
#include "Target/AArch64/AArch64FrameLowering.h"

namespace sycc { namespace lir {

void frameLowering(LModule& m, mir::Module& mm) {
    aarch64::AArch64FrameLowering lowering;
    lowering.run(m, mm);
}

} }
