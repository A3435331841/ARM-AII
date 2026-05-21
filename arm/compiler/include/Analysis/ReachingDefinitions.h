#pragma once

#include "MIR/MIR.h"
#include "PassManager/AnalysisManager.h"
#include <unordered_map>
#include <vector>

namespace sycc { namespace mir {

// ==========================================================================
// ReachingDefinitions — gen/kill BitVector dataflow until fixpoint.
// Tracks which instruction definitions reach each program point.
// ==========================================================================
class ReachingDefinitions {
public:
    // Index each instruction that produces a result.
    struct Def {
        Instruction* inst;
        int id; // unique index for BitVector
    };

    void record(Value* value, Instruction* inst);
    const std::vector<Instruction*>& defs(Value* value) const;

    // BitVector-based reaching defs per block.
    struct BlockInfo {
        std::vector<int> gen;  // defs generated in this block
        std::vector<int> kill; // defs killed in this block
        std::vector<int> in;   // reaching defs at block entry
        std::vector<int> out;  // reaching defs at block exit
    };

    void computeDataflow(Function& f);
    const BlockInfo* blockInfo(BasicBlock* bb) const;

private:
    std::unordered_map<Value*, std::vector<Instruction*>> defs_;
    std::unordered_map<BasicBlock*, BlockInfo> blockInfos_;
    std::vector<Instruction*> allDefs_;
};

inline void ReachingDefinitions::record(Value* value, Instruction* inst) {
    defs_[value].push_back(inst);
    allDefs_.push_back(inst);
}

inline const std::vector<Instruction*>& ReachingDefinitions::defs(Value* value) const {
    static const std::vector<Instruction*> kEmpty;
    auto it = defs_.find(value);
    return it == defs_.end() ? kEmpty : it->second;
}

inline const ReachingDefinitions::BlockInfo*
ReachingDefinitions::blockInfo(BasicBlock* bb) const {
    auto it = blockInfos_.find(bb);
    return it == blockInfos_.end() ? nullptr : &it->second;
}

class ReachingDefinitionsAnalysis
    : public FunctionAnalysis<ReachingDefinitionsAnalysis, ReachingDefinitions> {
public:
    ReachingDefinitions runImpl(Function& f, AnalysisManager& am);
};

} } // namespace sycc::mir
