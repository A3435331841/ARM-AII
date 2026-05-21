#pragma once

#include "CodeGen/Scheduling/ScheduleDAG.h"

namespace sycc { namespace codegen {

class SchedStrategy {
public:
    virtual ~SchedStrategy() = default;
    virtual bool schedule(ScheduleDAG& dag) const = 0;
};

} } // namespace sycc::codegen
