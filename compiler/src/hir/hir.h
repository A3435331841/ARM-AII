#pragma once
#include "common.h"
#include <vector>
#include <memory>
#include <string>

namespace hir {

enum class Op {
    // Arithmetic
    Add, Sub, Mul, SDiv, SRem, SMul64RemConst, ShiftRemAdd, FAdd, FSub, FMul, FDiv,
    // Copy
    Copy,
    // Comparison
    IEq, INe, ILt, ILe, IGt, IGe,
    FEq, FNe, FLt, FLe, FGt, FGe,
    // Logical
    And, Or, Xor, Not,
    // Type conversion
    SIToFP, FPToSI,
    // Memory
    Alloca, Load, Store, GEP, MemZero, MemSet,
    // Global ref
    GlobalAddr,
    // Control flow
    Br, CondBr, Ret, Call,
    // Special SysY
    SysYCall,
    // Phi (for SSA transition)
    Phi,
    // Select
    Select,
};

struct Instr {
    Op op;
    int dest = -1;      // virtual register id, -1 = void
    std::vector<int> args;
    common::Type type;
    std::string label;  // for Br/CondBr targets
    int32_t imm = 0;    // for immediate operands
    float fImm = 0;
    std::string strVal; // string literal or global name
    std::string funcName; // for Call/SysYCall
    std::vector<common::Type> argTypes; // for ABI lowering of calls
    std::vector<std::string> phi_labels; // for Phi incoming predecessor labels
};

struct BasicBlock {
    std::string label;
    std::vector<Instr> instrs;
    std::string trueBranch, falseBranch; // for CondBr
};

struct Function {
    std::string name;
    common::Type retType;
    std::vector<common::Type> paramTypes;
    std::vector<int> paramRegs; // SSA virtual regs for params
    std::vector<BasicBlock> blocks;
    std::vector<std::pair<std::string, int>> allocas; // name → size
    std::vector<std::pair<std::string, common::Type>> globals; // referenced globals
};

struct Module {
    std::vector<Function> funcs;
    std::vector<std::string> stringLiterals; // .rodata strings
    std::vector<std::pair<std::string, common::Type>> globals; // all globals
    std::vector<std::pair<std::string, std::vector<int32_t>>> globalInits; // initialized globals
};

} // namespace hir
