#pragma once
#include "MIR/MIR.h"
#include "PassManager/AnalysisManager.h"
#include <unordered_set>
namespace sycc { namespace mir {

// ==========================================================================
// InductionVariable — describes an affine induction variable in a loop.
// ==========================================================================
struct InductionVariable {
    Value* phi = nullptr;     // the phi node
    Value* init = nullptr;    // initial value (from preheader)
    Value* step = nullptr;    // step value (from latch)
    int64_t initConst = 0;    // constant initial value (if known)
    int64_t stepConst = 0;    // constant step value (if known)
    bool stepIsConst = false; // true if step is a ConstInt
};

struct Loop {
    BasicBlock* header = nullptr;
    std::unordered_set<BasicBlock*> blocks;
    std::vector<BasicBlock*> latches;
    // Known preheader (unique out-of-loop pred with single successor == header)
    BasicBlock* preheader = nullptr;
    // Exits: successor BBs that are outside the loop
    std::vector<BasicBlock*> exits;
    // Nesting depth (0 = outermost).
    int depth = 0;
    // Parent loop (null = outermost).
    Loop* parent = nullptr;
    std::vector<Loop*> children;

    // Induction variables detected in this loop.
    std::vector<InductionVariable> indVars;

    // Trip count (if computable statically).
    int tripCount = -1; // -1 = unknown
    bool tripCountValid = false;

    // Check if this loop has a canonical form: single latch, single preheader,
    // single induction variable starting at 0 with step +1, and a simple
    // signed-less-than exit condition.
    bool isCanonical() const {
        return tripCountValid && tripCount > 0 &&
               latches.size() == 1 && preheader != nullptr &&
               !indVars.empty();
    }
};

struct LoopInfoResult {
    std::vector<std::unique_ptr<Loop>> loops;
    std::unordered_map<BasicBlock*, Loop*> headerToLoop;
    // Deepest loop containing bb (or nullptr).
    std::unordered_map<BasicBlock*, Loop*> blockToLoop;
    // Top-level (outermost) loops.
    std::vector<Loop*> topLevel;
    // Loops in outer-first order (for iteration).
    std::vector<Loop*> preorder;
};

class LoopInfoAnalysis : public FunctionAnalysis<LoopInfoAnalysis, LoopInfoResult> {
public:
    LoopInfoResult runImpl(Function& f, AnalysisManager& am);
};

} }
