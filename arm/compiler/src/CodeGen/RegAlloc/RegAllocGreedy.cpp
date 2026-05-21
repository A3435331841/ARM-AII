#include "CodeGen/RegAlloc/RegAllocGreedy.h"
#include "CodeGen/RegAlloc/Spiller.h"
#include "CodeGen/RegAlloc/SplitKit.h"
#include "Target/AArch64/AArch64RegisterInfo.h"

#include <algorithm>
#include <climits>
#include <cstdlib>
#include <queue>
#include <unordered_map>
#include <unordered_set>

namespace sycc { namespace codegen {

namespace {

struct Interval {
    int vreg;
    int start = INT_MAX;
    int end = -1;
    bool crossesCall = false;
    lir::LRegClass cls = lir::LRegClass::GPR32;
    std::string phys;
    bool spilled = false;
    bool splitChild = false;  // true if this is a child of a split
};

struct Linear {
    std::vector<lir::LInst*> insts;
    std::vector<int> bbStart, bbEnd;
};

Linear flatten(lir::LFunction& f) {
    Linear L;
    for (auto& bb : f.blocks) {
        L.bbStart.push_back(static_cast<int>(L.insts.size()));
        for (auto& i : bb->insts) L.insts.push_back(&i);
        L.bbEnd.push_back(static_cast<int>(L.insts.size()));
    }
    return L;
}

void gatherIntervals(lir::LFunction& f, Linear& L, std::vector<Interval>& ivals) {
    ivals.assign(f.nextVReg, Interval{});
    for (int i = 0; i < f.nextVReg; i++) {
        ivals[i].vreg = i;
        ivals[i].cls = (i < static_cast<int>(f.vregClass.size())) ? f.vregClass[i] : lir::LRegClass::GPR32;
    }
    for (int pos = 0; pos < static_cast<int>(L.insts.size()); pos++) {
        lir::LInst* ins = L.insts[pos];
        for (auto& d : ins->defs) {
            if (d.isVirtual) {
                auto& iv = ivals[d.id];
                if (pos < iv.start) iv.start = pos;
                if (pos > iv.end) iv.end = pos;
            }
        }
        for (auto& u : ins->uses) {
            if (u.kind == lir::LOperand::Reg && u.reg.isVirtual) {
                auto& iv = ivals[u.reg.id];
                if (pos < iv.start) iv.start = pos;
                if (pos > iv.end) iv.end = pos;
            }
        }
    }
    std::unordered_map<std::string, int> labelToBBIdx;
    for (size_t bi = 0; bi < f.blocks.size(); bi++)
        labelToBBIdx[f.blocks[bi]->label] = static_cast<int>(bi);
    for (size_t bi = 0; bi < f.blocks.size(); bi++) {
        auto& bb = *f.blocks[bi];
        if (bb.insts.empty()) continue;
        int endIdx = L.bbEnd[bi] - 1;
        for (auto& ins : bb.insts) {
            if (ins.op != lir::LOp::B && ins.op != lir::LOp::CBZ &&
                ins.op != lir::LOp::CBNZ && ins.op != lir::LOp::BCOND) continue;
            std::string tgtLabel;
            for (auto& u : ins.uses)
                if (u.kind == lir::LOperand::Label) { tgtLabel = u.sym; break; }
            if (tgtLabel.empty()) continue;
            auto it = labelToBBIdx.find(tgtLabel);
            if (it == labelToBBIdx.end()) continue;
            int tgtBB = it->second;
            if (tgtBB <= static_cast<int>(bi)) {
                int tgtStart = L.bbStart[tgtBB];
                for (auto& iv : ivals) {
                    if (iv.end < iv.start) continue;
                    if (iv.start <= endIdx && iv.end >= tgtStart)
                        if (endIdx > iv.end) iv.end = endIdx;
                }
            }
        }
    }
    for (auto& iv : ivals) {
        iv.crossesCall = false;
        if (iv.end < iv.start) continue;
        for (int p = iv.start; p <= iv.end; p++)
            if (L.insts[p]->op == lir::LOp::BL) { iv.crossesCall = true; break; }
    }
}

static std::vector<std::string> buildIntCallee() {
    aarch64::AArch64RegisterInfo ri;
    auto v = ri.intCalleeSaved();
    for (auto& r : v) r[0] = 'w';
    return v;
}
static std::vector<std::string> buildIntCaller() {
    aarch64::AArch64RegisterInfo ri;
    auto v = ri.intCallerSaved();
    for (auto& r : v) r[0] = 'w';
    return v;
}
static std::vector<std::string> buildFloatCallee() {
    aarch64::AArch64RegisterInfo ri;
    return ri.floatCalleeSaved();
}
static std::vector<std::string> buildFloatCaller() {
    aarch64::AArch64RegisterInfo ri;
    return ri.floatCallerSaved();
}

// Max-heap for eviction: interval with furthest end is on top.
struct EvictCmp {
    bool operator()(Interval* a, Interval* b) const { return a->end < b->end; }
};

void runGreedy(lir::LFunction& f, Linear& L, std::vector<Interval>& ivals,
               std::unordered_set<std::string>& csInt,
               std::unordered_set<std::string>& csFloat) {
    auto intCallee  = buildIntCallee();
    auto intCaller  = buildIntCaller();
    auto floatCallee = buildFloatCallee();
    auto floatCaller = buildFloatCaller();

    // Build initial worklist sorted by start position.
    std::vector<Interval*> work;
    for (auto& iv : ivals) if (iv.end >= iv.start) work.push_back(&iv);
    std::sort(work.begin(), work.end(), [](Interval* a, Interval* b) {
        return a->start < b->start;
    });

    // Priority queues: max-heap by end position for eviction
    std::priority_queue<Interval*, std::vector<Interval*>, EvictCmp> activeQInt, activeQFlt;

    std::vector<std::string> freeIntCS = intCallee;
    std::vector<std::string> freeIntCALL = intCaller;
    std::vector<std::string> freeFltCS = floatCallee;
    std::vector<std::string> freeFltCALL = floatCaller;

    Spiller spiller;
    SplitKit splitter;

    auto expire = [&](int pos) {
        auto sweep = [&](auto& pq, auto& poolCS, auto& poolCall) {
            std::vector<Interval*> stillActive;
            while (!pq.empty()) {
                Interval* iv = pq.top(); pq.pop();
                if (iv->end < pos) {
                    if (!iv->phys.empty() && !iv->spilled) {
                        bool isCS = false;
                        if (iv->phys[0] == 'w' || iv->phys[0] == 'x') {
                            int n = std::atoi(iv->phys.c_str() + 1);
                            isCS = (n >= 19 && n <= 28);
                        } else if (iv->phys[0] == 's' || iv->phys[0] == 'd') {
                            int n = std::atoi(iv->phys.c_str() + 1);
                            isCS = (n >= 8 && n <= 15);
                        }
                        if (isCS) poolCS.push_back(iv->phys);
                        else poolCall.push_back(iv->phys);
                    }
                } else {
                    stillActive.push_back(iv);
                }
            }
            for (auto* iv : stillActive) pq.push(iv);
        };
        sweep(activeQInt, freeIntCS, freeIntCALL);
        sweep(activeQFlt, freeFltCS, freeFltCALL);
    };

    auto evictOne = [&](bool isFloat) -> Interval* {
        auto& pq = isFloat ? activeQFlt : activeQInt;
        if (pq.empty()) return nullptr;
        Interval* victim = pq.top(); pq.pop();
        victim->spilled = true;
        spiller.assignSlot(f, victim->vreg);
        std::string phys = victim->phys;
        victim->phys.clear();
        if (isFloat) {
            freeFltCS.push_back(phys);
        } else {
            if (!phys.empty() && (phys[0] == 'w' || phys[0] == 'x')) {
                int n = std::atoi(phys.c_str() + 1);
                if (n >= 19 && n <= 28) freeIntCS.push_back(phys);
                else freeIntCALL.push_back(phys);
            }
        }
        return victim;
    };

    // Try to split an interval that can't get a register.
    // Returns true if split succeeded and new intervals were added to worklist.
    auto trySplit = [&](Interval* iv, std::vector<Interval*>& wl) -> bool {
        // Collect use positions for the interval
        std::vector<int> usePositions;
        for (int p = iv->start; p <= iv->end && p < static_cast<int>(L.insts.size()); p++) {
            for (auto& u : L.insts[p]->uses)
                if (u.kind == lir::LOperand::Reg && u.reg.isVirtual && u.reg.id == iv->vreg)
                    { usePositions.push_back(p); break; }
            for (auto& d : L.insts[p]->defs)
                if (d.isVirtual && d.id == iv->vreg)
                    { usePositions.push_back(p); break; }
        }
        std::sort(usePositions.begin(), usePositions.end());
        usePositions.erase(std::unique(usePositions.begin(), usePositions.end()), usePositions.end());

        int splitPos = splitter.findSplitPoint(iv->start, iv->end, usePositions);

        // Only split if the gap is meaningful (at least 4 instructions).
        if (splitPos <= iv->start + 2 || splitPos >= iv->end - 2)
            return false;

        // Build start/end vectors for SplitKit
        std::vector<int> vregStarts(f.nextVReg, INT_MAX);
        std::vector<int> vregEnds(f.nextVReg, -1);
        for (auto& iv2 : ivals) {
            if (iv2.vreg >= 0 && iv2.vreg < f.nextVReg) {
                vregStarts[iv2.vreg] = iv2.start;
                vregEnds[iv2.vreg] = iv2.end;
            }
        }

        auto sr = splitter.split(f, iv->vreg, splitPos, vregStarts, vregEnds);
        if (sr.newVReg < 0) return false;

        int origEnd = iv->end;
        int origVReg = iv->vreg;
        lir::LRegClass origCls = iv->cls;

        // Shrink original interval to "before" half
        iv->end = splitPos;

        // Rewrite "after" half instructions: replace old vreg with new vreg
        for (int p = splitPos + 1; p <= origEnd && p < static_cast<int>(L.insts.size()); p++) {
            for (auto& u : L.insts[p]->uses)
                if (u.kind == lir::LOperand::Reg && u.reg.isVirtual && u.reg.id == origVReg)
                    u.reg.id = sr.newVReg;
            for (auto& d : L.insts[p]->defs)
                if (d.isVirtual && d.id == origVReg)
                    d.id = sr.newVReg;
        }

        // Insert copy at split boundary: newVReg = oldVReg
        lir::LInst copy;
        copy.op = lir::LOp::MOV;
        lir::LReg dst; dst.isVirtual = true; dst.id = sr.newVReg; dst.cls = origCls;
        lir::LReg src; src.isVirtual = true; src.id = origVReg; src.cls = origCls;
        lir::LOperand dstOp, srcOp;
        dstOp.kind = lir::LOperand::Reg; dstOp.reg = dst;
        srcOp.kind = lir::LOperand::Reg; srcOp.reg = src;
        copy.defs.push_back(dst);
        copy.uses.push_back(srcOp);

        // Insert copy into the block containing splitPos
        for (size_t bi = 0; bi < f.blocks.size(); bi++) {
            if (L.bbStart[bi] <= splitPos && splitPos < L.bbEnd[bi]) {
                int localIdx = splitPos - L.bbStart[bi];
                auto it = f.blocks[bi]->insts.begin();
                std::advance(it, localIdx + 1);
                f.blocks[bi]->insts.insert(it, std::move(copy));
                break;
            }
        }

        // Save vreg indices BEFORE resize (all Interval* in wl become dangling after resize)
        std::vector<int> wlVRegs;
        wlVRegs.reserve(wl.size() + 2);
        for (auto* p : wl) wlVRegs.push_back(p->vreg);

        // Rebuild linear order and re-gather intervals
        L = flatten(f);
        ivals.resize(f.nextVReg);
        for (int i = 0; i < f.nextVReg; i++) {
            ivals[i].vreg = i;
            ivals[i].cls = (i < static_cast<int>(f.vregClass.size())) ? f.vregClass[i] : lir::LRegClass::GPR32;
        }
        gatherIntervals(f, L, ivals);

        // Rebuild wl from saved vreg indices
        wl.clear();
        for (int vr : wlVRegs) {
            if (vr >= 0 && vr < static_cast<int>(ivals.size()) &&
                ivals[vr].end >= ivals[vr].start) {
                wl.push_back(&ivals[vr]);
            }
        }

        // Create interval for the "after" half
        Interval* afterIv = &ivals[sr.newVReg];
        afterIv->splitChild = true;
        wl.push_back(afterIv);

        std::sort(wl.begin(), wl.end(), [](Interval* a, Interval* b) {
            return a->start < b->start;
        });
        return true;
    };

    // Main allocation loop: process intervals from worklist.
    size_t workIdx = 0;
    while (workIdx < work.size()) {
        Interval* iv = work[workIdx++];
        expire(iv->start);
        bool isFloat = (iv->cls == lir::LRegClass::FPR32 || iv->cls == lir::LRegClass::FPR64);
        auto& csPool   = isFloat ? freeFltCS   : freeIntCS;
        auto& callPool = isFloat ? freeFltCALL : freeIntCALL;
        auto& actQ     = isFloat ? activeQFlt  : activeQInt;

        std::string pick;
        if (iv->crossesCall) {
            if (!csPool.empty()) { pick = csPool.back(); csPool.pop_back(); }
            else {
                auto* victim = evictOne(isFloat);
                if (victim) {
                    pick = victim->phys;
                    if (pick[0] == 'w' || pick[0] == 'x') {
                        int n = std::atoi(pick.c_str() + 1);
                        if (n >= 19 && n <= 28) {
                            auto it = std::find(csPool.begin(), csPool.end(), pick);
                            if (it != csPool.end()) csPool.erase(it);
                        }
                    }
                }
            }
        } else {
            if (!callPool.empty()) { pick = callPool.back(); callPool.pop_back(); }
            else if (!csPool.empty()) { pick = csPool.back(); csPool.pop_back(); }
            else {
                auto* victim = evictOne(isFloat);
                if (victim) pick = victim->phys;
            }
        }

        if (!pick.empty()) {
            iv->phys = pick;
            actQ.push(iv);
            if (isFloat) {
                if (pick.size() > 1 && std::atoi(pick.c_str() + 1) >= 8 &&
                    std::atoi(pick.c_str() + 1) <= 15)
                    csFloat.insert(pick);
            } else {
                if (pick.size() > 1 && std::atoi(pick.c_str() + 1) >= 19)
                    csInt.insert(pick);
            }
        } else {
            // No register available. Try live-range splitting before full spill.
            if (!iv->splitChild && trySplit(iv, work)) {
                // Split succeeded — the two halves are now in the worklist.
                // Reset workIdx to re-process from the split point.
                workIdx = 0;
                // Replacing the queues avoids touching dangling Interval*
                // nodes left behind by ivals.resize() during splitting.
                activeQInt = {};
                activeQFlt = {};
                freeIntCS = intCallee;
                freeIntCALL = intCaller;
                freeFltCS = floatCallee;
                freeFltCALL = floatCaller;
                continue;
            }
            // Splitting not possible — full spill.
            iv->spilled = true;
            spiller.assignSlot(f, iv->vreg);
        }
    }

    // Insert spill code for evicted intervals
    for (auto& iv : ivals) {
        if (iv.spilled && iv.end >= iv.start)
            spiller.insertSpillCode(f, iv.vreg, L.insts);
    }
}

void rewrite(lir::LFunction& f, std::vector<Interval>& ivals) {
    auto mapReg = [&](lir::LReg& r) {
        if (!r.isVirtual) return;
        if (r.id < 0 || r.id >= static_cast<int>(ivals.size())) return;
        auto& iv = ivals[r.id];
        if (!iv.phys.empty() && !iv.spilled) {
            r.isVirtual = false;
            r.isPhys = true;
            r.physName = iv.phys;
            if (r.cls == lir::LRegClass::GPR64 && !r.physName.empty() && r.physName[0] == 'w')
                r.physName[0] = 'x';
            else if (r.cls == lir::LRegClass::GPR32 && !r.physName.empty() && r.physName[0] == 'x')
                r.physName[0] = 'w';
            else if (r.cls == lir::LRegClass::FPR32 && !r.physName.empty() && r.physName[0] == 'd')
                r.physName[0] = 's';
        }
    };
    for (auto& bb : f.blocks)
        for (auto& i : bb->insts) {
            for (auto& d : i.defs) mapReg(d);
            for (auto& u : i.uses)
                if (u.kind == lir::LOperand::Reg) mapReg(u.reg);
        }
}

} // namespace

void RegAllocGreedy::run(lir::LModule& module) const {
    for (auto& lf : module.funcs) {
        std::vector<Interval> ivals;
        Linear L = flatten(*lf);
        gatherIntervals(*lf, L, ivals);
        std::unordered_set<std::string> csInt, csFloat;
        runGreedy(*lf, L, ivals, csInt, csFloat);
        lf->spillSlotOffset.assign(lf->nextVReg, -1);
        lf->assignedPhysByVReg.assign(lf->nextVReg, std::string());
        for (auto& iv : ivals) {
            if (iv.end < iv.start) continue;
            if (!iv.phys.empty() && !iv.spilled && iv.vreg >= 0 && iv.vreg < lf->nextVReg) {
                std::string phys = iv.phys;
                if (iv.cls == lir::LRegClass::GPR64 && !phys.empty() && phys[0] == 'w')
                    phys[0] = 'x';
                if (iv.cls == lir::LRegClass::GPR32 && !phys.empty() && phys[0] == 'x')
                    phys[0] = 'w';
                if (iv.cls == lir::LRegClass::FPR32 && !phys.empty() && phys[0] == 'd')
                    phys[0] = 's';
                lf->assignedPhysByVReg[iv.vreg] = phys;
            } else if (iv.vreg >= 0 && iv.vreg < lf->nextVReg) {
                lf->spillSlotOffset[iv.vreg] = -2;
            }
        }
        rewrite(*lf, ivals);
        for (auto& r : csInt) lf->calleeSavedInt.push_back(r);
        for (auto& r : csFloat) lf->calleeSavedFloat.push_back(r);
    }
}

} } // namespace sycc::codegen
