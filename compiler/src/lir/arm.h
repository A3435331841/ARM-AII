#pragma once
#include <string>
#include <vector>
#include <variant>
#include <cstdint>

namespace arm {

// ARM operand types
struct Reg { int id; bool isFloat; };
struct Imm { int64_t val; };
struct Mem { int base; int offset; };

using Operand = std::variant<Reg, Imm, Mem>;

enum class ArmOp {
    // Integer
    ADD, SUB, MUL, SDIV, MSUB, MADD, MNEG,
    AND, ORR, EOR, MVN, LSL, ASR, LSR,
    CMP, CSEL, CSET,
    MOV, MOVK, ADRP, ADD_IMM,
    // Float
    FADD, FSUB, FMUL, FDIV, FMADD, FMSUB,
    FCVTZS, SCVTF, FMOV, FCMP,
    // NEON (4x i32/f32)
    ADD_V, SUB_V, MUL_V, FDIV_V, FMLA_V,
    DUP_V, MOVI_V, SMIN_V, SMAX_V,
    LD1R_V, ADDV,
    // Load/Store
    LDR, STR, LDP, STP, LDRSW,
    // Branch
    B, BL, RET, CBZ, CBNZ,
    // Pseudo
    LABEL,
};

struct ArmInstr {
    ArmOp op;
    int dest;
    std::vector<int> srcs;
    int64_t imm = 0;
    std::string label;
    std::string globalName;
    bool isFloat = false;
};

struct ArmBlock {
    std::string label;
    std::vector<ArmInstr> instrs;
};

struct ArmFunc {
    std::string name;
    std::vector<ArmBlock> blocks;
    int stackSize = 0;
    int savedRegs = 0;
};

struct ArmModule {
    std::vector<ArmFunc> funcs;
    std::vector<std::string> globalZeros; // .bss globals
    std::vector<std::pair<std::string, int>> globalZerosSized; // .bss with sizes
    std::vector<std::pair<std::string, std::vector<int32_t>>> globalData; // .data
    std::vector<std::string> rodata; // .rodata strings
};

std::string toString(ArmOp op);
int regId(int id, bool isFloat);
int floatRegId(int id);

} // namespace arm
