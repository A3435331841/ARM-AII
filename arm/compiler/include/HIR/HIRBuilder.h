#pragma once

#include "HIR/HIRModule.h"

namespace sycc {
struct CompUnit;
class Sema;
}

namespace sycc { namespace hir {

HModule* buildHIR(::sycc::CompUnit& cu, ::sycc::Sema& sema);

} } // namespace sycc::hir
