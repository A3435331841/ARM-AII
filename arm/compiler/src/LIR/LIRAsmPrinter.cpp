#include "LIR/LIRAsmPrinter.h"
#include "MIR/MIR.h"
#include <cstdio>
#include <cstring>

namespace sycc { namespace lir {

std::string LIRAsmPrinter::regStr(const LReg& r) {
    if (r.isPhys) return r.physName;
    // Virtual reg fallback: emit class-specific placeholder.
    char buf[32];
    const char* p = "vw";
    switch (r.cls) {
        case LRegClass::GPR32: p = "w9"; break;
        case LRegClass::GPR64: p = "x9"; break;
        case LRegClass::FPR32: p = "s9"; break;
        case LRegClass::FPR64: p = "d9"; break;
    }
    std::snprintf(buf, sizeof(buf), "%s", p);
    return buf;
}
std::string LIRAsmPrinter::opStr(const LOperand& o) {
    switch (o.kind) {
        case LOperand::Reg: return regStr(o.reg);
        case LOperand::Imm: { char b[32]; std::snprintf(b, sizeof(b), "#%lld", (long long)o.imm); return b; }
        case LOperand::Label: return o.sym;
        case LOperand::Shift: { char b[32]; std::snprintf(b, sizeof(b), "%s #%d", o.shiftOp.c_str(), o.shiftAmount); return b; }
        case LOperand::CondCode: return o.cond;
        case LOperand::SymbolLo: return ":lo12:" + o.sym;
        case LOperand::SymbolHi: return o.sym;
    }
    return "?";
}

void LIRAsmPrinter::emit() {
    fprintf(out_, "// sycc LIR path — AArch64\n.arch armv8-a\n");
    for (auto* g : m_.globals) emitGlobal(*g);
    fprintf(out_, "\n.text\n.align 2\n");
    for (auto& f : m_.funcs) emitFunction(*f);
}

void LIRAsmPrinter::emitGlobal(mir::GlobalVariable& g) {
    if (g.isSymbolOnly()) return;
    bool isArr = g.valueType()->isArray();
    long long total = isArr ? g.valueType()->arrayLen() : 1;
    bool isFloat = isArr ? g.valueType()->elem()->isF32() : g.valueType()->isF32();

    if (g.isStringLiteral()) {
        fprintf(out_, "\n.section .rodata\n%s:\n  .asciz \"", g.name().c_str());
        for (char c : g.stringLit()) {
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
    if (!g.hasNonZeroInit()) {
        fprintf(out_, "\n.bss\n.align 2\n.globl %s\n%s:\n  .zero %lld\n",
                g.name().c_str(), g.name().c_str(), total * 4);
        return;
    }
    fprintf(out_, "\n.data\n.align 2\n.globl %s\n%s:\n", g.name().c_str(), g.name().c_str());
    if (isFloat) {
        for (long long i = 0; i < total; i++) {
            float v = i < (long long)g.floatInit().size() ? g.floatInit()[i] : 0.0f;
            uint32_t b; std::memcpy(&b, &v, 4);
            fprintf(out_, "  .word 0x%08x\n", b);
        }
    } else {
        for (long long i = 0; i < total; i++) {
            int v = i < (long long)g.intInit().size() ? g.intInit()[i] : 0;
            fprintf(out_, "  .word %d\n", v);
        }
    }
}

void LIRAsmPrinter::emitFunction(LFunction& f) {
    fprintf(out_, ".globl %s\n%s:\n", f.name.c_str(), f.name.c_str());
    int fs = f.frameSize > 0 ? f.frameSize : 16;
    fprintf(out_, "  sub sp, sp, #%d\n", fs);
    fprintf(out_, "  stp x29, x30, [sp, #%d]\n", fs - 16);
    fprintf(out_, "  add x29, sp, #%d\n", fs - 16);
    auto emitSaveRestore = [&](const std::string& reg, int off, bool isStore) {
        std::string r = reg;
        if (r[0] == 'w') r[0] = 'x';
        else if (r[0] == 's') r[0] = 'd';
        if (off >= 0 && off <= 32760) {
            fprintf(out_, "  %s %s, [sp, #%d]\n", isStore ? "str" : "ldr", r.c_str(), off);
        } else {
            fprintf(out_, "  mov w12, #%d\n", off);
            fprintf(out_, "  add x12, sp, w12, sxtw\n");
            fprintf(out_, "  %s %s, [x12]\n", isStore ? "str" : "ldr", r.c_str());
        }
    };
    for (auto& r : f.calleeSavedInt) emitSaveRestore(r, f.calleeSavedSlot[r], true);
    for (auto& r : f.calleeSavedFloat) emitSaveRestore(r, f.calleeSavedSlot[r], true);
    for (auto& bb : f.blocks) {
        fprintf(out_, "%s:\n", bb->label.c_str());
        for (auto& i : bb->insts) emitInst(f, i);
    }
    std::string epilogue = ".L" + f.name + "_epilogue";
    fprintf(out_, "%s:\n", epilogue.c_str());
    for (auto it = f.calleeSavedFloat.rbegin(); it != f.calleeSavedFloat.rend(); ++it) {
        emitSaveRestore(*it, f.calleeSavedSlot[*it], false);
    }
    for (auto it = f.calleeSavedInt.rbegin(); it != f.calleeSavedInt.rend(); ++it) {
        emitSaveRestore(*it, f.calleeSavedSlot[*it], false);
    }
    fprintf(out_, "  ldp x29, x30, [sp, #%d]\n", fs - 16);
    fprintf(out_, "  add sp, sp, #%d\n", fs);
    fprintf(out_, "  ret\n");
}

void LIRAsmPrinter::emitInst(LFunction& f, LInst& i) {
    auto isSpilled = [&](const LReg& r) {
        return r.isVirtual && r.id >= 0 && r.id < (int)f.spillSlotOffset.size()
               && f.spillSlotOffset[r.id] >= 0;
    };
    auto emitSpillLoad = [&](const LReg& r, int off) {
        if (off >= 0 && off <= 32760) {
            fprintf(out_, "  ldr %s, [sp, #%d]\n", regStr(r).c_str(), off);
        } else {
            fprintf(out_, "  mov w12, #%d\n", off);
            fprintf(out_, "  add x12, sp, w12, sxtw\n");
            fprintf(out_, "  ldr %s, [x12]\n", regStr(r).c_str());
        }
    };
    auto emitSpillStore = [&](const LReg& r, int off) {
        if (off >= 0 && off <= 32760) {
            fprintf(out_, "  str %s, [sp, #%d]\n", regStr(r).c_str(), off);
        } else {
            fprintf(out_, "  mov w12, #%d\n", off);
            fprintf(out_, "  add x12, sp, w12, sxtw\n");
            fprintf(out_, "  str %s, [x12]\n", regStr(r).c_str());
        }
    };
    auto makePhys = [](const char* nm, LRegClass cls) {
        LReg r;
        r.isPhys = true;
        r.physName = nm;
        r.cls = cls;
        return r;
    };

    LInst inst = i;
    std::unordered_map<int, LReg> scratch;
    int g32 = 0, g64 = 0, f32 = 0, f64 = 0;
    auto allocScratch = [&](const LReg& r) -> LReg {
        auto it = scratch.find(r.id);
        if (it != scratch.end()) return it->second;
        static const char* gpr32Pool[] = {"w9", "w10", "w11"};
        static const char* gpr64Pool[] = {"x9", "x10", "x11"};
        static const char* fpr32Pool[] = {"s9", "s10", "s11"};
        static const char* fpr64Pool[] = {"d9", "d10", "d11"};
        LReg phys;
        switch (r.cls) {
            case LRegClass::GPR32: phys = makePhys(gpr32Pool[g32 < 3 ? g32++ : 2], r.cls); break;
            case LRegClass::GPR64: phys = makePhys(gpr64Pool[g64 < 3 ? g64++ : 2], r.cls); break;
            case LRegClass::FPR32: phys = makePhys(fpr32Pool[f32 < 3 ? f32++ : 2], r.cls); break;
            case LRegClass::FPR64: phys = makePhys(fpr64Pool[f64 < 3 ? f64++ : 2], r.cls); break;
        }
        scratch[r.id] = phys;
        return phys;
    };

    for (auto& u : inst.uses) {
        if (u.kind != LOperand::Reg || !isSpilled(u.reg)) continue;
        LReg phys = allocScratch(u.reg);
        emitSpillLoad(phys, f.spillSlotOffset[u.reg.id]);
        u.reg = phys;
    }
    for (auto& d : inst.defs) {
        if (!isSpilled(d)) continue;
        d = allocScratch(d);
    }

    switch (inst.op) {
        case LOp::MOV: fprintf(out_, "  mov %s, %s\n", regStr(inst.defs[0]).c_str(), opStr(inst.uses[0]).c_str()); break;
        case LOp::MOVZ: fprintf(out_, "  movz %s, %s, %s\n", regStr(inst.defs[0]).c_str(), opStr(inst.uses[0]).c_str(), opStr(inst.uses[1]).c_str()); break;
        case LOp::MOVK: fprintf(out_, "  movk %s, %s, %s\n", regStr(inst.defs[0]).c_str(), opStr(inst.uses[0]).c_str(), opStr(inst.uses[1]).c_str()); break;
        case LOp::ADD: fprintf(out_, "  add %s, %s, %s\n", regStr(inst.defs[0]).c_str(), opStr(inst.uses[0]).c_str(), opStr(inst.uses[1]).c_str()); break;
        case LOp::SUB: fprintf(out_, "  sub %s, %s, %s\n", regStr(inst.defs[0]).c_str(), opStr(inst.uses[0]).c_str(), opStr(inst.uses[1]).c_str()); break;
        case LOp::MUL: fprintf(out_, "  mul %s, %s, %s\n", regStr(inst.defs[0]).c_str(), opStr(inst.uses[0]).c_str(), opStr(inst.uses[1]).c_str()); break;
        case LOp::SDIV: fprintf(out_, "  sdiv %s, %s, %s\n", regStr(inst.defs[0]).c_str(), opStr(inst.uses[0]).c_str(), opStr(inst.uses[1]).c_str()); break;
        case LOp::MADD: fprintf(out_, "  madd %s, %s, %s, %s\n", regStr(inst.defs[0]).c_str(), opStr(inst.uses[0]).c_str(), opStr(inst.uses[1]).c_str(), opStr(inst.uses[2]).c_str()); break;
        case LOp::MSUB: fprintf(out_, "  msub %s, %s, %s, %s\n", regStr(inst.defs[0]).c_str(), opStr(inst.uses[0]).c_str(), opStr(inst.uses[1]).c_str(), opStr(inst.uses[2]).c_str()); break;
        case LOp::AND: fprintf(out_, "  and %s, %s, %s\n", regStr(inst.defs[0]).c_str(), opStr(inst.uses[0]).c_str(), opStr(inst.uses[1]).c_str()); break;
        case LOp::ORR: fprintf(out_, "  orr %s, %s, %s\n", regStr(inst.defs[0]).c_str(), opStr(inst.uses[0]).c_str(), opStr(inst.uses[1]).c_str()); break;
        case LOp::EOR: fprintf(out_, "  eor %s, %s, %s\n", regStr(inst.defs[0]).c_str(), opStr(inst.uses[0]).c_str(), opStr(inst.uses[1]).c_str()); break;
        case LOp::LSL: fprintf(out_, "  lsl %s, %s, %s\n", regStr(inst.defs[0]).c_str(), opStr(inst.uses[0]).c_str(), opStr(inst.uses[1]).c_str()); break;
        case LOp::LSR: fprintf(out_, "  lsr %s, %s, %s\n", regStr(inst.defs[0]).c_str(), opStr(inst.uses[0]).c_str(), opStr(inst.uses[1]).c_str()); break;
        case LOp::ASR: fprintf(out_, "  asr %s, %s, %s\n", regStr(inst.defs[0]).c_str(), opStr(inst.uses[0]).c_str(), opStr(inst.uses[1]).c_str()); break;
        case LOp::ADD_shifted: fprintf(out_, "  add %s, %s, %s, %s\n", regStr(inst.defs[0]).c_str(), opStr(inst.uses[0]).c_str(), opStr(inst.uses[1]).c_str(), opStr(inst.uses[2]).c_str()); break;
        case LOp::ADD_imm: fprintf(out_, "  add %s, %s, %s\n", regStr(inst.defs[0]).c_str(), opStr(inst.uses[0]).c_str(), opStr(inst.uses[1]).c_str()); break;
        case LOp::CMP: fprintf(out_, "  cmp %s, %s\n", opStr(inst.uses[0]).c_str(), opStr(inst.uses[1]).c_str()); break;
        case LOp::CMP_imm: fprintf(out_, "  cmp %s, %s\n", opStr(inst.uses[0]).c_str(), opStr(inst.uses[1]).c_str()); break;
        case LOp::CSEL: fprintf(out_, "  csel %s, %s, %s, %s\n", regStr(inst.defs[0]).c_str(), opStr(inst.uses[0]).c_str(), opStr(inst.uses[1]).c_str(), opStr(inst.uses[2]).c_str()); break;
        case LOp::CSET: fprintf(out_, "  cset %s, %s\n", regStr(inst.defs[0]).c_str(), opStr(inst.uses[0]).c_str()); break;
        case LOp::FMOV: fprintf(out_, "  fmov %s, %s\n", regStr(inst.defs[0]).c_str(), opStr(inst.uses[0]).c_str()); break;
        case LOp::FADD: fprintf(out_, "  fadd %s, %s, %s\n", regStr(inst.defs[0]).c_str(), opStr(inst.uses[0]).c_str(), opStr(inst.uses[1]).c_str()); break;
        case LOp::FSUB: fprintf(out_, "  fsub %s, %s, %s\n", regStr(inst.defs[0]).c_str(), opStr(inst.uses[0]).c_str(), opStr(inst.uses[1]).c_str()); break;
        case LOp::FMUL: fprintf(out_, "  fmul %s, %s, %s\n", regStr(inst.defs[0]).c_str(), opStr(inst.uses[0]).c_str(), opStr(inst.uses[1]).c_str()); break;
        case LOp::FDIV: fprintf(out_, "  fdiv %s, %s, %s\n", regStr(inst.defs[0]).c_str(), opStr(inst.uses[0]).c_str(), opStr(inst.uses[1]).c_str()); break;
        case LOp::FNEG: fprintf(out_, "  fneg %s, %s\n", regStr(inst.defs[0]).c_str(), opStr(inst.uses[0]).c_str()); break;
        case LOp::FCMP: fprintf(out_, "  fcmp %s, %s\n", opStr(inst.uses[0]).c_str(), opStr(inst.uses[1]).c_str()); break;
        case LOp::SCVTF: fprintf(out_, "  scvtf %s, %s\n", regStr(inst.defs[0]).c_str(), opStr(inst.uses[0]).c_str()); break;
        case LOp::FCVTZS: fprintf(out_, "  fcvtzs %s, %s\n", regStr(inst.defs[0]).c_str(), opStr(inst.uses[0]).c_str()); break;
        case LOp::LDR_imm: fprintf(out_, "  ldr %s, [%s, %s]\n", regStr(inst.defs[0]).c_str(), opStr(inst.uses[0]).c_str(), opStr(inst.uses[1]).c_str()); break;
        case LOp::STR_imm: fprintf(out_, "  str %s, [%s, %s]\n", opStr(inst.uses[0]).c_str(), opStr(inst.uses[1]).c_str(), opStr(inst.uses[2]).c_str()); break;
        case LOp::LDR_reg: fprintf(out_, "  ldr %s, [%s, %s]\n", regStr(inst.defs[0]).c_str(), opStr(inst.uses[0]).c_str(), opStr(inst.uses[1]).c_str()); break;
        case LOp::STR_reg: fprintf(out_, "  str %s, [%s, %s]\n", opStr(inst.uses[0]).c_str(), opStr(inst.uses[1]).c_str(), opStr(inst.uses[2]).c_str()); break;
        case LOp::B: fprintf(out_, "  b %s\n", opStr(inst.uses[0]).c_str()); break;
        case LOp::BCOND: fprintf(out_, "  b.%s %s\n", opStr(inst.uses[0]).c_str(), opStr(inst.uses[1]).c_str()); break;
        case LOp::CBZ: fprintf(out_, "  cbz %s, %s\n", opStr(inst.uses[0]).c_str(), opStr(inst.uses[1]).c_str()); break;
        case LOp::CBNZ: fprintf(out_, "  cbnz %s, %s\n", opStr(inst.uses[0]).c_str(), opStr(inst.uses[1]).c_str()); break;
        case LOp::BL: fprintf(out_, "  bl %s\n", opStr(inst.uses[0]).c_str()); break;
        case LOp::RET: fprintf(out_, "  b .L%s_epilogue\n", f.name.c_str()); break;
        case LOp::ADRP: fprintf(out_, "  adrp %s, %s\n", regStr(inst.defs[0]).c_str(), opStr(inst.uses[0]).c_str()); break;
        case LOp::ADD_adrp_lo12: fprintf(out_, "  add %s, %s, %s\n", regStr(inst.defs[0]).c_str(), opStr(inst.uses[0]).c_str(), opStr(inst.uses[1]).c_str()); break;
        case LOp::SXTW: fprintf(out_, "  sxtw %s, %s\n", regStr(inst.defs[0]).c_str(), opStr(inst.uses[0]).c_str()); break;
        case LOp::UXTW: fprintf(out_, "  uxtw %s, %s\n", regStr(inst.defs[0]).c_str(), opStr(inst.uses[0]).c_str()); break;
        case LOp::SUB_imm: fprintf(out_, "  sub %s, %s, %s\n", regStr(inst.defs[0]).c_str(), opStr(inst.uses[0]).c_str(), opStr(inst.uses[1]).c_str()); break;
        case LOp::LDP: {
            if (inst.defs.size() >= 2 && inst.uses.size() >= 2)
                fprintf(out_, "  ldp %s, %s, [%s], %s\n", regStr(inst.defs[0]).c_str(), regStr(inst.defs[1]).c_str(), opStr(inst.uses[0]).c_str(), opStr(inst.uses[1]).c_str());
            break;
        }
        case LOp::STP: {
            if (inst.uses.size() >= 4)
                fprintf(out_, "  stp %s, %s, [%s, %s]\n", opStr(inst.uses[0]).c_str(), opStr(inst.uses[1]).c_str(), opStr(inst.uses[2]).c_str(), opStr(inst.uses[3]).c_str());
            else if (inst.uses.size() >= 3)
                fprintf(out_, "  stp %s, %s, [%s]\n", opStr(inst.uses[0]).c_str(), opStr(inst.uses[1]).c_str(), opStr(inst.uses[2]).c_str());
            break;
        }
        case LOp::LDRB_imm: fprintf(out_, "  ldrb %s, [%s, %s]\n", regStr(inst.defs[0]).c_str(), opStr(inst.uses[0]).c_str(), opStr(inst.uses[1]).c_str()); break;
        case LOp::STRB_imm: fprintf(out_, "  strb %s, [%s, %s]\n", opStr(inst.uses[0]).c_str(), opStr(inst.uses[1]).c_str(), opStr(inst.uses[2]).c_str()); break;
        // NEON vector instructions — use v0-v31 for vector regs
        case LOp::ADDV: case LOp::SUBV: case LOp::MULV:
        case LOp::FADDV: case LOp::FMULV: {
            auto vecReg = [](const LReg& r) -> std::string {
                if (r.isPhys) return r.physName;
                // Map virtual reg to vector register name
                char buf[16]; snprintf(buf, sizeof(buf), "v%d", r.id % 32);
                return std::string(buf);
            };
            const char* opName = "?";
            switch (inst.op) {
                case LOp::ADDV: opName = "add"; break;
                case LOp::SUBV: opName = "sub"; break;
                case LOp::MULV: opName = "mul"; break;
                case LOp::FADDV: opName = "fadd"; break;
                case LOp::FMULV: opName = "fmul"; break;
                default: break;
            }
            fprintf(out_, "  %s %s.4s, %s.4s, %s.4s\n", opName,
                    vecReg(inst.defs[0]).c_str(), vecReg(inst.uses[0].reg).c_str(), vecReg(inst.uses[1].reg).c_str());
            break;
        }
        case LOp::LD1: {
            auto vecReg = [](const LReg& r) -> std::string {
                if (r.isPhys) return r.physName;
                char buf[16]; snprintf(buf, sizeof(buf), "v%d", r.id % 32);
                return std::string(buf);
            };
            fprintf(out_, "  ld1 {%s.4s}, [%s]\n", vecReg(inst.defs[0]).c_str(), opStr(inst.uses[0]).c_str());
            break;
        }
        case LOp::ST1: {
            auto vecReg = [](const LReg& r) -> std::string {
                if (r.isPhys) return r.physName;
                char buf[16]; snprintf(buf, sizeof(buf), "v%d", r.id % 32);
                return std::string(buf);
            };
            fprintf(out_, "  st1 {%s.4s}, [%s]\n", vecReg(inst.uses[0].reg).c_str(), opStr(inst.uses[1]).c_str());
            break;
        }
        case LOp::DUP: {
            auto vecReg = [](const LReg& r) -> std::string {
                if (r.isPhys) return r.physName;
                char buf[16]; snprintf(buf, sizeof(buf), "v%d", r.id % 32);
                return std::string(buf);
            };
            fprintf(out_, "  dup %s.4s, %s\n", vecReg(inst.defs[0]).c_str(), opStr(inst.uses[0]).c_str());
            break;
        }
        case LOp::EXTRACT: {
            auto vecReg = [](const LReg& r) -> std::string {
                if (r.isPhys) return r.physName;
                char buf[16]; snprintf(buf, sizeof(buf), "v%d", r.id % 32);
                return std::string(buf);
            };
            fprintf(out_, "  umov %s, %s.s[%s]\n", regStr(inst.defs[0]).c_str(), vecReg(inst.uses[0].reg).c_str(), opStr(inst.uses[1]).c_str());
            break;
        }
        case LOp::PSEUDO_COPY: {
            auto& d = inst.defs[0];
            auto& s = inst.uses[0];
            const char* mn = (d.cls == LRegClass::FPR32 || d.cls == LRegClass::FPR64) ? "fmov" : "mov";
            fprintf(out_, "  %s %s, %s\n", mn, regStr(d).c_str(), opStr(s).c_str());
            break;
        }
        default: break;
    }

    for (auto& d : i.defs) {
        if (!isSpilled(d)) continue;
        emitSpillStore(scratch[d.id], f.spillSlotOffset[d.id]);
    }
}

} }
