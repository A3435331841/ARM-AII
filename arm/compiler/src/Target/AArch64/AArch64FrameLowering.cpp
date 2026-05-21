#include "Target/AArch64/AArch64FrameLowering.h"

#include <algorithm>

namespace sycc { namespace aarch64 {

void AArch64FrameLowering::emitPrologue(lir::LFunction& mf) const {
    if (mf.frameSize < 0) mf.frameSize = 0;
    if (mf.blocks.empty()) return;

    auto& entryInsts = mf.blocks.front()->insts;
    std::vector<lir::LInst> prologue;

    // STP x29, x30, [sp, #-offset]!   — save FP/LR
    {
        lir::LInst stp;
        stp.op = lir::LOp::STP;
        stp.comment = "; prologue: save fp/lr";
        lir::LOperand fp; fp.kind = lir::LOperand::Reg;
        fp.reg = mf.physReg("x29", lir::LRegClass::GPR64);
        stp.uses.push_back(fp);
        lir::LOperand lr; lr.kind = lir::LOperand::Reg;
        lr.reg = mf.physReg("x30", lir::LRegClass::GPR64);
        stp.uses.push_back(lr);
        lir::LOperand sp; sp.kind = lir::LOperand::Reg;
        sp.reg = mf.physReg("sp", lir::LRegClass::GPR64);
        stp.uses.push_back(sp);
        lir::LOperand off; off.kind = lir::LOperand::Imm;
        off.imm = -16;
        stp.uses.push_back(off);
        prologue.push_back(std::move(stp));
    }

    // MOV x29, sp  — set frame pointer
    {
        lir::LInst mov;
        mov.op = lir::LOp::MOV;
        mov.defs = {mf.physReg("x29", lir::LRegClass::GPR64)};
        lir::LOperand src; src.kind = lir::LOperand::Reg;
        src.reg = mf.physReg("sp", lir::LRegClass::GPR64);
        mov.uses.push_back(src);
        mov.comment = "; prologue: set fp";
        prologue.push_back(std::move(mov));
    }

    // Save callee-saved integer regs using STP pairs.
    // Pair consecutive registers: (x19,x20), (x21,x22), ...
    {
        size_t i = 0;
        int csOffset = 0;
        while (i + 1 < mf.calleeSavedInt.size()) {
            // STP reg[i], reg[i+1], [x29, #offset]
            lir::LInst stp;
            stp.op = lir::LOp::STP;
            stp.comment = "; prologue: save " + mf.calleeSavedInt[i] + "," + mf.calleeSavedInt[i+1];
            lir::LOperand r1; r1.kind = lir::LOperand::Reg;
            r1.reg = mf.physReg(mf.calleeSavedInt[i], lir::LRegClass::GPR64);
            stp.uses.push_back(r1);
            lir::LOperand r2; r2.kind = lir::LOperand::Reg;
            r2.reg = mf.physReg(mf.calleeSavedInt[i+1], lir::LRegClass::GPR64);
            stp.uses.push_back(r2);
            lir::LOperand base; base.kind = lir::LOperand::Reg;
            base.reg = mf.physReg("x29", lir::LRegClass::GPR64);
            stp.uses.push_back(base);
            lir::LOperand off; off.kind = lir::LOperand::Imm; off.imm = csOffset;
            stp.uses.push_back(off);
            prologue.push_back(std::move(stp));
            csOffset -= 16;
            i += 2;
        }
        // Handle odd register with STR
        if (i < mf.calleeSavedInt.size()) {
            lir::LInst str;
            str.op = lir::LOp::STR_imm;
            str.comment = "; prologue: save " + mf.calleeSavedInt[i];
            lir::LOperand val; val.kind = lir::LOperand::Reg;
            val.reg = mf.physReg(mf.calleeSavedInt[i], lir::LRegClass::GPR64);
            str.uses.push_back(val);
            lir::LOperand base; base.kind = lir::LOperand::Reg;
            base.reg = mf.physReg("x29", lir::LRegClass::GPR64);
            str.uses.push_back(base);
            lir::LOperand off; off.kind = lir::LOperand::Imm; off.imm = csOffset;
            str.uses.push_back(off);
            prologue.push_back(std::move(str));
        }
    }

    // Save callee-saved float regs using STP pairs.
    {
        size_t i = 0;
        int csOffset = -static_cast<int>(mf.calleeSavedInt.size() * 8);
        // Round to even boundary for STP alignment
        csOffset = (csOffset % 16 == 0) ? csOffset : (csOffset - 8);
        while (i + 1 < mf.calleeSavedFloat.size()) {
            lir::LInst stp;
            stp.op = lir::LOp::STP;
            stp.comment = "; prologue: save " + mf.calleeSavedFloat[i] + "," + mf.calleeSavedFloat[i+1];
            lir::LOperand r1; r1.kind = lir::LOperand::Reg;
            r1.reg = mf.physReg(mf.calleeSavedFloat[i], lir::LRegClass::FPR64);
            stp.uses.push_back(r1);
            lir::LOperand r2; r2.kind = lir::LOperand::Reg;
            r2.reg = mf.physReg(mf.calleeSavedFloat[i+1], lir::LRegClass::FPR64);
            stp.uses.push_back(r2);
            lir::LOperand base; base.kind = lir::LOperand::Reg;
            base.reg = mf.physReg("x29", lir::LRegClass::GPR64);
            stp.uses.push_back(base);
            lir::LOperand off; off.kind = lir::LOperand::Imm; off.imm = csOffset;
            stp.uses.push_back(off);
            prologue.push_back(std::move(stp));
            csOffset -= 16;
            i += 2;
        }
        if (i < mf.calleeSavedFloat.size()) {
            lir::LInst str;
            str.op = lir::LOp::STR_imm;
            str.comment = "; prologue: save " + mf.calleeSavedFloat[i];
            lir::LOperand val; val.kind = lir::LOperand::Reg;
            val.reg = mf.physReg(mf.calleeSavedFloat[i], lir::LRegClass::FPR32);
            str.uses.push_back(val);
            lir::LOperand base; base.kind = lir::LOperand::Reg;
            base.reg = mf.physReg("x29", lir::LRegClass::GPR64);
            str.uses.push_back(base);
            lir::LOperand off; off.kind = lir::LOperand::Imm; off.imm = csOffset;
            str.uses.push_back(off);
            prologue.push_back(std::move(str));
        }
    }

    // SUB sp, sp, #framesize  — allocate stack
    {
        lir::LInst sub;
        sub.op = lir::LOp::SUB_imm;
        sub.defs = {mf.physReg("sp", lir::LRegClass::GPR64)};
        lir::LOperand base; base.kind = lir::LOperand::Reg;
        base.reg = mf.physReg("sp", lir::LRegClass::GPR64);
        sub.uses.push_back(base);
        lir::LOperand off; off.kind = lir::LOperand::Imm;
        off.imm = mf.frameSize - 16;
        sub.uses.push_back(off);
        sub.comment = "; prologue: alloc stack";
        prologue.push_back(std::move(sub));
    }

    entryInsts.insert(entryInsts.begin(), prologue.begin(), prologue.end());
}

void AArch64FrameLowering::emitEpilogue(lir::LFunction& mf) const {
    if (mf.blocks.empty()) return;

    // Emit epilogue before each RET instruction in every block.
    auto buildEpilogue = [&](lir::LInst* retInst) -> std::vector<lir::LInst> {
        std::vector<lir::LInst> epilogue;

        // ADD sp, sp, #framesize  — deallocate stack
        {
            lir::LInst add;
            add.op = lir::LOp::ADD_imm;
            add.defs = {mf.physReg("sp", lir::LRegClass::GPR64)};
            lir::LOperand base; base.kind = lir::LOperand::Reg;
            base.reg = mf.physReg("sp", lir::LRegClass::GPR64);
            add.uses.push_back(base);
            lir::LOperand off; off.kind = lir::LOperand::Imm;
            off.imm = mf.frameSize - 16;
            add.uses.push_back(off);
            add.comment = "; epilogue: dealloc stack";
            epilogue.push_back(std::move(add));
        }

        // Restore callee-saved float regs using LDP pairs (reverse order)
        {
            size_t i = 0;
            int csOffset = -static_cast<int>(mf.calleeSavedInt.size() * 8);
            csOffset = (csOffset % 16 == 0) ? csOffset : (csOffset - 8);
            // Skip to the right offset for float regs
            int floatOffset = csOffset - static_cast<int>((mf.calleeSavedFloat.size() / 2) * 16);
            i = 0;
            while (i + 1 < mf.calleeSavedFloat.size()) {
                lir::LInst ldp;
                ldp.op = lir::LOp::LDP;
                ldp.defs = {mf.physReg(mf.calleeSavedFloat[i], lir::LRegClass::FPR64),
                            mf.physReg(mf.calleeSavedFloat[i+1], lir::LRegClass::FPR64)};
                lir::LOperand base; base.kind = lir::LOperand::Reg;
                base.reg = mf.physReg("x29", lir::LRegClass::GPR64);
                ldp.uses.push_back(base);
                auto cIt = mf.calleeSavedSlot.find(mf.calleeSavedFloat[i]);
                int off = (cIt != mf.calleeSavedSlot.end()) ? cIt->second : 0;
                lir::LOperand imm; imm.kind = lir::LOperand::Imm; imm.imm = off;
                ldp.uses.push_back(imm);
                ldp.comment = "; epilogue: restore " + mf.calleeSavedFloat[i] + "," + mf.calleeSavedFloat[i+1];
                epilogue.push_back(std::move(ldp));
                i += 2;
            }
            if (i < mf.calleeSavedFloat.size()) {
                lir::LInst ldr;
                ldr.op = lir::LOp::LDR_imm;
                ldr.defs = {mf.physReg(mf.calleeSavedFloat[i], lir::LRegClass::FPR32)};
                lir::LOperand base; base.kind = lir::LOperand::Reg;
                base.reg = mf.physReg("x29", lir::LRegClass::GPR64);
                ldr.uses.push_back(base);
                auto cIt = mf.calleeSavedSlot.find(mf.calleeSavedFloat[i]);
                int off = (cIt != mf.calleeSavedSlot.end()) ? cIt->second : 0;
                lir::LOperand imm; imm.kind = lir::LOperand::Imm; imm.imm = off;
                ldr.uses.push_back(imm);
                ldr.comment = "; epilogue: restore " + mf.calleeSavedFloat[i];
                epilogue.push_back(std::move(ldr));
            }
        }

        // Restore callee-saved integer regs using LDP pairs (reverse order)
        {
            size_t i = 0;
            while (i + 1 < mf.calleeSavedInt.size()) {
                lir::LInst ldp;
                ldp.op = lir::LOp::LDP;
                ldp.defs = {mf.physReg(mf.calleeSavedInt[i], lir::LRegClass::GPR64),
                            mf.physReg(mf.calleeSavedInt[i+1], lir::LRegClass::GPR64)};
                lir::LOperand base; base.kind = lir::LOperand::Reg;
                base.reg = mf.physReg("x29", lir::LRegClass::GPR64);
                ldp.uses.push_back(base);
                auto cIt = mf.calleeSavedSlot.find(mf.calleeSavedInt[i]);
                int off = (cIt != mf.calleeSavedSlot.end()) ? cIt->second : 0;
                lir::LOperand imm; imm.kind = lir::LOperand::Imm; imm.imm = off;
                ldp.uses.push_back(imm);
                ldp.comment = "; epilogue: restore " + mf.calleeSavedInt[i] + "," + mf.calleeSavedInt[i+1];
                epilogue.push_back(std::move(ldp));
                i += 2;
            }
            if (i < mf.calleeSavedInt.size()) {
                lir::LInst ldr;
                ldr.op = lir::LOp::LDR_imm;
                ldr.defs = {mf.physReg(mf.calleeSavedInt[i], lir::LRegClass::GPR64)};
                lir::LOperand base; base.kind = lir::LOperand::Reg;
                base.reg = mf.physReg("x29", lir::LRegClass::GPR64);
                ldr.uses.push_back(base);
                auto cIt = mf.calleeSavedSlot.find(mf.calleeSavedInt[i]);
                int off = (cIt != mf.calleeSavedSlot.end()) ? cIt->second : 0;
                lir::LOperand imm; imm.kind = lir::LOperand::Imm; imm.imm = off;
                ldr.uses.push_back(imm);
                ldr.comment = "; epilogue: restore " + mf.calleeSavedInt[i];
                epilogue.push_back(std::move(ldr));
            }
        }

        // MOV sp, x29  — restore stack pointer from frame pointer
        {
            lir::LInst mov;
            mov.op = lir::LOp::MOV;
            mov.defs = {mf.physReg("sp", lir::LRegClass::GPR64)};
            lir::LOperand src; src.kind = lir::LOperand::Reg;
            src.reg = mf.physReg("x29", lir::LRegClass::GPR64);
            mov.uses.push_back(src);
            mov.comment = "; epilogue: restore sp";
            epilogue.push_back(std::move(mov));
        }

        // LDP x29, x30, [sp], #16  — restore FP/LR
        {
            lir::LInst ldp;
            ldp.op = lir::LOp::LDP;
            ldp.defs = {mf.physReg("x29", lir::LRegClass::GPR64),
                        mf.physReg("x30", lir::LRegClass::GPR64)};
            lir::LOperand sp; sp.kind = lir::LOperand::Reg;
            sp.reg = mf.physReg("sp", lir::LRegClass::GPR64);
            ldp.uses.push_back(sp);
            lir::LOperand off; off.kind = lir::LOperand::Imm;
            off.imm = 16;
            ldp.uses.push_back(off);
            ldp.comment = "; epilogue: restore fp/lr";
            epilogue.push_back(std::move(ldp));
        }

        (void)retInst;
        return epilogue;
    };

    for (auto& bb : mf.blocks) {
        for (size_t i = 0; i < bb->insts.size(); i++) {
            if (bb->insts[i].op == lir::LOp::RET) {
                auto epilogue = buildEpilogue(&bb->insts[i]);
                bb->insts.insert(bb->insts.begin() + i, epilogue.begin(), epilogue.end());
                i += epilogue.size();
            }
        }
    }
}

void AArch64FrameLowering::determineCalleeSaves(lir::LFunction& mf) const {
    auto has = [](const std::vector<std::string>& regs, const std::string& reg) {
        return std::find(regs.begin(), regs.end(), reg) != regs.end();
    };

    for (const auto& phys : mf.assignedPhysByVReg) {
        if (phys.empty()) continue;
        if (phys.size() >= 2 && phys[0] == 'x') {
            if (phys >= "x19" && phys <= "x28" && !has(mf.calleeSavedInt, phys)) {
                mf.calleeSavedInt.push_back(phys);
            }
        } else if (phys.size() >= 2 && phys[0] == 's') {
            if (phys >= "s8" && phys <= "s15" && !has(mf.calleeSavedFloat, phys)) {
                mf.calleeSavedFloat.push_back(phys);
            }
        }
    }
}

void AArch64FrameLowering::assignFrameObjectOffsets(lir::LFunction& mf) const {
    int offset = (mf.outgoingArgsArea + 15) & ~15;
    for (const auto& [_, stackOffset] : mf.allocaSlotOffset) {
        offset = std::max(offset, stackOffset + 8);
    }
    for (int spill : mf.spillSlotOffset) {
        if (spill >= 0) offset = std::max(offset, spill + 8);
    }
    offset = (offset + 15) & ~15;
    mf.frameSize = std::max(mf.frameSize, offset + 16);
}

void AArch64FrameLowering::run(lir::LModule& module, mir::Module& mirModule) const {
    for (auto& lf : module.funcs) {
        if (!lf->srcF) continue;
        lf->calleeSavedSlot.clear();
        lf->allocaSlotOffset.clear();
        int offset = (lf->outgoingArgsArea + 15) & ~15;
        for (auto& bb : lf->srcF->blocks()) {
            for (auto* i = bb->first(); i; i = i->next()) {
                auto* ai = dynamic_cast<mir::AllocaInst*>(i);
                if (!ai) continue;
                int sz = static_cast<int>(ai->allocatedType()->sizeBytes());
                if (sz < 4) sz = 4;
                int align = ai->allocatedType()->isPtr() ? 8 : 4;
                offset = (offset + align - 1) & ~(align - 1);
                lf->allocaSlotOffset[ai] = offset;
                offset += sz;
            }
        }
        for (size_t i = 0; i < lf->spillSlotOffset.size(); i++) {
            if (lf->spillSlotOffset[i] != -2) continue;
            lir::LRegClass cls = i < lf->vregClass.size() ? lf->vregClass[i] : lir::LRegClass::GPR32;
            int sz = (cls == lir::LRegClass::GPR64 || cls == lir::LRegClass::FPR64) ? 8 : 4;
            int align = sz;
            offset = (offset + align - 1) & ~(align - 1);
            lf->spillSlotOffset[i] = offset;
            offset += sz;
        }

        determineCalleeSaves(*lf);
        for (auto& r : lf->calleeSavedInt) {
            offset = (offset + 7) & ~7;
            lf->calleeSavedSlot[r] = offset;
            offset += 8;
        }
        for (auto& r : lf->calleeSavedFloat) {
            offset = (offset + 7) & ~7;
            lf->calleeSavedSlot[r] = offset;
            offset += 8;
        }

        int total = offset;
        total = (total + 15) & ~15;
        lf->frameSize = total + 16;
        assignFrameObjectOffsets(*lf);

        if (!lf->blocks.empty()) {
            std::vector<lir::LInst> prefix;
            for (auto& kv : lf->valueReg) {
                auto* ai = dynamic_cast<mir::AllocaInst*>(kv.first);
                if (!ai) continue;
                auto it = lf->allocaSlotOffset.find(ai);
                if (it == lf->allocaSlotOffset.end()) continue;
                lir::LReg dst = kv.second;
                if (dst.isVirtual && dst.id >= 0 && dst.id < static_cast<int>(lf->assignedPhysByVReg.size())
                    && !lf->assignedPhysByVReg[dst.id].empty()) {
                    dst.isVirtual = false;
                    dst.isPhys = true;
                    dst.physName = lf->assignedPhysByVReg[dst.id];
                }
                lir::LInst ins;
                ins.op = lir::LOp::ADD_imm;
                ins.defs = {dst};
                lir::LOperand sp;
                sp.kind = lir::LOperand::Reg;
                sp.reg = lf->physReg("sp", lir::LRegClass::GPR64);
                lir::LOperand off;
                off.kind = lir::LOperand::Imm;
                off.imm = it->second;
                ins.uses.push_back(sp);
                ins.uses.push_back(off);
                prefix.push_back(std::move(ins));
            }
            auto& entryInsts = lf->blocks.front()->insts;
            entryInsts.insert(entryInsts.begin(), prefix.begin(), prefix.end());
        }

        emitPrologue(*lf);
        emitEpilogue(*lf);
    }
    (void)mirModule;
}

} } // namespace sycc::aarch64
