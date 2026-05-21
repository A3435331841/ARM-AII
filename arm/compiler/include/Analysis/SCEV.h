#pragma once

#include "MIR/MIR.h"
#include "PassManager/AnalysisManager.h"
#include <memory>
#include <string>
#include <unordered_map>
#include <vector>

namespace sycc { namespace mir {

// ==========================================================================
// SCEV — Scalar Evolution expression hierarchy.
//
// Constant    : a compile-time constant
// Unknown     : a value whose evolution cannot be determined
// AddRec      : {start, +, step} — affine induction variable
// AddExpr     : sum of two SCEV expressions
// MulExpr     : product of two SCEV expressions
// SMaxExpr    : signed maximum of two SCEV expressions
// UMaxExpr    : unsigned maximum of two SCEV expressions
// ==========================================================================
enum class SCEVKind { Constant, Unknown, AddRec, AddExpr, MulExpr, SMaxExpr, UMaxExpr };

struct SCEVExpr {
    SCEVKind kind = SCEVKind::Unknown;
    int64_t constVal = 0;          // for Constant
    Value* value = nullptr;        // for Unknown (the SSA value)
    const SCEVExpr* op0 = nullptr; // for binary ops / AddRec start
    const SCEVExpr* op1 = nullptr; // for binary ops / AddRec step
    Loop* loop = nullptr;          // for AddRec (enclosing loop)

    std::string toString() const;

    bool isConstant(int64_t* out = nullptr) const {
        if (kind == SCEVKind::Constant) { if (out) *out = constVal; return true; }
        return false;
    }
};

// Pool for unique SCEV expressions (BumpAllocator pattern simplified).
class SCEVPool {
public:
    ~SCEVPool();
    const SCEVExpr* getConstant(int64_t val);
    const SCEVExpr* getUnknown(Value* v);
    const SCEVExpr* getAddRec(const SCEVExpr* start, const SCEVExpr* step, Loop* loop);
    const SCEVExpr* getAddExpr(const SCEVExpr* a, const SCEVExpr* b);
    const SCEVExpr* getMulExpr(const SCEVExpr* a, const SCEVExpr* b);
    const SCEVExpr* getSMaxExpr(const SCEVExpr* a, const SCEVExpr* b);

    // Simplify: fold constants, identity elements.
    const SCEVExpr* simplify(const SCEVExpr* expr);

private:
    std::vector<std::shared_ptr<SCEVExpr>> exprs_;
    const SCEVExpr* findCached(SCEVKind kind, int64_t c, Value* v,
                               const SCEVExpr* o0, const SCEVExpr* o1, Loop* lp);
};

// Backward-compatible SCEVInfo wrapper.
struct SCEVInfo {
    struct IV { Value* init = nullptr; Value* step = nullptr; bool valid = false; };
    std::unordered_map<Value*, IV> ivs;
    SCEVPool pool;

    bool isAffineIV(Value* v) const {
        auto it = ivs.find(v);
        return it != ivs.end() && it->second.valid;
    }
};

class SCEVAnalysis : public FunctionAnalysis<SCEVAnalysis, SCEVInfo> {
public:
    SCEVInfo runImpl(Function& f, AnalysisManager& am);
};

} } // namespace sycc::mir
