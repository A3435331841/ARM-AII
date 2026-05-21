#include "CodeGen/RegAlloc/RegAllocLinearScan.h"
#include "Target/AArch64/AArch64RegisterInfo.h"

#include <algorithm>
#include <climits>
#include <cstdlib>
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

void runScan(lir::LFunction& f, std::vector<Interval>& ivals,
             std::unordered_set<std::string>& csInt,
             std::unordered_set<std::string>& csFloat) {
    auto intCallee  = buildIntCallee();
    auto intCaller  = buildIntCaller();
    auto floatCallee = buildFloatCallee();
    auto floatCaller = buildFloatCaller();

    std::vector<Interval*> work;
    for (auto& iv : ivals) if (iv.end >= iv.start) work.push_back(&iv);
    std::sort(work.begin(), work.end(), [](Interval* a, Interval* b) {
        return a->start != b->start ? a->start < b->start : a->end < b->end;
    });

    std::vector<Interval*> activeInt, activeFlt;
    std::vector<std::string> freeIntCS = intCallee;
    std::vector<std::string> freeIntCALL = intCaller;
    std::vector<std::string> freeFltCS = floatCallee;
    std::vector<std::string> freeFltCALL = floatCaller;

    auto expire = [&](int pos) {
        auto sweep = [&](std::vector<Interval*>& act, std::vector<std::string>& poolCS,
                         std::vector<std::string>& poolCall) {
            std::sort(act.begin(), act.end(),
                      [](Interval* a, Interval* b) { return a->end < b->end; });
            while (!act.empty() && act.front()->end < pos) {
                Interval* iv = act.front();
                if (!iv->phys.empty()) {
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
                act.erase(act.begin());
            }
        };
        sweep(activeInt, freeIntCS, freeIntCALL);
        sweep(activeFlt, freeFltCS, freeFltCALL);
    };

    for (auto* iv : work) {
        expire(iv->start);
        bool isFloat = (iv->cls == lir::LRegClass::FPR32 || iv->cls == lir::LRegClass::FPR64);
        auto& csPool   = isFloat ? freeFltCS   : freeIntCS;
        auto& callPool = isFloat ? freeFltCALL : freeIntCALL;
        auto& act      = isFloat ? activeFlt   : activeInt;

        std::string pick;
        if (iv->crossesCall) {
            if (!csPool.empty()) { pick = csPool.back(); csPool.pop_back(); }
        } else {
            if (!callPool.empty()) { pick = callPool.back(); callPool.pop_back(); }
            else if (!csPool.empty()) { pick = csPool.back(); csPool.pop_back(); }
        }
        if (!pick.empty()) {
            iv->phys = pick;
            act.push_back(iv);
            if (isFloat) {
                if (pick.size() > 1 && std::atoi(pick.c_str() + 1) >= 8 &&
                    std::atoi(pick.c_str() + 1) <= 15)
                    csFloat.insert(pick);
            } else {
                if (pick.size() > 1 && std::atoi(pick.c_str() + 1) >= 19)
                    csInt.insert(pick);
            }
        }
    }
    (void)f;
}

void rewrite(lir::LFunction& f, std::vector<Interval>& ivals) {
    auto mapReg = [&](lir::LReg& r) {
        if (!r.isVirtual) return;
        if (r.id < 0 || r.id >= static_cast<int>(ivals.size())) return;
        auto& iv = ivals[r.id];
        if (!iv.phys.empty()) {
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

void RegAllocLinearScan::run(lir::LModule& module) const {
    for (auto& lf : module.funcs) {
        std::vector<Interval> ivals;
        Linear L = flatten(*lf);
        gatherIntervals(*lf, L, ivals);
        std::unordered_set<std::string> csInt, csFloat;
        runScan(*lf, ivals, csInt, csFloat);
        lf->spillSlotOffset.assign(lf->nextVReg, -1);
        lf->assignedPhysByVReg.assign(lf->nextVReg, std::string());
        for (auto& iv : ivals) {
            if (iv.end < iv.start) continue;
            if (!iv.phys.empty() && iv.vreg >= 0 && iv.vreg < lf->nextVReg) {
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
