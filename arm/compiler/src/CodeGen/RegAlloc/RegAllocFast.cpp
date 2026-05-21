#include "CodeGen/RegAlloc/RegAllocFast.h"
#include "Target/AArch64/AArch64RegisterInfo.h"

#include <algorithm>
#include <cstdlib>
#include <unordered_map>
#include <unordered_set>
#include <vector>

namespace sycc { namespace codegen {

namespace {

// Simple free-list per register class. For O0, we use a small working set
// and spill everything that doesn't fit with LRU eviction.
struct RegPool {
    std::vector<std::string> free;
    std::vector<std::string> callerSaved;
    std::vector<std::string> calleeSaved;

    void init(const std::vector<std::string>& cs, const std::vector<std::string>& caller) {
        calleeSaved = cs;
        callerSaved = caller;
        free = cs;
        free.insert(free.end(), caller.begin(), caller.end());
    }

    bool empty() const { return free.empty(); }
    std::string take() { auto r = free.back(); free.pop_back(); return r; }
    void release(const std::string& r) { free.push_back(r); }
};

struct FastInterval {
    int vreg;
    int lastUse = -1; // for LRU eviction
    std::string phys;
    bool spilled = false;
};

void runFast(lir::LFunction& f,
             std::unordered_set<std::string>& csInt,
             std::unordered_set<std::string>& csFloat) {
    aarch64::AArch64RegisterInfo ri;

    RegPool intPool, floatPool;
    {
        auto cs = ri.intCalleeSaved();
        auto caller = ri.intCallerSaved();
        for (auto& r : cs) r[0] = 'w';
        for (auto& r : caller) r[0] = 'w';
        intPool.init(cs, caller);
    }
    {
        auto cs = ri.floatCalleeSaved();
        auto caller = ri.floatCallerSaved();
        floatPool.init(cs, caller);
    }

    // Linearize instructions
    std::vector<lir::LInst*> linear;
    for (auto& bb : f.blocks)
        for (auto& i : bb->insts)
            linear.push_back(&i);

    std::vector<FastInterval> intervals(f.nextVReg);
    for (int i = 0; i < f.nextVReg; i++) {
        intervals[i].vreg = i;
    }

    // Build intervals: track lastUse per vreg
    std::unordered_map<int, int> vregToIdx; // active intervals
    std::vector<int> lruOrder; // vregs in LRU order (front = LRU)

    auto lruTouch = [&](int vreg) {
        auto it = std::find(lruOrder.begin(), lruOrder.end(), vreg);
        if (it != lruOrder.end()) lruOrder.erase(it);
        lruOrder.push_back(vreg);
    };

    auto lruEvict = [&](bool isFloat) -> int {
        for (size_t i = 0; i < lruOrder.size(); i++) {
            int vreg = lruOrder[i];
            auto& iv = intervals[vreg];
            if (iv.spilled) continue;
            bool ivFloat = (f.vregClass[vreg] == lir::LRegClass::FPR32 ||
                            f.vregClass[vreg] == lir::LRegClass::FPR64);
            if (ivFloat == isFloat) {
                iv.spilled = true;
                if (isFloat) floatPool.release(iv.phys);
                else intPool.release(iv.phys);
                std::string phys = iv.phys;
                iv.phys.clear();
                lruOrder.erase(lruOrder.begin() + i);
                // Assign spill slot
                if (vreg >= static_cast<int>(f.spillSlotOffset.size()))
                    f.spillSlotOffset.resize(vreg + 1, -1);
                f.spillSlotOffset[vreg] = -2;
                return vreg;
            }
        }
        return -1;
    };

    for (int pos = 0; pos < static_cast<int>(linear.size()); pos++) {
        auto* ins = linear[pos];

        // Process uses first (need registers before def can overwrite)
        for (auto& u : ins->uses) {
            if (u.kind != lir::LOperand::Reg || !u.reg.isVirtual) continue;
            int vreg = u.reg.id;
            auto& iv = intervals[vreg];
            iv.lastUse = pos;
            if (iv.phys.empty() && !iv.spilled) {
                // Need to bring this vreg into a register
                bool isFloat = (f.vregClass[vreg] == lir::LRegClass::FPR32 ||
                                f.vregClass[vreg] == lir::LRegClass::FPR64);
                RegPool& pool = isFloat ? floatPool : intPool;
                if (!pool.empty()) {
                    iv.phys = pool.take();
                    lruOrder.push_back(vreg);
                    if (isFloat) {
                        if (iv.phys.size() > 1 && std::atoi(iv.phys.c_str() + 1) >= 8 &&
                            std::atoi(iv.phys.c_str() + 1) <= 15)
                            csFloat.insert(iv.phys);
                    } else {
                        if (iv.phys.size() > 1 && std::atoi(iv.phys.c_str() + 1) >= 19)
                            csInt.insert(iv.phys);
                    }
                } else {
                    lruEvict(isFloat);
                    if (!pool.empty()) {
                        iv.phys = pool.take();
                        lruOrder.push_back(vreg);
                    } else {
                        iv.spilled = true;
                        if (vreg >= static_cast<int>(f.spillSlotOffset.size()))
                            f.spillSlotOffset.resize(vreg + 1, -1);
                        f.spillSlotOffset[vreg] = -2;
                    }
                }
            }
            if (!iv.spilled) lruTouch(vreg);
        }

        // Process defs
        for (auto& d : ins->defs) {
            if (!d.isVirtual) continue;
            int vreg = d.id;
            auto& iv = intervals[vreg];
            iv.lastUse = pos;
            if (iv.phys.empty() && !iv.spilled) {
                bool isFloat = (f.vregClass[vreg] == lir::LRegClass::FPR32 ||
                                f.vregClass[vreg] == lir::LRegClass::FPR64);
                RegPool& pool = isFloat ? floatPool : intPool;
                if (!pool.empty()) {
                    iv.phys = pool.take();
                    lruOrder.push_back(vreg);
                    if (isFloat) {
                        if (iv.phys.size() > 1 && std::atoi(iv.phys.c_str() + 1) >= 8 &&
                            std::atoi(iv.phys.c_str() + 1) <= 15)
                            csFloat.insert(iv.phys);
                    } else {
                        if (iv.phys.size() > 1 && std::atoi(iv.phys.c_str() + 1) >= 19)
                            csInt.insert(iv.phys);
                    }
                } else {
                    lruEvict(isFloat);
                    if (!pool.empty()) {
                        iv.phys = pool.take();
                        lruOrder.push_back(vreg);
                    } else {
                        iv.spilled = true;
                        if (vreg >= static_cast<int>(f.spillSlotOffset.size()))
                            f.spillSlotOffset.resize(vreg + 1, -1);
                        f.spillSlotOffset[vreg] = -2;
                    }
                }
            }
            if (!iv.spilled) lruTouch(vreg);
        }
    }

    // Rewrite
    for (auto& bb : f.blocks) {
        for (auto& i : bb->insts) {
            auto rewriteReg = [&](lir::LReg& r) {
                if (!r.isVirtual) return;
                if (r.id < 0 || r.id >= static_cast<int>(intervals.size())) return;
                auto& iv = intervals[r.id];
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
            for (auto& d : i.defs) rewriteReg(d);
            for (auto& u : i.uses)
                if (u.kind == lir::LOperand::Reg) rewriteReg(u.reg);
        }
    }

    f.assignedPhysByVReg.assign(f.nextVReg, std::string());
    for (auto& iv : intervals) {
        if (!iv.phys.empty() && !iv.spilled && iv.vreg >= 0 && iv.vreg < f.nextVReg) {
            std::string phys = iv.phys;
            auto cls = (iv.vreg < static_cast<int>(f.vregClass.size()))
                           ? f.vregClass[iv.vreg] : lir::LRegClass::GPR32;
            if (cls == lir::LRegClass::GPR64 && !phys.empty() && phys[0] == 'w') phys[0] = 'x';
            if (cls == lir::LRegClass::GPR32 && !phys.empty() && phys[0] == 'x') phys[0] = 'w';
            if (cls == lir::LRegClass::FPR32 && !phys.empty() && phys[0] == 'd') phys[0] = 's';
            f.assignedPhysByVReg[iv.vreg] = phys;
        }
    }
}

} // namespace

void RegAllocFast::run(lir::LModule& module) const {
    for (auto& lf : module.funcs) {
        lf->spillSlotOffset.assign(lf->nextVReg, -1);
        std::unordered_set<std::string> csInt, csFloat;
        runFast(*lf, csInt, csFloat);
        for (auto& r : csInt) lf->calleeSavedInt.push_back(r);
        for (auto& r : csFloat) lf->calleeSavedFloat.push_back(r);
    }
}

} } // namespace sycc::codegen
