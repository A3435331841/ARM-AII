#pragma once

#include "CodeGen/Scheduling/CortexA53SchedModel.h"
#include "CodeGen/Scheduling/SchedStrategy.h"
#include "CodeGen/Scheduling/ScheduleDAG.h"
#include "LIR/MachineFunction.h"

#include <algorithm>
#include <queue>
#include <vector>

namespace sycc { namespace codegen {

// ==========================================================================
// MachineScheduler — critical-path-driven list scheduler for LIR blocks.
// Replaces the previous stable_sort heuristic with a proper scheduling DAG.
// ==========================================================================
class MachineScheduler : public SchedStrategy {
public:
    bool run(lir::LFunction& function) const {
        bool changed = false;
        for (auto& block : function.blocks) {
            ScheduleDAG dag(*block);
            dag.buildDependencies();
            if (schedule(dag)) changed = true;
            // Write back scheduled order into block
            auto& order = dag.order();
            if (!order.empty() && order.size() == block->insts.size()) {
                std::vector<lir::LInst> reordered;
                for (auto* inst : order)
                    reordered.push_back(std::move(*inst));
                block->insts = std::move(reordered);
            }
        }
        return changed;
    }

    bool schedule(ScheduleDAG& dag) const override {
        auto& sunits = dag.sunits();
        unsigned N = static_cast<unsigned>(sunits.size());
        if (N < 2) return false;

        CortexA53SchedModel model;

        // Compute critical path (bottom-up).
        for (int i = static_cast<int>(N) - 1; i >= 0; i--) {
            int maxSucc = 0;
            for (auto& s : sunits[i].succs)
                if (sunits[s.to].critPath > maxSucc)
                    maxSucc = sunits[s.to].critPath;
            sunits[i].critPath = model.latency(sunits[i].inst->op) + maxSucc;
        }

        std::vector<unsigned> unschedPreds(N);
        for (unsigned i = 0; i < N; i++)
            unschedPreds[i] = static_cast<unsigned>(sunits[i].preds.size());

        auto cmp = [&](unsigned a, unsigned b) {
            if (sunits[a].critPath != sunits[b].critPath)
                return sunits[a].critPath < sunits[b].critPath;
            return a > b;
        };
        std::priority_queue<unsigned, std::vector<unsigned>, decltype(cmp)> ready(cmp);

        for (unsigned i = 0; i < N; i++)
            if (unschedPreds[i] == 0)
                ready.push(i);

        std::vector<lir::LInst*>& order = dag.order();
        order.clear();
        order.reserve(N);

        int pipeFree[2] = {0, 0};
        int cycle = 0;

        while (!ready.empty()) {
            // Pick the highest-priority ready instructions that can issue.
            // Try to issue up to 2 instructions per cycle (dual-issue).
            bool issued = false;
            std::vector<unsigned> deferred;
            int issuedThisCycle = 0;
            while (!ready.empty() && issuedThisCycle < 2) {
                unsigned u = ready.top(); ready.pop();
                int pl = model.pipeline(sunits[u].inst->op);
                bool canIssue = false;
                if (pl == 2)
                    canIssue = (pipeFree[0] <= cycle || pipeFree[1] <= cycle);
                else if (pl >= 0)
                    canIssue = (pipeFree[pl] <= cycle);
                else
                    canIssue = (pipeFree[0] <= cycle && pipeFree[1] <= cycle);

                if (canIssue) {
                    order.push_back(sunits[u].inst);
                    int lat = model.latency(sunits[u].inst->op);
                    if (pl == -1) {
                        pipeFree[0] = cycle + lat;
                        pipeFree[1] = cycle + lat;
                    } else if (pl == 2) {
                        if (pipeFree[0] <= cycle) pipeFree[0] = cycle + lat;
                        else pipeFree[1] = cycle + lat;
                    } else {
                        pipeFree[pl] = cycle + lat;
                    }
                    for (auto& s : sunits[u].succs)
                        if (--unschedPreds[s.to] == 0)
                            ready.push(s.to);
                    issued = true;
                    issuedThisCycle++;
                } else {
                    deferred.push_back(u);
                }
            }
            for (unsigned u : deferred) ready.push(u);
            if (!issued) cycle++;
            else cycle++; // Advance cycle after issuing (dual-issue in same cycle)
        }
        return order.size() == N;
    }
};

} } // namespace sycc::codegen
