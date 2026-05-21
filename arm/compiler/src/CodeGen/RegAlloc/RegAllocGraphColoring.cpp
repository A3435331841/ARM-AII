#include "CodeGen/RegAlloc/RegAllocGraphColoring.h"
#include "CodeGen/RegAlloc/Spiller.h"
#include "Target/AArch64/AArch64RegisterInfo.h"

#include <algorithm>
#include <climits>
#include <cstdlib>
#include <unordered_map>
#include <unordered_set>
#include <vector>

namespace sycc { namespace codegen {

namespace {

struct GInterval {
    int vreg;
    int start = INT_MAX;
    int end = -1;
    bool crossesCall = false;
    lir::LRegClass cls = lir::LRegClass::GPR32;
    int degree = 0;            // number of interfering neighbors
    double spillCost = 0.0;
    std::string color;         // assigned phys reg
    bool spilled = false;
    bool onStack = false;
    std::vector<int> neighbors; // vregs that interfere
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

void gatherIntervals(lir::LFunction& f, Linear& L, std::vector<GInterval>& ivals) {
    ivals.assign(f.nextVReg, GInterval{});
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

// Two intervals interfere if their live ranges overlap.
static bool interfere(const GInterval& a, const GInterval& b) {
    if (a.end < a.start || b.end < b.start) return false;
    return a.start <= b.end && b.start <= a.end;
}

void buildInterferenceGraph(std::vector<GInterval>& ivals) {
    int n = static_cast<int>(ivals.size());
    for (int i = 0; i < n; i++) {
        if (ivals[i].end < ivals[i].start) continue;
        for (int j = i + 1; j < n; j++) {
            if (ivals[j].end < ivals[j].start) continue;
            if (interfere(ivals[i], ivals[j])) {
                ivals[i].neighbors.push_back(j);
                ivals[j].neighbors.push_back(i);
                ivals[i].degree++;
                ivals[j].degree++;
            }
        }
    }
}

void computeSpillCosts(lir::LFunction& f, Linear& L, std::vector<GInterval>& ivals) {
    // Simple spill cost: count of defs + uses, weighted by estimated execution freq.
    // Loop depth estimation: count back-edges reaching this instruction.
    for (auto& iv : ivals) {
        if (iv.end < iv.start) continue;
        double cost = 0.0;
        for (int pos = iv.start; pos <= iv.end; pos++) {
            auto* ins = L.insts[pos];
            for (auto& d : ins->defs)
                if (d.isVirtual && d.id == iv.vreg) cost += 1.0;
            for (auto& u : ins->uses)
                if (u.kind == lir::LOperand::Reg && u.reg.isVirtual && u.reg.id == iv.vreg)
                    cost += 1.0;
        }
        iv.spillCost = cost > 0 ? cost / static_cast<double>(iv.end - iv.start + 1) : 0.0;
    }
    (void)f;
}

// Chaitin-Briggs: simplify nodes with degree < k, spill if stuck.
void colorGraph(std::vector<GInterval>& ivals, int k,
                const std::vector<std::string>& regs,
                std::unordered_set<std::string>& csSet) {
    int n = static_cast<int>(ivals.size());
    std::vector<int> active;
    for (int i = 0; i < n; i++)
        if (ivals[i].end >= ivals[i].start)
            active.push_back(i);

    std::vector<int> stack;

    // Simplify loop
    while (!active.empty()) {
        // Find a node with degree < k
        int pick = -1;
        for (int idx : active) {
            if (ivals[idx].degree < k) { pick = idx; break; }
        }
        if (pick < 0) {
            // Spill heuristic: pick node with lowest spill cost / degree ratio
            double bestRatio = 1e18;
            for (int idx : active) {
                if (ivals[idx].spilled) continue;
                double ratio = ivals[idx].degree > 0
                                   ? ivals[idx].spillCost / static_cast<double>(ivals[idx].degree)
                                   : ivals[idx].spillCost;
                if (ratio < bestRatio) { bestRatio = ratio; pick = idx; }
            }
            if (pick < 0) pick = active.front();
            ivals[pick].spilled = true;
        }
        stack.push_back(pick);
        ivals[pick].onStack = true;
        active.erase(std::remove(active.begin(), active.end(), pick), active.end());
        // Decrease degree of neighbors still in active
        for (int nb : ivals[pick].neighbors)
            if (!ivals[nb].onStack && !ivals[nb].spilled)
                ivals[nb].degree--;
    }

    // Select: pop from stack, assign lowest available register
    std::reverse(stack.begin(), stack.end());
    for (int idx : stack) {
        if (ivals[idx].spilled) continue;
        std::unordered_set<std::string> used;
        for (int nb : ivals[idx].neighbors)
            if (!ivals[nb].color.empty())
                used.insert(ivals[nb].color);
        for (const auto& r : regs) {
            if (!used.count(r)) {
                ivals[idx].color = r;
                if (r.size() > 1 && (r[0] == 'w' || r[0] == 'x')) {
                    int num = std::atoi(r.c_str() + 1);
                    if (num >= 19 && num <= 28) csSet.insert(r);
                } else if (r.size() > 1 && (r[0] == 's' || r[0] == 'd')) {
                    int num = std::atoi(r.c_str() + 1);
                    if (num >= 8 && num <= 15) csSet.insert(r);
                }
                break;
            }
        }
    }
}

void rewrite(lir::LFunction& f, std::vector<GInterval>& ivals) {
    // Insert spill code for spilled intervals
    Spiller spiller;
    std::vector<lir::LInst*> linear;
    for (auto& bb : f.blocks)
        for (auto& i : bb->insts)
            linear.push_back(&i);

    for (auto& iv : ivals) {
        if (iv.spilled && iv.end >= iv.start) {
            spiller.assignSlot(f, iv.vreg);
            spiller.insertSpillCode(f, iv.vreg, linear);
        }
    }

    auto mapReg = [&](lir::LReg& r) {
        if (!r.isVirtual) return;
        if (r.id < 0 || r.id >= static_cast<int>(ivals.size())) return;
        auto& iv = ivals[r.id];
        if (!iv.color.empty() && !iv.spilled) {
            r.isVirtual = false;
            r.isPhys = true;
            r.physName = iv.color;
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

void RegAllocGraphColoring::run(lir::LModule& module) const {
    aarch64::AArch64RegisterInfo ri;

    for (auto& lf : module.funcs) {
        std::vector<GInterval> ivals;
        Linear L = flatten(*lf);
        gatherIntervals(*lf, L, ivals);

        // Separate integer and float intervals
        std::vector<int> intNodes, floatNodes;
        for (int i = 0; i < static_cast<int>(ivals.size()); i++) {
            if (ivals[i].end < ivals[i].start) continue;
            if (ivals[i].cls == lir::LRegClass::FPR32 || ivals[i].cls == lir::LRegClass::FPR64)
                floatNodes.push_back(i);
            else
                intNodes.push_back(i);
        }

        buildInterferenceGraph(ivals);
        computeSpillCosts(*lf, L, ivals);

        std::unordered_set<std::string> csInt, csFloat;

        // Color integer intervals
        if (!intNodes.empty()) {
            auto intCaller = ri.intCallerSaved();
            auto intCallee = ri.intCalleeSaved();
            std::vector<std::string> intRegs;
            for (auto& r : intCaller) { r[0] = 'w'; intRegs.push_back(r); }
            for (auto& r : intCallee) { r[0] = 'w'; intRegs.push_back(r); }
            int kInt = static_cast<int>(intRegs.size());

            // Only color if k is large enough
            colorGraph(ivals, kInt, intRegs, csInt);
        }

        // Color float intervals
        if (!floatNodes.empty()) {
            auto floatCaller = ri.floatCallerSaved();
            auto floatCallee = ri.floatCalleeSaved();
            std::vector<std::string> floatRegs;
            for (auto& r : floatCaller) floatRegs.push_back(r);
            for (auto& r : floatCallee) floatRegs.push_back(r);
            int kFloat = static_cast<int>(floatRegs.size());

            colorGraph(ivals, kFloat, floatRegs, csFloat);
        }

        rewrite(*lf, ivals);

        lf->spillSlotOffset.assign(lf->nextVReg, -1);
        lf->assignedPhysByVReg.assign(lf->nextVReg, std::string());
        for (auto& iv : ivals) {
            if (iv.end < iv.start) continue;
            if (iv.spilled) {
                if (iv.vreg >= 0 && iv.vreg < lf->nextVReg)
                    lf->spillSlotOffset[iv.vreg] = -2;
            } else if (!iv.color.empty() && iv.vreg >= 0 && iv.vreg < lf->nextVReg) {
                std::string phys = iv.color;
                if (iv.cls == lir::LRegClass::GPR64 && !phys.empty() && phys[0] == 'w') phys[0] = 'x';
                if (iv.cls == lir::LRegClass::GPR32 && !phys.empty() && phys[0] == 'x') phys[0] = 'w';
                if (iv.cls == lir::LRegClass::FPR32 && !phys.empty() && phys[0] == 'd') phys[0] = 's';
                lf->assignedPhysByVReg[iv.vreg] = phys;
            }
        }
        for (auto& r : csInt) lf->calleeSavedInt.push_back(r);
        for (auto& r : csFloat) lf->calleeSavedFloat.push_back(r);
    }
}

} } // namespace sycc::codegen
