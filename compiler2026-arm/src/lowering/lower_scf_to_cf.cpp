#include "lowering/lower_scf_to_cf.h"

namespace lowering {

hir::Function& lowerSCFToCF(scf::SCFFunctionView& view) {
    return *view.function;
}

} // namespace lowering
