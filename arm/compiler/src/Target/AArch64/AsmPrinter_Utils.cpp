#include "Target/AArch64/AArch64AsmPrinter.h"
#include <cstring>
#include <cstdlib>

namespace sycc { namespace aarch64 {

void AsmPrinter::materializeI32(i32 val, const char* dstW) {
    u32 u = (u32)val;
    u16 lo = u & 0xFFFF, hi = (u >> 16) & 0xFFFF;
    if (u == 0) { fprintf(out_, "  mov %s, wzr\n", dstW); return; }
    if (hi == 0) { fprintf(out_, "  mov %s, #%u\n", dstW, lo); return; }
    if (lo == 0) { fprintf(out_, "  movz %s, #%u, lsl #16\n", dstW, hi); return; }
    fprintf(out_, "  movz %s, #%u\n", dstW, lo);
    fprintf(out_, "  movk %s, #%u, lsl #16\n", dstW, hi);
}
void AsmPrinter::materializeF32(f32 v, const char* dstS) {
    u32 b; std::memcpy(&b, &v, 4);
    if (b == 0) {
        fprintf(out_, "  fmov %s, wzr\n", dstS);
        return;
    }
    fprintf(out_, "  movz w11, #%u\n", b & 0xFFFF);
    if (b >> 16) fprintf(out_, "  movk w11, #%u, lsl #16\n", (b >> 16) & 0xFFFF);
    fprintf(out_, "  fmov %s, w11\n", dstS);
}
void AsmPrinter::loadGlobalAddr(const std::string& name, const char* dstX) {
    fprintf(out_, "  adrp %s, %s\n", dstX, name.c_str());
    fprintf(out_, "  add %s, %s, :lo12:%s\n", dstX, dstX, name.c_str());
}

void AsmPrinter::emitLoadSlot(const char* reg, int off) {
    // Scaled imm12 limits:
    //   w/s: byte imm12<<2 → max 16380
    //   x/d: imm12<<3 → max 32760
    int maxOff = (reg[0] == 'x' || reg[0] == 'd') ? 32760 : 16380;
    if (off >= 0 && off <= maxOff) {
        fprintf(out_, "  ldr %s, [sp, #%d]\n", reg, off);
    } else {
        materializeI32(off, "w12");
        fprintf(out_, "  add x12, sp, w12, sxtw\n");
        fprintf(out_, "  ldr %s, [x12]\n", reg);
    }
}
void AsmPrinter::emitStoreSlot(const char* reg, int off) {
    int maxOff = (reg[0] == 'x' || reg[0] == 'd') ? 32760 : 16380;
    if (off >= 0 && off <= maxOff) {
        fprintf(out_, "  str %s, [sp, #%d]\n", reg, off);
    } else {
        materializeI32(off, "w12");
        fprintf(out_, "  add x12, sp, w12, sxtw\n");
        fprintf(out_, "  str %s, [x12]\n", reg);
    }
}

void AsmPrinter::loadInto(mir::Value* v, const char* reg) {
    // Alloca → compute sp + slot.
    if (auto* a = dynamic_cast<mir::AllocaInst*>(v)) {
        const char* x = reg;
        char tmp[8];
        if (reg[0] != 'x') { std::snprintf(tmp, sizeof(tmp), "x%s", reg + 1); x = tmp; }
        int off = slot_[a];
        if (off >= 0 && off < 4096) fprintf(out_, "  add %s, sp, #%d\n", x, off);
        else {
            materializeI32(off, "w12");
            fprintf(out_, "  add %s, sp, w12, sxtw\n", x);
        }
        return;
    }
    // Reg-allocated SSA value?
    auto rit = reg_.find(v);
    if (rit != reg_.end()) {
        const std::string& src = rit->second;
        if (src == reg) return;
        if (reg[0] == 's') fprintf(out_, "  fmov %s, %s\n", reg, src.c_str());
        else if (reg[0] == 'x') {
            std::string s = src; if (!s.empty() && s[0] == 'w') s[0] = 'x';
            fprintf(out_, "  mov %s, %s\n", reg, s.c_str());
        } else {
            std::string s = src; if (!s.empty() && s[0] == 'x') s[0] = 'w';
            fprintf(out_, "  mov %s, %s\n", reg, s.c_str());
        }
        return;
    }
    if (auto* ci = dynamic_cast<mir::ConstInt*>(v)) {
        if (reg[0] == 's') materializeF32((f32)ci->value(), reg);
        else {
            const char* tgt = reg; char tmp[8];
            if (reg[0] == 'x') { std::snprintf(tmp, sizeof(tmp), "w%s", reg + 1); tgt = tmp; }
            materializeI32(ci->value(), tgt);
        }
        return;
    }
    if (auto* cf = dynamic_cast<mir::ConstFloat*>(v)) { materializeF32(cf->value(), reg); return; }
    if (auto* gv = dynamic_cast<mir::GlobalVariable*>(v)) {
        const char* x = reg; char tmp[8];
        if (reg[0] == 'w') { std::snprintf(tmp, sizeof(tmp), "x%s", reg + 1); x = tmp; }
        else if (reg[0] == 's') x = "x11";
        loadGlobalAddr(gv->name(), x);
        return;
    }
    if (dynamic_cast<mir::UndefValue*>(v)) {
        if (reg[0] == 's') fprintf(out_, "  fmov %s, wzr\n", reg);
        else fprintf(out_, "  mov %s, #0\n", reg);
        return;
    }
    // Argument or SSA instruction: from slot.
    auto sit = slot_.find(v);
    if (sit == slot_.end()) {
        // Argument with no slot (shouldn't happen as allocateSlots reserves for all args).
        if (auto* arg = dynamic_cast<mir::Argument*>(v)) {
            unsigned idx = arg->index();
            if (arg->type()->isF32()) fprintf(out_, "  fmov %s, s%u\n", reg, idx);
            else if (arg->type()->isPtr()) fprintf(out_, "  mov %s, x%u\n", reg, idx);
            else fprintf(out_, "  mov %s, w%u\n", reg, idx);
            return;
        }
        fprintf(stderr, "asm: no slot for value (op=%s)\n",
                dynamic_cast<mir::Instruction*>(v) ? mir::opName(dynamic_cast<mir::Instruction*>(v)->op()) : "?");
        std::exit(1);
    }
    emitLoadSlot(reg, sit->second);
}

void AsmPrinter::storeFrom(mir::Value* v, const char* reg) {
    auto rit = reg_.find(v);
    if (rit != reg_.end()) {
        const std::string& dst = rit->second;
        if (dst == reg) return;
        if (reg[0] == 's') fprintf(out_, "  fmov %s, %s\n", dst.c_str(), reg);
        else if (reg[0] == 'x' || dst[0] == 'x') {
            std::string d = dst; if (!d.empty() && d[0] == 'w') d[0] = 'x';
            std::string s = reg; if (!s.empty() && s[0] == 'w') s[0] = 'x';
            fprintf(out_, "  mov %s, %s\n", d.c_str(), s.c_str());
        } else {
            std::string d = dst; if (!d.empty() && d[0] == 'x') d[0] = 'w';
            fprintf(out_, "  mov %s, %s\n", d.c_str(), reg);
        }
        return;
    }
    auto sit = slot_.find(v);
    if (sit == slot_.end()) return;
    emitStoreSlot(reg, sit->second);
}

} }
