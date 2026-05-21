#pragma once

#include "CodeGen/SelectionDAG/SelectionDAG.h"
#include "Target/AArch64/AArch64ISelDAG.h"
#include "Target/AArch64/AArch64Subtarget.h"
#include <memory>

namespace sycc { namespace codegen {

class InstrEmitter {
public:
    explicit InstrEmitter(const aarch64::AArch64Subtarget& subtarget) : subtarget_(subtarget) {}

    std::unique_ptr<lir::LModule> emit(SelectionDAG& dag) const;

private:
    const aarch64::AArch64Subtarget& subtarget_;
};

} } // namespace sycc::codegen
