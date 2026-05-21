#pragma once

namespace sycc { namespace lir {

struct LiveInterval {
    int start = -1;
    int end = -1;

    bool empty() const { return start > end; }
};

} } // namespace sycc::lir
