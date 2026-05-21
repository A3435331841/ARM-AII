#pragma once

#include "Analysis/Liveness.h"
#include "PassManager/AnalysisManager.h"
#include <unordered_map>

namespace sycc { namespace mir {

class LiveIntervals {
public:
    void import(const LivenessInfo& liveness) {
        intervals_ = liveness.interval;
    }

    const LivenessInfo::Interval* get(Value* value) const {
        auto it = intervals_.find(value);
        return it == intervals_.end() ? nullptr : &it->second;
    }

private:
    std::unordered_map<Value*, LivenessInfo::Interval> intervals_;
};

class LiveIntervalsAnalysis : public FunctionAnalysis<LiveIntervalsAnalysis, LiveIntervals> {
public:
    LiveIntervals runImpl(Function& f, AnalysisManager& am);
};

} } // namespace sycc::mir
