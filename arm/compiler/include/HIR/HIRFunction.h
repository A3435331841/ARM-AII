#pragma once

#include "HIR/HIRInstruction.h"
#include <string>
#include <vector>

namespace sycc { namespace hir {

class HModule;

class HFunction {
public:
    std::string name;
    HType* retType = nullptr;
    std::vector<HVar*> params;
    HStmt* body = nullptr;
    bool isRuntime = false;
    HModule* parent = nullptr;
    std::vector<HVar*> locals;
};

} } // namespace sycc::hir
