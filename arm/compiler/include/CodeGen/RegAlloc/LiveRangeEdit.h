#pragma once

#include "LIR/LiveInterval.h"

namespace sycc { namespace codegen {

class LiveRangeEdit {
public:
    void update(lir::LiveInterval& interval, int start, int end) const {
        interval.start = start;
        interval.end = end;
    }
};

} } // namespace sycc::codegen
