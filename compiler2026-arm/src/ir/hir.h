#pragma once
#include "ir/common.h"
#include <string>
#include <vector>
#include <cstdint>
#include <unordered_map>

// ============================================================
// Level 2: HIR Dialect — 结构化控制流 + SSA
// ============================================================

namespace hir {

enum class Op {
    // 算术
    Add, Sub, Mul, SDiv, SRem, SMul64RemConst, ShiftRemAdd,
    FAdd, FSub, FMul, FDiv,
    // 拷贝
    Copy,
    // 比较
    IEq, INe, ILt, ILe, IGt, IGe,
    FEq, FNe, FLt, FLe, FGt, FGe,
    // 逻辑
    And, Or, Xor, Not,
    // 类型转换
    SIToFP, FPToSI,
    // 内存
    Alloca, Load, Store, GEP, MemZero, MemSet, MemCopy,
    // 全局引用
    GlobalAddr,
    // 控制流
    Br, CondBr, Ret, Call,
    // SysY 特定
    SysYCall,
    // SSA
    Phi, Select,
};

struct Instr {
    Op op;
    int dest = -1;
    std::vector<int> args;
    common::Type type;
    std::string label;
    int32_t imm = 0;
    float fImm = 0;
    std::string strVal;
    std::string funcName;
    std::vector<common::Type> argTypes;
    std::vector<std::string> phi_labels;
};

struct BasicBlock {
    std::string label;
    std::vector<Instr> instrs;
    std::string trueBranch, falseBranch;
};

struct Function {
    std::string name;
    common::Type retType;
    std::vector<common::Type> paramTypes;
    std::vector<int> paramRegs;
    std::vector<BasicBlock> blocks;
    std::vector<std::pair<std::string, int>> allocas;
    std::vector<std::pair<std::string, common::Type>> globals;
};

struct Module {
    std::vector<Function> funcs;
    std::vector<std::string> stringLiterals;
    std::vector<std::pair<std::string, common::Type>> globals;
    std::vector<std::pair<std::string, std::vector<int32_t>>> globalInits;
};

} // namespace hir
