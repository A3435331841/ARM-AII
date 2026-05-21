#pragma once

#include "Analysis/LoopInfo.h"
#include "MIR/MIR.h"
#include <string>
#include <vector>

namespace sycc { namespace mir {

// ==========================================================================
// AffineConstraint — a single affine equality/inequality constraint.
//   form: c0 + c1*d0 + c2*d1 + ... >= 0  (or == 0)
// ==========================================================================
struct AffineConstraint {
    std::vector<int64_t> coeffs; // [constant, dim0, dim1, ..., symbol0, ...]
    bool isEquality = false;
};

// ==========================================================================
// AccessRelation — describes a memory access pattern in a ScopStmt.
//   A[i][j] → base pointer + affine expression over loop iterators.
// ==========================================================================
struct AccessRelation {
    enum Kind { Read, Write, MayWrite };
    Kind kind = Read;
    Value* base = nullptr;            // base pointer
    std::vector<int64_t> coeffs;      // affine expression: [c0, i_coeff, j_coeff, ...]
    int elementSize = 4;
    std::string toString() const;
};

// ==========================================================================
// ScopStmt — a single statement in a Static Control Part.
//   Contains iteration domain and array access relations.
// ==========================================================================
struct ScopStmt {
    BasicBlock* block = nullptr;
    std::vector<Loop*> enclosingLoops; // from outermost to innermost
    std::vector<AffineConstraint> domain; // iteration domain constraints
    std::vector<AccessRelation> accesses; // memory access patterns
};

// ==========================================================================
// ScopInfo — Static Control Part descriptor with iteration domains,
// access relations, and loop structure.
// ==========================================================================
class ScopInfo {
public:
    void addBlock(BasicBlock* block) { blocks_.push_back(block); }
    void addLoop(Loop* loop) { loops_.push_back(loop); }
    void addStmt(const ScopStmt& stmt) { stmts_.push_back(stmt); }

    const std::vector<BasicBlock*>& blocks() const { return blocks_; }
    const std::vector<Loop*>& loops() const { return loops_; }
    const std::vector<ScopStmt>& stmts() const { return stmts_; }
    std::vector<ScopStmt>& stmts() { return stmts_; }

    bool empty() const { return blocks_.empty() && loops_.empty(); }
    size_t depth() const { return loops_.size(); }

    // Check if this SCoP is valid for polyhedral optimization.
    bool isValid() const { return !empty() && !stmts_.empty(); }

private:
    std::vector<BasicBlock*> blocks_;
    std::vector<Loop*> loops_;
    std::vector<ScopStmt> stmts_;
};

} } // namespace sycc::mir
