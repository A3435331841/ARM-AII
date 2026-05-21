#include "CodeGen/Scheduling/PreRAScheduler.h"
#include "CodeGen/Scheduling/CortexA53SchedModel.h"
#include "CodeGen/Scheduling/ScheduleDAG.h"

#include <algorithm>
#include <queue>
#include <vector>

namespace sycc { namespace codegen {

bool PreRAScheduler::run(lir::LFunction& function) const {
    bool changed = false;
    for (auto& block : function.blocks)
        changed = scheduleBlock(*block) || changed;
    return changed;
}

bool PreRAScheduler::scheduleBlock(lir::LBlock& block) const {
    if (block.insts.size() < 2) return false;

    ScheduleDAG dag(block);
    dag.buildDependencies();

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

    // Unscheduled predecessor count.
    std::vector<unsigned> unschedPreds(N);
    for (unsigned i = 0; i < N; i++)
        unschedPreds[i] = static_cast<unsigned>(sunits[i].preds.size());

    // Ready queue: max-heap by critPath, tie-break by original position.
    auto cmp = [&](unsigned a, unsigned b) {
        if (sunits[a].critPath != sunits[b].critPath)
            return sunits[a].critPath < sunits[b].critPath;
        return a > b;
    };
    std::priority_queue<unsigned, std::vector<unsigned>, decltype(cmp)> ready(cmp);

    for (unsigned i = 0; i < N; i++)
        if (unschedPreds[i] == 0)
            ready.push(i);

    // Pipeline resource tracking (dual-issue).
    int pipeFree[2] = {0, 0};
    std::vector<lir::LInst> scheduled;
    std::vector<bool> scheduledFlag(N, false);
    int cycle = 0;

    while (!ready.empty()) {
        // Collect candidates that can issue this cycle.
        std::vector<unsigned> batch;
        while (!ready.empty()) {
            unsigned u = ready.top(); ready.pop();
            int pl = model.pipeline(sunits[u].inst->op);
            bool ok = false;
            if (pl == 2)
                ok = (pipeFree[0] <= cycle || pipeFree[1] <= cycle);
            else if (pl >= 0)
                ok = (pipeFree[pl] <= cycle);
            else // pl == -1: FP occupies both
                ok = (pipeFree[0] <= cycle && pipeFree[1] <= cycle);
            if (ok) batch.push_back(u);
            else break; // max-heap ensures if best can't issue, worse can't either
        }

        if (batch.empty()) {
            // Advance to next free pipeline slot.
            cycle++;
            continue;
        }

        // Issue up to 2 instructions per cycle (dual-issue).
        for (int slot = 0; slot < 2 && !batch.empty(); slot++) {
            // Pick best candidate that fits an available pipeline.
            int bestIdx = -1;
            for (size_t k = 0; k < batch.size(); k++) {
                unsigned u = batch[k];
                int pl = model.pipeline(sunits[u].inst->op);
                bool fits = false;
                int usePl = -1;
                if (pl == 2) {
                    if (pipeFree[0] <= cycle) { fits = true; usePl = 0; }
                    else if (pipeFree[1] <= cycle) { fits = true; usePl = 1; }
                } else if (pl >= 0) {
                    fits = (pipeFree[pl] <= cycle);
                    usePl = pl;
                } else {
                    fits = (pipeFree[0] <= cycle && pipeFree[1] <= cycle);
                    usePl = 0;
                }
                if (fits && (bestIdx < 0 ||
                     sunits[batch[k]].critPath > sunits[batch[bestIdx]].critPath)) {
                    bestIdx = static_cast<int>(k);
                    sunits[u].pipeline = usePl;
                }
            }
            if (bestIdx < 0) break; // dual-issue not possible this cycle

            unsigned u = batch[bestIdx];
            batch.erase(batch.begin() + bestIdx);

            sunits[u].schedCycle = cycle;
            scheduledFlag[u] = true;
            scheduled.push_back(*sunits[u].inst);

            int lat = model.latency(sunits[u].inst->op);
            int pl = model.pipeline(sunits[u].inst->op);
            if (pl == -1) {
                pipeFree[0] = cycle + lat;
                pipeFree[1] = cycle + lat;
            } else {
                int usePl = (pl == 2) ? sunits[u].pipeline : pl;
                pipeFree[usePl] = cycle + lat;
            }

            // Make successors ready.
            for (auto& s : sunits[u].succs)
                if (--unschedPreds[s.to] == 0)
                    ready.push(s.to);
        }

        // Re-queue unissued candidates.
        for (unsigned u : batch) ready.push(u);
        if (!batch.empty()) cycle++;
    }

    // Check if reordering occurred.
    bool changed = false;
    if (scheduled.size() == block.insts.size()) {
        for (unsigned i = 0; i < N; i++) {
            if (scheduled[i].op != block.insts[i].op) {
                changed = true;
                break;
            }
        }
    } else {
        changed = true;
    }
    if (changed)
        block.insts = std::move(scheduled);

    return changed;
}

} } // namespace sycc::codegen
