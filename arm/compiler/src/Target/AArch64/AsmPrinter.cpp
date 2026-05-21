#include "Target/AArch64/AArch64AsmPrinter.h"
#include "Analysis/Liveness.h"
#include "PassManager/AnalysisManager.h"
#include "Common/Debug.h"
#include <cstring>
#include <cstdlib>
#include <algorithm>

namespace sycc { namespace aarch64 {

void AsmPrinter::emit() {
    emitModulePrelude();
    for (auto& g : m_.globals()) emitGlobal(*g);
    fprintf(out_, "\n.text\n.align 2\n");
    for (auto& f : m_.functions()) {
        if (!f->isDeclaration()) emitFunction(*f);
    }
}

void AsmPrinter::emitModulePrelude() {
    fprintf(out_, "// sycc v3 — AArch64\n.arch armv8-a\n");
}

void AsmPrinter::emitGlobal(mir::GlobalVariable& gv) {
    if (gv.isSymbolOnly()) return;
    auto* vty = gv.valueType();
    i64 total = 1;
    bool isArr = vty->isArray();
    if (isArr) total = vty->arrayLen();
    bool isFloat = isArr ? vty->elem()->isF32() : vty->isF32();

    if (gv.isStringLiteral()) {
        fprintf(out_, "\n.section .rodata\n%s:\n", gv.name().c_str());
        fprintf(out_, "  .asciz \"");
        for (char c : gv.stringLit()) {
            if (c == '\\') fputs("\\\\", out_);
            else if (c == '"') fputs("\\\"", out_);
            else if (c == '\n') fputs("\\n", out_);
            else if (c == '\t') fputs("\\t", out_);
            else if (c < 32 || c > 126) fprintf(out_, "\\%03o", c & 0xff);
            else fputc(c, out_);
        }
        fputs("\"\n", out_);
        return;
    }

    if (!gv.hasNonZeroInit()) {
        fprintf(out_, "\n.bss\n.align 2\n.globl %s\n%s:\n", gv.name().c_str(), gv.name().c_str());
        fprintf(out_, "  .zero %lld\n", (long long)(total * 4));
        return;
    }
    fprintf(out_, "\n.data\n.align 2\n.globl %s\n%s:\n", gv.name().c_str(), gv.name().c_str());
    if (isFloat) {
        for (i64 i = 0; i < total; i++) {
            f32 v = i < (i64)gv.floatInit().size() ? gv.floatInit()[i] : 0.0f;
            u32 b; std::memcpy(&b, &v, 4);
            fprintf(out_, "  .word 0x%08x\n", b);
        }
    } else {
        for (i64 i = 0; i < total; i++) {
            i32 v = i < (i64)gv.intInit().size() ? gv.intInit()[i] : 0;
            fprintf(out_, "  .word %d\n", v);
        }
    }
}

std::string AsmPrinter::labelOf(mir::BasicBlock* bb) {
    auto it = label_.find(bb);
    if (it != label_.end()) return it->second;
    char buf[64]; std::snprintf(buf, sizeof(buf), ".L%s_%d", curF_->name().c_str(), blkCounter_++);
    label_[bb] = buf;
    return buf;
}

void AsmPrinter::computeReachable(mir::Function& f) {
    reachable_.clear();
    if (!f.entry()) return;
    std::vector<mir::BasicBlock*> stk = {f.entry()};
    reachable_.insert(f.entry());
    while (!stk.empty()) {
        auto* x = stk.back(); stk.pop_back();
        for (auto* s : x->successors()) if (reachable_.insert(s).second) stk.push_back(s);
    }
}

void AsmPrinter::allocateSlots(mir::Function& f) {
    slot_.clear();
    // outgoing args area: max Call stack bytes across BBs.
    int maxStackArgs = 0;
    for (auto& bb : f.blocks()) {
        if (!reachable_.count(bb.get())) continue;
        for (auto* i = bb->first(); i; i = i->next()) {
            if (auto* c = dynamic_cast<mir::CallInst*>(i)) {
                int nI = 0, nF = 0, sb = 0;
                for (unsigned k = 0; k < c->numArgs(); k++) {
                    auto* a = c->arg(k);
                    if (a->type()->isF32()) { if (nF < 8) nF++; else sb += 8; }
                    else { if (nI < 8) nI++; else sb += 8; }
                }
                if (sb > maxStackArgs) maxStackArgs = sb;
            }
        }
    }
    outgoingArea_ = (maxStackArgs + 15) & ~15;
    int offset = outgoingArea_;
    // Alloca regions
    for (auto& bb : f.blocks()) {
        if (!reachable_.count(bb.get())) continue;
        for (auto* i = bb->first(); i; i = i->next()) {
            if (auto* a = dynamic_cast<mir::AllocaInst*>(i)) {
                i64 sz = a->allocatedType()->sizeBytes();
                if (sz < 4) sz = 4;
                int align = a->allocatedType()->isPtr() ? 8 : 4;
                offset = (offset + align - 1) & ~(align - 1);
                slot_[a] = offset;
                offset += (int)sz;
            }
        }
    }
    // SSA result slots (except allocas)
    for (auto& bb : f.blocks()) {
        if (!reachable_.count(bb.get())) continue;
        for (auto* i = bb->first(); i; i = i->next()) {
            if (dynamic_cast<mir::AllocaInst*>(i)) continue;
            if (!i->hasResult()) continue;
            bool isVectorValue =
                i->op() == mir::Op::VLoad || i->op() == mir::Op::VAdd
                || i->op() == mir::Op::VSub || i->op() == mir::Op::VMul
                || i->op() == mir::Op::VFAdd || i->op() == mir::Op::VFMul
                || i->op() == mir::Op::VDup;
            int sz = isVectorValue ? 16 : (i->type()->isPtr() ? 8 : 4);
            int align = isVectorValue ? 16 : sz;
            offset = (offset + align - 1) & ~(align - 1);
            slot_[i] = offset;
            offset += sz;
        }
    }
    // Argument slots (prologue spills into them)
    for (auto& arg : f.args()) {
        int sz = arg->type()->isPtr() ? 8 : 4;
        int align = sz;
        offset = (offset + align - 1) & ~(align - 1);
        slot_[arg.get()] = offset;
        offset += sz;
    }
    reservedBeforeCS_ = offset;
    offset = (offset + 15) & ~15;
    frameSize_ = offset + 16;   // +16 for FP/LR
}

// Global linear-scan register allocator.
//
// Uses LiveAnalysis for proper loop-aware liveness. Picks from:
//   Int callee-saved (w19..w27)  -- preferred for cross-call intervals
//   Int caller-saved  (w13..w15) -- used only for non-cross-call
//   Float callee-saved (s8, s12..s15 = low halves of d8..d15)
//   Float caller-saved (s16..s21)
//
// Phi-related values are allowed to live in regs (v4); at branch time we
// resolve them via stack slots as before (the slot_ table still holds a
// slot for each SSA value, so resolvePhis can always go through memory).
void AsmPrinter::tryAllocateRegs(mir::Function& f) {
    reg_.clear();
    calleeSavedIntUsed_.clear();
    calleeSavedFloatUsed_.clear();
    csSlot_.clear();

    // Global linear-scan regalloc is on by default in v4; disable via SYCC_NO_REGALLOC.
    bool enable = getenv("SYCC_NO_REGALLOC") == nullptr;

    if (!am_ || !enable) {
        int csOff = reservedBeforeCS_;
        int total = (csOff + 15) & ~15;
        frameSize_ = total + 16;
        return;
    }
    auto* LI = am_->getFunctionResult<mir::LivenessAnalysis>(f);
    if (!LI) {
        int csOff = reservedBeforeCS_;
        int total = (csOff + 15) & ~15;
        frameSize_ = total + 16;
        return;
    }

    struct Iv { mir::Value* v; int start, end; bool crossesCall; bool isFloat; };
    std::vector<Iv> work;
    for (auto& [v, iv] : LI->interval) {
        if (iv.end < iv.start) continue;
        Iv x; x.v = v; x.start = iv.start; x.end = iv.end;
        x.crossesCall = iv.crossesCall;
        x.isFloat = v->type()->isF32();
        // Skip pointer values (not profitable to keep arr base in callee-saved;
        // they're mostly short-lived GEP results). We still allocate them to avoid
        // unnecessary spills.
        work.push_back(x);
    }
    // Skip Allocas (they're not SSA scalars; their "pointer" is computed from sp+slot).
    work.erase(std::remove_if(work.begin(), work.end(),
               [](const Iv& x) { return dynamic_cast<mir::AllocaInst*>(x.v) != nullptr; }),
               work.end());

    std::sort(work.begin(), work.end(), [](const Iv& a, const Iv& b) {
        if (a.start != b.start) return a.start < b.start;
        return a.end < b.end;
    });

    std::vector<std::string> freeIntCS  = {"w19","w20","w21","w22","w23","w24","w25","w26","w27"};
    std::vector<std::string> freeIntCALL = {"w13","w14","w15"};
    std::vector<std::string> freeFltCS  = {"s8","s12","s13","s14","s15"};
    std::vector<std::string> freeFltCALL = {"s16","s17","s18","s19","s20","s21"};
    // Note: s12..s15 are actually low halves of d12..d15 which are CALLER-saved
    // per AAPCS64 (only d8..d15 are callee-saved, specifically BOTTOM halves
    // aren't ABI-constrained individually, but d8..d15 low halves are part of
    // callee-saved d regs). We treat s8..s15 as callee-saved for safety.
    // Actually AAPCS64: D8..D15 (lower 64 bits) are callee-saved; their low
    // 32 bits (S8..S15) must also be preserved when we save D8..D15.

    struct Active { std::string reg; int end; bool isFloat; };
    std::vector<Active> act;
    std::unordered_set<std::string> usedIntCS, usedFltCS;

    auto expire = [&](int pos) {
        std::sort(act.begin(), act.end(), [](const Active& a, const Active& b) {
            return a.end < b.end;
        });
        while (!act.empty() && act.front().end < pos) {
            Active e = act.front(); act.erase(act.begin());
            int n = std::atoi(e.reg.c_str() + 1);
            bool isCS;
            if (e.isFloat) isCS = (n >= 8 && n <= 15);
            else           isCS = (n >= 19 && n <= 27);
            if (e.isFloat) { if (isCS) freeFltCS.push_back(e.reg); else freeFltCALL.push_back(e.reg); }
            else           { if (isCS) freeIntCS.push_back(e.reg); else freeIntCALL.push_back(e.reg); }
        }
    };

    for (auto& iv : work) {
        expire(iv.start);
        std::string pick;
        std::vector<std::string>* primary; std::vector<std::string>* secondary;
        if (iv.isFloat) {
            if (iv.crossesCall) { primary = &freeFltCS; secondary = nullptr; }
            else                 { primary = &freeFltCALL; secondary = &freeFltCS; }
        } else {
            if (iv.crossesCall) { primary = &freeIntCS; secondary = nullptr; }
            else                 { primary = &freeIntCALL; secondary = &freeIntCS; }
        }
        if (primary && !primary->empty()) { pick = primary->back(); primary->pop_back(); }
        else if (secondary && !secondary->empty()) { pick = secondary->back(); secondary->pop_back(); }
        if (pick.empty()) continue;  // spill — keep in slot
        reg_[iv.v] = pick;
        act.push_back({pick, iv.end, iv.isFloat});
        int n = std::atoi(pick.c_str() + 1);
        if (iv.isFloat) { if (n >= 8 && n <= 15) usedFltCS.insert(pick); }
        else            { if (n >= 19 && n <= 27) usedIntCS.insert(pick); }
    }
    for (auto& r : usedIntCS)   calleeSavedIntUsed_.push_back(r);
    for (auto& r : usedFltCS)   calleeSavedFloatUsed_.push_back(r);
    int csOff = reservedBeforeCS_;
    auto reserveSlot = [&](const std::string& r) {
        csOff = (csOff + 7) & ~7;
        csSlot_[r] = csOff;
        csOff += 8;
    };
    for (auto& r : calleeSavedIntUsed_)   reserveSlot(r);
    for (auto& r : calleeSavedFloatUsed_) reserveSlot(r);
    int total = (csOff + 15) & ~15;
    frameSize_ = total + 16;
}

} } // namespace
