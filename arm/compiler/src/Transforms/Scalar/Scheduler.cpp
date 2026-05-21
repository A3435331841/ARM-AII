#include "Transforms/Passes.h"
#include <vector>
#include <unordered_map>
#include <unordered_set>
#include <algorithm>

namespace sycc { namespace mir {

// BB-local list scheduling on MIR.
//
// Constructs a dependence DAG within a single basic block:
//   - Data dependence: if inst Y uses the result of inst X, X -> Y.
//   - Memory dependence: Store must precede every subsequent Load/Store/Call
//     (conservative: treat them as totally ordered).
//   - Call dependence: calls preserve their order w.r.t. each other and memory.
//   - Terminator is sink: always last.
//   - Phi nodes are pinned to the top of the block (can't reorder).
//
// Scheduler: ready list, priority = critical path length (approximates longer
// latencies higher). Pick the ready instruction with highest priority. Pipeline
// latencies are modelled as:
//   Load: 4 cycles, Store: 1, MUL: 4, SDIV: 12, FMUL: 5, FDIV: 14, others: 1
//
// Purely reorders within a BB; does not move across blocks.

class Scheduler : public FunctionPassBase {
public:
    const char* name() const override { return "Scheduler"; }
    PreservedAnalyses runOnFunction(Function& f, AnalysisManager&) override {
        bool any = false;
        for (auto& bb : f.blocks()) any = scheduleBB(*bb) || any;
        return any ? PreservedAnalyses::none() : PreservedAnalyses::all();
    }
private:
    static int latencyOf(Op o) {
        switch (o) {
            case Op::Load:  return 4;
            case Op::Mul: case Op::FMul: return 4;
            case Op::SDiv: case Op::SRem: return 12;
            case Op::FDiv: return 14;
            case Op::FAdd: case Op::FSub: return 3;
            case Op::Call: return 8;
            default: return 1;
        }
    }
    static bool isMemOrCall(Op o) {
        switch (o) { case Op::Load: case Op::Store: case Op::Call: return true; default: return false; }
    }
    bool scheduleBB(BasicBlock& bb) {
        // Collect instructions. Phi nodes stay pinned at top; terminator at end.
        std::vector<Instruction*> phis, body;
        Instruction* term = nullptr;
        for (auto* i = bb.first(); i; i = i->next()) {
            if (i->op() == Op::Phi) { phis.push_back(i); continue; }
            if (i->isTerminator()) { term = i; continue; }
            body.push_back(i);
        }
        int n = body.size();
        if (n <= 1) return false;
        // Build deps: pred[i] = list of predecessor indices.
        std::vector<std::vector<int>> pred(n), succ(n);
        std::unordered_map<Instruction*, int> idx;
        for (int i = 0; i < n; i++) idx[body[i]] = i;
        // Data deps: for each inst, look at operands; if operand is body[k], k < i → k -> i.
        int lastMem = -1;  // last memory/call inst index so far
        for (int i = 0; i < n; i++) {
            auto* x = body[i];
            for (unsigned k = 0; k < x->numOperands(); k++) {
                auto it = idx.find(dynamic_cast<Instruction*>(x->operand(k)));
                if (it != idx.end() && it->second < i) {
                    pred[i].push_back(it->second);
                    succ[it->second].push_back(i);
                }
            }
            if (isMemOrCall(x->op())) {
                if (lastMem >= 0) {
                    pred[i].push_back(lastMem);
                    succ[lastMem].push_back(i);
                }
                lastMem = i;
            }
        }
        // Compute critical path length (priority = longest latency-weighted dist to sink).
        std::vector<int> crit(n, 0);
        // Process in reverse topological order (since succ goes forward, reverse body):
        for (int i = n - 1; i >= 0; i--) {
            int best = 0;
            for (int s : succ[i]) best = std::max(best, crit[s]);
            crit[i] = best + latencyOf(body[i]->op());
        }
        // Scheduler.
        std::vector<int> inDeg(n, 0);
        for (int i = 0; i < n; i++) inDeg[i] = pred[i].size();
        std::vector<int> ready;
        for (int i = 0; i < n; i++) if (inDeg[i] == 0) ready.push_back(i);
        std::vector<int> outOrder;
        while (!ready.empty()) {
            // Pick highest priority.
            int bestIdx = 0;
            for (size_t k = 1; k < ready.size(); k++) {
                if (crit[ready[k]] > crit[ready[bestIdx]]) bestIdx = k;
                else if (crit[ready[k]] == crit[ready[bestIdx]] && ready[k] < ready[bestIdx])
                    bestIdx = k;  // tie-break by original position (stable)
            }
            int pick = ready[bestIdx];
            ready.erase(ready.begin() + bestIdx);
            outOrder.push_back(pick);
            for (int s : succ[pick]) if (--inDeg[s] == 0) ready.push_back(s);
        }
        if ((int)outOrder.size() != n) return false;  // cycle / bug; skip

        // Check if order changed.
        bool changed = false;
        for (int i = 0; i < n; i++) if (outOrder[i] != i) { changed = true; break; }
        if (!changed) return false;

        // Rebuild BB: remove all body insts, re-append in new order.
        for (auto* x : body) bb.removeInst(x);
        // Insert before terminator (if present).
        for (int i : outOrder) {
            if (term) bb.insertBefore(term, body[i]);
            else      bb.append(body[i]);
        }
        return true;
    }
};

FunctionPassBase* createScheduler() { return new Scheduler(); }

} }
