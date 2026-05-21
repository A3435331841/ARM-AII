#pragma once

#include "MIR/MIR.h"
#include "PassManager/AnalysisManager.h"
#include <unordered_map>
#include <vector>

namespace sycc { namespace mir {

// ==========================================================================
// MemoryAccess — a node in the MemorySSA graph.
// ==========================================================================
struct MemoryAccess {
    enum Kind { Definition, Use, Phi };
    Kind kind = Definition;
    Instruction* inst = nullptr;       // the MIR instruction (Store/Call for Def, Load for Use)
    BasicBlock* block = nullptr;       // enclosing block
    MemoryAccess* definingAccess = nullptr; // the memory def that reaches this access
    std::vector<MemoryAccess*> users;
    // For Phi nodes: the incoming memory definitions from each predecessor.
    std::vector<const MemoryAccess*> incomingDefs;
};

// ==========================================================================
// MemorySSAInfo — Memory SSA form.
//   Each Load has a "clobbering" definition (Store/Call/MemoryPhi).
//   MemoryPhis are placed at merge points where different memory definitions
//   flow in from different predecessors.
// ==========================================================================
struct MemorySSAInfo {
    // For each Load: the MemoryAccess (definition) that reaches it.
    std::unordered_map<LoadInst*, Instruction*> clobbers;

    // MemoryAccess nodes indexed by instruction.
    std::unordered_map<Instruction*, std::unique_ptr<MemoryAccess>> accesses;

    // MemoryPhis indexed by basic block.
    std::unordered_map<BasicBlock*, std::unique_ptr<MemoryAccess>> phis;

    // Traverse dominance tree to find the nearest memory definition
    // that clobbers (may-alias) a given load.
    Instruction* getClobberingMemoryAccess(LoadInst* load) const {
        auto it = clobbers.find(load);
        return (it != clobbers.end()) ? it->second : nullptr;
    }

    // Walk up the defining access chain to find the root memory def.
    const MemoryAccess* walkToRoot(MemoryAccess* access) const;

    bool empty() const { return clobbers.empty(); }
};

class MemorySSAAnalysis : public FunctionAnalysis<MemorySSAAnalysis, MemorySSAInfo> {
public:
    MemorySSAInfo runImpl(Function& f, AnalysisManager& am);
};

} } // namespace sycc::mir
