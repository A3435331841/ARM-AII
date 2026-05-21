#include "LIR/MachinePrinter.h"
#include <cstring>

namespace sycc { namespace lir {

const char* lopName(LOp o) {
    switch (o) {
#define C(X) case LOp::X: return #X;
        C(MOV) C(MOVZ) C(MOVK) C(MVN)
        C(ADD) C(SUB) C(MUL) C(SDIV) C(MADD) C(MSUB) C(AND) C(ORR) C(EOR)
        C(LSL) C(LSR) C(ASR)
        C(ADD_imm) C(SUB_imm) C(ADD_shifted) C(SUB_shifted)
        C(CMP) C(CMP_imm) C(CSEL) C(CSET)
        C(FMOV) C(FADD) C(FSUB) C(FMUL) C(FDIV) C(FNEG) C(FCMP) C(FCVTZS) C(SCVTF)
        C(LDR_imm) C(STR_imm) C(LDR_reg) C(STR_reg) C(LDRB_imm) C(STRB_imm)
        C(LDP) C(STP)
        C(B) C(BCOND) C(CBZ) C(CBNZ) C(BL) C(RET)
        C(ADRP) C(ADD_adrp_lo12)
        C(PSEUDO_LABEL) C(PSEUDO_CALL_BEGIN) C(PSEUDO_CALL_END) C(PSEUDO_COPY)
        C(SXTW) C(UXTW)
        C(ADDV) C(SUBV) C(MULV) C(FADDV) C(FMULV)
        C(LD1) C(ST1) C(DUP) C(EXTRACT)
#undef C
    }
    return "?";
}

static std::string regStr(const LReg& r) {
    if (r.isPhys) return r.physName;
    if (r.isVirtual) {
        std::string p;
        switch (r.cls) {
            case LRegClass::GPR32: p = "vw"; break;
            case LRegClass::GPR64: p = "vx"; break;
            case LRegClass::FPR32: p = "vs"; break;
            case LRegClass::FPR64: p = "vd"; break;
        }
        return p + std::to_string(r.id);
    }
    return "?";
}
static std::string opStr(const LOperand& o) {
    switch (o.kind) {
        case LOperand::Reg: return regStr(o.reg);
        case LOperand::Imm: return "#" + std::to_string(o.imm);
        case LOperand::Label: return o.sym;
        case LOperand::Shift: return o.shiftOp + " #" + std::to_string(o.shiftAmount);
        case LOperand::CondCode: return o.cond;
        case LOperand::SymbolLo: return ":lo12:" + o.sym;
        case LOperand::SymbolHi: return o.sym;
    }
    return "?";
}

void printLIR(LModule& m, FILE* out) {
    fputs("; --- LIR ---\n", out);
    for (auto& f : m.funcs) {
        fprintf(out, "func %s:\n", f->name.c_str());
        for (auto& bb : f->blocks) {
            fprintf(out, "%s:\n", bb->label.c_str());
            for (auto& i : bb->insts) {
                fputs("  ", out);
                for (size_t k = 0; k < i.defs.size(); k++) {
                    if (k) fputs(",", out);
                    fputs(regStr(i.defs[k]).c_str(), out);
                }
                if (!i.defs.empty()) fputs(" = ", out);
                fprintf(out, "%s", lopName(i.op));
                for (auto& u : i.uses) {
                    fputs(" ", out);
                    fputs(opStr(u).c_str(), out);
                }
                fputc('\n', out);
            }
        }
    }
}

} }
