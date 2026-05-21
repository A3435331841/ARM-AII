#pragma once

#include "HIR/HIRInstruction.h"
#include <vector>

namespace sycc { namespace hir {

class HIRBasicBlock {
public:
    void append(HStmt* stmt) { stmts_.push_back(stmt); }
    const std::vector<HStmt*>& stmts() const { return stmts_; }

private:
    std::vector<HStmt*> stmts_;
};

} } // namespace sycc::hir
