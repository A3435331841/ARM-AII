#pragma once

#include "Common/Types.h"
#include <string>

namespace sycc { namespace lir {

enum class LRegClass : u8 { GPR32, GPR64, FPR32, FPR64 };

struct LReg {
    bool isVirtual = false;
    bool isPhys = false;
    int id = 0;
    std::string physName;
    LRegClass cls = LRegClass::GPR32;
};

enum class LOp : u16 {
    MOV, MOVZ, MOVK, MVN,
    ADD, SUB, MUL, SDIV, MADD, MSUB, AND, ORR, EOR,
    LSL, LSR, ASR,
    ADD_imm, SUB_imm,
    ADD_shifted, SUB_shifted,
    CMP, CMP_imm,
    CSEL, CSET,
    FMOV, FADD, FSUB, FMUL, FDIV, FNEG, FCMP, FCVTZS, SCVTF,
    LDR_imm, STR_imm, LDR_reg, STR_reg, LDRB_imm, STRB_imm,
    LDP, STP,
    B, BCOND, CBZ, CBNZ, BL, RET,
    ADRP, ADD_adrp_lo12,
    PSEUDO_LABEL, PSEUDO_CALL_BEGIN, PSEUDO_CALL_END, PSEUDO_COPY,
    SXTW, UXTW,
    // NEON vector instructions
    ADDV, SUBV, MULV, FADDV, FMULV,
    LD1, ST1, DUP, EXTRACT,
};

const char* lopName(LOp o);

struct LOperand {
    enum Kind { Reg, Imm, Label, Shift, CondCode, SymbolLo, SymbolHi } kind = Imm;
    LReg reg;
    i64 imm = 0;
    std::string sym;
    std::string cond;
    int shiftAmount = 0;
    std::string shiftOp;
};

} } // namespace sycc::lir
