#pragma once

#include "Common/Allocator.h"
#include "HIR/HIRFunction.h"
#include <string>
#include <vector>

namespace sycc { namespace hir {

class HModule {
public:
    BumpAllocator alloc;
    std::vector<HVar*> globals;
    std::vector<HFunction*> functions;

    HVar* createVar() { return alloc.create<HVar>(); }

    HFunction* createFunction() {
        auto* f = alloc.create<HFunction>();
        f->parent = this;
        return f;
    }

    HStmt* createStmt(HStmtKind k) { return alloc.create<HStmt>(k); }
    HExpr* createExpr(HExprKind k) { return alloc.create<HExpr>(k); }

    HFunction* findFunction(const std::string& n) const {
        for (auto* f : functions) {
            if (f->name == n) return f;
        }
        return nullptr;
    }
};

} } // namespace sycc::hir
