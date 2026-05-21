#pragma once

#include "LIR/MachineBasicBlock.h"
#include <string>
#include <vector>

namespace sycc { namespace codegen {

// ==========================================================================
// SDep — a directed edge in the scheduling dependency graph.
// ==========================================================================
enum class SDepKind { Data, Anti, Output, Memory, Control };

struct SDep {
    unsigned from;  // source SUnit index
    unsigned to;    // target SUnit index
    SDepKind kind;
    int latency;    // min cycles between issue of 'from' and issue of 'to'
};

// ==========================================================================
// SUnit — a scheduling unit wrapping one LIR instruction.
// ==========================================================================
struct SUnit {
    lir::LInst* inst;
    unsigned idx;                      // index in SUnits vector
    std::vector<SDep> preds;           // incoming dependencies
    std::vector<SDep> succs;           // outgoing dependencies
    int critPath = 0;                  // critical path length to end of block
    int schedCycle = -1;               // cycle at which this was issued
    int pipeline = -1;                 // which pipeline (0 or 1 for A53)
};

// ==========================================================================
// ScheduleDAG — scheduling dependency graph for one LIR basic block.
// ==========================================================================
class ScheduleDAG {
public:
    explicit ScheduleDAG(lir::LBlock& block);

    // Build SUnits and dependency edges (RAW, WAR, WAW, Memory, Control).
    void buildDependencies();

    lir::LBlock& block() const { return *block_; }
    std::vector<SUnit>& sunits() { return sunits_; }
    const std::vector<SUnit>& sunits() const { return sunits_; }
    std::vector<lir::LInst*>& order() { return order_; }
    const std::vector<lir::LInst*>& order() const { return order_; }

private:
    // Add a dependency edge between two SUnits.
    void addDep(unsigned from, unsigned to, SDepKind kind, int latency);

    // Check if register 'a' aliases register 'b'.
    static bool regAlias(const lir::LReg& a, const lir::LReg& b);

    lir::LBlock* block_ = nullptr;
    std::vector<SUnit> sunits_;
    std::vector<lir::LInst*> order_;
};

} } // namespace sycc::codegen
