#pragma once
#include "MIR/MIR.h"
#include "PassManager/AnalysisManager.h"
#include <unordered_map>
#include <unordered_set>
#include <climits>
namespace sycc { namespace mir {

// Per-function liveness result.
//
//   liveIn[bb]  = values live at entry of bb
//   liveOut[bb] = values live at exit of bb
//
// Linear interval per value (for RegAlloc):
//   start = first def (linear inst index)
//   end   = last use (linear inst index)
// Intervals are loop-aware: if a value is live across a back-edge, its
// interval is extended through all instructions of the loop.
struct LivenessInfo {
    // Linear ordering of all instructions across all BBs (reachable).
    std::vector<Instruction*> order;
    std::unordered_map<Instruction*, int> pos;
    std::unordered_map<BasicBlock*, int> bbStart;
    std::unordered_map<BasicBlock*, int> bbEnd;
    // Per-BB liveness sets (values).
    std::unordered_map<BasicBlock*, std::unordered_set<Value*>> liveIn;
    std::unordered_map<BasicBlock*, std::unordered_set<Value*>> liveOut;
    // Per-value interval.
    struct Interval { int start = INT_MAX; int end = -1; bool crossesCall = false; };
    std::unordered_map<Value*, Interval> interval;
    // Return interval (may be absent).
    const Interval* getInterval(Value* v) const {
        auto it = interval.find(v);
        return it == interval.end() ? nullptr : &it->second;
    }
};

class LivenessAnalysis : public FunctionAnalysis<LivenessAnalysis, LivenessInfo> {
public:
    LivenessInfo runImpl(Function& f, AnalysisManager& am);
};

} }
