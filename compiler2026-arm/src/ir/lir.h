#pragma once
#include <string>
#include <vector>
#include <cstdint>
#include <variant>
#include "ir/layer_kind.h"

// ============================================================
// Level 6: LIR Dialect — AArch64 MachineInstr
// ============================================================

namespace arm {

inline constexpr ir::LayerKind kLayer = ir::LayerKind::LIR;

// ARM 操作数
struct Reg { int id; bool isFloat; };
struct Imm { int64_t val; };
struct Mem { int base; int offset; };
using Operand = std::variant<Reg, Imm, Mem>;

enum class ArmOp {
    // 整型
    ADD, SUB, MUL, SDIV, MSUB, MADD, MNEG,
    AND, ORR, EOR, MVN, LSL, ASR, LSR,
    CMP, CSEL, CSET,
    MOV, MOVK, ADRP, ADD_IMM,
    // 浮点
    FADD, FSUB, FMUL, FDIV, FMADD, FMSUB,
    FCVTZS, SCVTF, FMOV, FCMP,
    // NEON
    ADD_V, SUB_V, MUL_V, FDIV_V, FMLA_V,
    DUP_V, MOVI_V, SMIN_V, SMAX_V,
    LD1R_V, ADDV,
    // 访存
    LDR, STR, LDP, STP, LDRSW,
    // 分支
    B, BL, RET, CBZ, CBNZ,
    // 伪指令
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
    std::vector<std::string> globalZeros;
    std::vector<std::pair<std::string, int>> globalZerosSized;
    std::vector<std::pair<std::string, std::vector<int32_t>>> globalData;
    std::vector<std::string> rodata;
};

} // namespace arm
