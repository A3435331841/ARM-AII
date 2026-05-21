#pragma once

#include "MIR/MIR.h"
#include <unordered_map>

namespace sycc { namespace mir {

class PostDominatorTree {
public:
    void setIPDom(BasicBlock* block, BasicBlock* ipdom) { ipdom_[block] = ipdom; }
    BasicBlock* getIPDom(BasicBlock* block) const {
        auto it = ipdom_.find(block);
        return it == ipdom_.end() ? nullptr : it->second;
    }

private:
    std::unordered_map<BasicBlock*, BasicBlock*> ipdom_;
};

} } // namespace sycc::mir
