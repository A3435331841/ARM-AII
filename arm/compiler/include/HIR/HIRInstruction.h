#pragma once

#include "HIR/HIRValue.h"
#include "HIR/AffineMap.h"
#include <cstdint>
#include <vector>

namespace sycc { namespace hir {

class HStmt;

enum class HStmtKind : uint8_t {
    Block, Decl, Assign, ExprStmt, If, While, Break, Continue, Return,
    AffineFor, AffineLoad, AffineStore
};

class HStmt {
public:
    HStmtKind kind;
    int line = 0;
    int col = 0;
    std::vector<HStmt*> stmts;
    HVar* decl = nullptr;
    HExpr* declInit = nullptr;
    HExpr* lhs = nullptr;
    HExpr* rhs = nullptr;
    HExpr* cond = nullptr;
    HStmt* thenBr = nullptr;
    HStmt* elseBr = nullptr;
    HStmt* body = nullptr;
    HExpr* retValue = nullptr;

    // AffineFor fields
    HVar* loopVar = nullptr;
    int64_t lowerBound = 0;
    int64_t upperBound = 0;
    int64_t step = 1;

    // AffineLoad/AffineStore fields
    HVar* buffer = nullptr;
    std::vector<HExpr*> accessIndices;
    AffineMap accessMap;        // affine access function
    HExpr* storedValue = nullptr; // for AffineStore

    explicit HStmt(HStmtKind k) : kind(k) {}

    bool isAffineFor() const { return kind == HStmtKind::AffineFor; }
    bool isAffineLoad() const { return kind == HStmtKind::AffineLoad; }
    bool isAffineStore() const { return kind == HStmtKind::AffineStore; }
};

} } // namespace sycc::hir
