#pragma once

#include "Analysis/LoopInfo.h"

namespace sycc { namespace mir {

class NaturalLoopInfo {
public:
    explicit NaturalLoopInfo(Loop* loop = nullptr) : loop_(loop) {}

    Loop* loop() const { return loop_; }
    bool valid() const { return loop_ != nullptr; }

private:
    Loop* loop_ = nullptr;
};

} } // namespace sycc::mir
