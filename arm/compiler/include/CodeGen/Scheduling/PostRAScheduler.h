#pragma once

#include "CodeGen/Scheduling/MachineScheduler.h"
#include "LIR/MachineFunction.h"

#include <unordered_map>
#include <vector>

namespace sycc { namespace codegen {

// ==========================================================================
// PostRAScheduler — scheduling after register allocation.
//
// After RA all register references are physical, so we can detect true
// register hazards (WAW, WAR) that the pre-RA scheduler couldn't see.
// Builds a ScheduleDAG with physical-register-aware dependencies and
// delegates to MachineScheduler for list scheduling.
// ==========================================================================
class PostRAScheduler {
public:
    bool run(lir::LFunction& function) const {
        bool changed = false;
        for (auto& block : function.blocks) {
            if (scheduleBlock(*block)) changed = true;
        }
        return changed;
    }

private:
    bool scheduleBlock(lir::LBlock& block) const {
        if (block.insts.size() < 2) return false;

        ScheduleDAG dag(block);
        dag.buildDependencies();

        auto& sunits = dag.sunits();
        unsigned N = static_cast<unsigned>(sunits.size());
        if (N < 2) return false;

        // Post-RA: add physical register hazards.
        // Track the last writer and last reader of each physical register.
        std::unordered_map<std::string, int> lastWriter;
        std::unordered_map<std::string, int> lastReader;

        for (unsigned i = 0; i < N; i++) {
            auto* inst = sunits[i].inst;

            // Check uses against later defs (WAR hazard)
            for (auto& u : inst->uses) {
                if (u.kind != lir::LOperand::Reg || !u.reg.isPhys) continue;
                auto it = lastWriter.find(u.reg.physName);
                if (it != lastWriter.end() && it->second >= 0) {
                    // RAW: the earlier write feeds this read (already in DAG)
                    // Update last reader
                }
                lastReader[u.reg.physName] = static_cast<int>(i);
            }

            // Check defs against previous defs (WAW) and reads (WAR)
            for (auto& d : inst->defs) {
                if (!d.isPhys) continue;
                std::string name = d.physName;
                // WAW: previous def to same register
                auto itW = lastWriter.find(name);
                if (itW != lastWriter.end() && itW->second >= 0) {
                    // Edge from previous writer to this writer
                    bool exists = false;
                    for (auto& p : sunits[i].preds)
                        if (p.from == static_cast<unsigned>(itW->second)) { exists = true; break; }
                    if (!exists)
                        sunits[itW->second].succs.push_back(
                            {static_cast<unsigned>(itW->second), i, SDepKind::Output, 0});
                }
                // WAR: previous reader and new writer
                auto itR = lastReader.find(name);
                if (itR != lastReader.end() && itR->second >= 0 &&
                    (itW == lastWriter.end() || itR->second > itW->second)) {
                    // The last reader came after the last writer → WAR hazard
                    bool exists = false;
                    for (auto& p : sunits[i].preds)
                        if (p.from == static_cast<unsigned>(itR->second)) { exists = true; break; }
                    if (!exists)
                        sunits[itR->second].succs.push_back(
                            {static_cast<unsigned>(itR->second), i, SDepKind::Anti, 0});
                }
                lastWriter[name] = static_cast<int>(i);
                lastReader.erase(name); // def resets read tracking
            }
        }

        // Recompute critical path with post-RA deps.
        for (int i = static_cast<int>(N) - 1; i >= 0; i--) {
            int maxSucc = 0;
            for (auto& s : sunits[i].succs) {
                int scp = sunits[s.to].critPath;
                if (scp > maxSucc) maxSucc = scp;
            }
            sunits[i].critPath = CortexA53SchedModel().latency(sunits[i].inst->op) + maxSucc;
        }

        // Delegate to MachineScheduler for list scheduling.
        MachineScheduler ms;
        bool didReorder = ms.schedule(dag);

        // Write back scheduled order into the block.
        if (didReorder) {
            auto& order = dag.order();
            if (!order.empty() && order.size() == block.insts.size()) {
                std::vector<lir::LInst> reordered;
                reordered.reserve(order.size());
                for (auto* inst : order)
                    reordered.push_back(std::move(*inst));
                block.insts = std::move(reordered);
            }
        }
        return didReorder;
    }
};

} } // namespace sycc::codegen
