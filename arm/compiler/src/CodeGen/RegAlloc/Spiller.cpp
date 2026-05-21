#include "CodeGen/RegAlloc/Spiller.h"

namespace sycc { namespace codegen {

int Spiller::assignSlot(lir::LFunction& func, int vreg) {
    if (vreg >= static_cast<int>(func.spillSlotOffset.size()))
        func.spillSlotOffset.resize(vreg + 1, -1);
    if (func.spillSlotOffset[vreg] < 0)
        func.spillSlotOffset[vreg] = -2; // mark for FrameLowering
    return func.spillSlotOffset[vreg];
}

lir::LReg Spiller::scratchReg(lir::LRegClass cls, int idx) const {
    lir::LReg r;
    r.isPhys = true;
    r.cls = cls;
    switch (cls) {
    case lir::LRegClass::GPR64: r.physName = idx ? "x17" : "x16"; break;
    case lir::LRegClass::GPR32: r.physName = idx ? "w17" : "w16"; break;
    case lir::LRegClass::FPR64: r.physName = idx ? "d17" : "d16"; break;
    case lir::LRegClass::FPR32: r.physName = idx ? "s17" : "s16"; break;
    }
    return r;
}

void Spiller::insertSpillCode(lir::LFunction& func, int vreg,
                              const std::vector<lir::LInst*>& /*linearOrder*/) const {
    int slot = (vreg >= 0 && vreg < static_cast<int>(func.spillSlotOffset.size()))
                   ? func.spillSlotOffset[vreg]
                   : -1;
    if (slot < 0) return;

    lir::LRegClass cls = (vreg < static_cast<int>(func.vregClass.size()))
                             ? func.vregClass[vreg]
                             : lir::LRegClass::GPR32;
    lir::LReg scratch = scratchReg(cls);

    for (auto& bb : func.blocks) {
        std::vector<lir::LInst> newInsts;
        for (auto& inst : bb->insts) {
            bool hasUse = false;
            bool hasDef = false;
            for (auto& u : inst.uses)
                if (u.kind == lir::LOperand::Reg && u.reg.isVirtual && u.reg.id == vreg)
                    hasUse = true;
            for (auto& d : inst.defs)
                if (d.isVirtual && d.id == vreg)
                    hasDef = true;

            // Reload before first use
            if (hasUse) {
                lir::LInst load;
                load.op = lir::LOp::LDR_imm;
                load.defs.push_back(scratch);
                lir::LOperand fp;
                fp.kind = lir::LOperand::Reg;
                fp.reg = func.physReg("x29", lir::LRegClass::GPR64);
                lir::LOperand off;
                off.kind = lir::LOperand::Imm;
                off.imm = slot;
                load.uses.push_back(fp);
                load.uses.push_back(off);
                newInsts.push_back(std::move(load));
            }

            // Patch instruction: replace spilled vreg with scratch
            lir::LInst patched = inst;
            for (auto& u : patched.uses)
                if (u.kind == lir::LOperand::Reg && u.reg.isVirtual && u.reg.id == vreg)
                    u.reg = scratch;
            for (auto& d : patched.defs)
                if (d.isVirtual && d.id == vreg)
                    d = scratch;
            newInsts.push_back(std::move(patched));

            // Spill after def
            if (hasDef) {
                lir::LInst store;
                store.op = lir::LOp::STR_imm;
                lir::LOperand val;
                val.kind = lir::LOperand::Reg;
                val.reg = scratch;
                lir::LOperand fp;
                fp.kind = lir::LOperand::Reg;
                fp.reg = func.physReg("x29", lir::LRegClass::GPR64);
                lir::LOperand off;
                off.kind = lir::LOperand::Imm;
                off.imm = slot;
                store.uses.push_back(val);
                store.uses.push_back(fp);
                store.uses.push_back(off);
                newInsts.push_back(std::move(store));
            }
        }
        bb->insts = std::move(newInsts);
    }
}

} } // namespace sycc::codegen
