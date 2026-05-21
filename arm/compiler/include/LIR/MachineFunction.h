#pragma once

#include "LIR/MachineBasicBlock.h"
#include <memory>
#include <string>
#include <unordered_map>
#include <vector>

namespace sycc { namespace mir {
class Value;
class AllocaInst;
class Function;
} }

namespace sycc { namespace lir {

struct LFunction {
    std::string name;
    std::vector<std::unique_ptr<LBlock>> blocks;
    int nextVReg = 0;
    std::vector<LRegClass> vregClass;
    std::unordered_map<mir::Value*, LReg> valueReg;
    int frameSize = 0;
    int outgoingArgsArea = 0;
    std::unordered_map<mir::AllocaInst*, int> allocaSlotOffset;
    std::vector<int> spillSlotOffset;
    std::vector<std::string> assignedPhysByVReg;
    std::vector<std::string> calleeSavedInt;
    std::vector<std::string> calleeSavedFloat;
    std::unordered_map<std::string, int> calleeSavedSlot;
    mir::Function* srcF = nullptr;

    LReg makeVReg(LRegClass c) {
        LReg r;
        r.isVirtual = true;
        r.id = nextVReg++;
        vregClass.push_back(c);
        r.cls = c;
        return r;
    }

    LReg physReg(const std::string& nm, LRegClass c) {
        LReg r;
        r.isPhys = true;
        r.physName = nm;
        r.cls = c;
        return r;
    }
};

} } // namespace sycc::lir
