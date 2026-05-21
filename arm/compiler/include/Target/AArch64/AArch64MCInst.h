#pragma once

#include <cstdint>
#include <string>
#include <vector>

namespace sycc { namespace aarch64 {

// Machine code instruction with encoding metadata.
struct AArch64MCInst {
    std::string opcode;
    std::vector<std::string> operands;        // display operands
    std::vector<int64_t> immediates;           // constant operands
    std::vector<std::string> registers;        // register operands
    uint32_t encoding = 0;                     // binary encoding (when available)

    // Describes the instruction class for encoding purposes.
    enum class EncKind {
        Unknown,
        DPImm,      // data-processing immediate (ADD, SUB, etc.)
        DPReg,      // data-processing register
        LoadStore,  // LDR/STR with immediate offset
        LoadStorePair, // LDP/STP
        BranchImm,  // B, BL
        BranchCond, // B.cond, CBZ, CBNZ
        MoveWide,   // MOVZ, MOVK
        FPArith,    // FADD, FSUB, FMUL, FDIV
        LogicImm,   // AND, ORR, EOR immediate
        Shift,      // LSL, LSR, ASR
    } encKind = EncKind::Unknown;

    // Return a human-readable encoding description.
    std::string describe() const {
        std::string s = opcode;
        for (size_t i = 0; i < operands.size(); i++) {
            if (i) s += ","; else s += " ";
            s += operands[i];
        }
        return s;
    }
};

} } // namespace sycc::aarch64
