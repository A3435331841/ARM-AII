#pragma once

#include "LIR/MachineFunction.h"
#include <unordered_map>

namespace sycc { namespace lir {

class StackSlotColoring {
public:
    bool run(LFunction& function) const {
        std::unordered_map<int, int> remap;
        int next = 0;
        for (int& slot : function.spillSlotOffset) {
            if (slot < 0) continue;
            auto [it, inserted] = remap.emplace(slot, next);
            if (inserted) next += 8;
            slot = it->second;
        }
        return !remap.empty();
    }
};

} } // namespace sycc::lir
