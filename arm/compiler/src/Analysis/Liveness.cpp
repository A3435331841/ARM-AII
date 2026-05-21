#include "Analysis/Liveness.h"
#include <climits>
#include <unordered_set>
#include <algorithm>

namespace sycc { namespace mir {

namespace {

// Compute the set of values USED by an instruction (operands that are SSA values,
// not constants/globals/blocks).
void collectUses(Instruction* i, std::vector<Value*>& out) {
    if (auto* phi = dynamic_cast<PhiInst*>(i)) {
        // Phi operands are NOT used at this BB's entry — they're used at the
        // incoming predecessor's exit. Handled separately in the fixpoint.
        return;
    }
    for (unsigned k = 0; k < i->numOperands(); k++) {
        Value* v = i->operand(k);
        if (dynamic_cast<Instruction*>(v) || dynamic_cast<Argument*>(v)) out.push_back(v);
    }
}
Value* getDef(Instruction* i) {
    if (!i->hasResult()) return nullptr;
    return i;
}

} // anon

LivenessInfo LivenessAnalysis::runImpl(Function& f, AnalysisManager&) {
    LivenessInfo L;
    // 1) Linearize reachable BBs in creation order.
    std::unordered_set<BasicBlock*> reach;
    if (f.entry()) {
        std::vector<BasicBlock*> stk = {f.entry()};
        reach.insert(f.entry());
        while (!stk.empty()) {
            auto* b = stk.back(); stk.pop_back();
            for (auto* s : b->successors()) if (reach.insert(s).second) stk.push_back(s);
        }
    }
    int idx = 0;
    for (auto& bb : f.blocks()) {
        if (!reach.count(bb.get())) continue;
        L.bbStart[bb.get()] = idx;
        for (auto* i = bb->first(); i; i = i->next()) {
            L.order.push_back(i);
            L.pos[i] = idx++;
        }
        L.bbEnd[bb.get()] = idx;
    }

    // 2) Iterative data-flow liveness:
    //     liveIn[B]  = use[B] ∪ (liveOut[B] \ def[B])
    //     liveOut[B] = ⋃_{S ∈ succ(B)} liveIn[S]
    //  where `use[B]` = variables used before any def in B, plus phi-incoming values
    //  from any successor's phi that names B as its pred block.
    //  Phi uses: for each succ S with phi φ in S, φ's incoming value from B
    //  is live-out of B.

    std::unordered_map<BasicBlock*, std::unordered_set<Value*>> useB, defB;
    for (auto& bb : f.blocks()) {
        if (!reach.count(bb.get())) continue;
        auto& U = useB[bb.get()];
        auto& D = defB[bb.get()];
        for (auto* i = bb->first(); i; i = i->next()) {
            if (dynamic_cast<PhiInst*>(i)) {
                // Phi's def is itself; phi's uses are processed via successor
                // liveness (each incoming value is used at predecessor's exit).
                D.insert(i);
                continue;
            }
            std::vector<Value*> uses;
            collectUses(i, uses);
            for (Value* v : uses) if (!D.count(v)) U.insert(v);
            if (Value* d = getDef(i)) D.insert(d);
        }
    }

    // Fixpoint.
    bool changed = true;
    while (changed) {
        changed = false;
        // Reverse post-order for faster convergence (approximation: iterate in
        // reverse of creation order — fine for forward CFG).
        for (auto it = f.blocks().rbegin(); it != f.blocks().rend(); ++it) {
            BasicBlock* bb = it->get();
            if (!reach.count(bb)) continue;
            auto newOut = L.liveOut[bb];
            for (auto* s : bb->successors()) {
                // liveIn[S] (excluding phi-own-def; phi values are handled explicitly below)
                auto& liveInS = L.liveIn[s];
                for (auto* v : liveInS) newOut.insert(v);
                // Phi uses: for each phi in s, the incoming value from bb.
                for (auto* i = s->first(); i; i = i->next()) {
                    auto* phi = dynamic_cast<PhiInst*>(i);
                    if (!phi) break;
                    for (unsigned k = 0; k < phi->numIncoming(); k++) {
                        if (phi->incomingBlock(k) == bb) {
                            Value* v = phi->incomingValue(k);
                            if (dynamic_cast<Instruction*>(v) || dynamic_cast<Argument*>(v))
                                newOut.insert(v);
                            break;
                        }
                    }
                }
            }
            if (newOut != L.liveOut[bb]) { L.liveOut[bb] = newOut; changed = true; }
            // liveIn = use ∪ (liveOut \ def)
            auto newIn = useB[bb];
            for (auto* v : L.liveOut[bb]) if (!defB[bb].count(v)) newIn.insert(v);
            if (newIn != L.liveIn[bb]) { L.liveIn[bb] = newIn; changed = true; }
        }
    }

    // 3) Compute per-value intervals.
    // Initialize from defs.
    for (auto* inst : L.order) {
        int p = L.pos[inst];
        if (inst->hasResult()) {
            auto& iv = L.interval[inst];
            iv.start = std::min(iv.start, p);
            iv.end = std::max(iv.end, p);
        }
    }
    // Arguments: start at 0, end extends via uses.
    for (auto& a : f.args()) {
        auto& iv = L.interval[a.get()];
        iv.start = 0;
        iv.end = std::max(iv.end, 0);
    }
    // Extend via uses.
    for (auto* inst : L.order) {
        int p = L.pos[inst];
        if (auto* phi = dynamic_cast<PhiInst*>(inst)) {
            // Each incoming value is live up to the end of its predecessor bb.
            for (unsigned k = 0; k < phi->numIncoming(); k++) {
                Value* v = phi->incomingValue(k);
                BasicBlock* pb = phi->incomingBlock(k);
                if (!reach.count(pb)) continue;
                auto it = L.interval.find(v);
                if (it == L.interval.end()) continue;
                int pe = L.bbEnd[pb] - 1;
                it->second.end = std::max(it->second.end, pe);
            }
            continue;
        }
        for (unsigned k = 0; k < inst->numOperands(); k++) {
            Value* v = inst->operand(k);
            auto it = L.interval.find(v);
            if (it == L.interval.end()) continue;
            it->second.end = std::max(it->second.end, p);
        }
    }
    // Extend via live-out: for each BB and each value in liveOut, extend end to bbEnd - 1.
    for (auto& bb : f.blocks()) {
        if (!reach.count(bb.get())) continue;
        int be = L.bbEnd[bb.get()] - 1;
        for (Value* v : L.liveOut[bb.get()]) {
            auto it = L.interval.find(v);
            if (it == L.interval.end()) continue;
            it->second.end = std::max(it->second.end, be);
        }
        // Live-in values whose def is in a later block (from a back-edge) need
        // their interval to reach from bbStart onwards. But since we extend
        // through uses transitively via data flow, usually liveOut on ALL
        // predecessors of the header captures it. As a belt-and-suspenders,
        // also extend interval start backward for values that are live-in.
        int bs = L.bbStart[bb.get()];
        for (Value* v : L.liveIn[bb.get()]) {
            auto it = L.interval.find(v);
            if (it == L.interval.end()) continue;
            it->second.start = std::min(it->second.start, bs);
        }
    }
    // Compute crossesCall.
    for (auto& kv : L.interval) {
        auto& iv = kv.second;
        if (iv.end < iv.start) continue;
        for (int p = iv.start; p <= iv.end && p < (int)L.order.size(); p++) {
            if (L.order[p]->op() == Op::Call) { iv.crossesCall = true; break; }
        }
    }
    return L;
}

} }
