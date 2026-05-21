#pragma once

#include "LIR/MachineInstr.h"
#include <algorithm>

namespace sycc { namespace codegen {

// ==========================================================================
// CortexA53SchedModel — dual-issue, in-order pipeline model for Cortex-A53.
//
// Pipeline 0: ALU (ADD, SUB, AND, OR, EOR, shifts), branches, CSET
// Pipeline 1: ALU + load/store, multiply, divide
// FP/NEON: uses both pipelines (occupies issue slot)
// ==========================================================================
class CortexA53SchedModel {
public:
    // Instruction latency in cycles.
    int latency(lir::LOp op) const {
        switch (op) {
        // Memory
        case lir::LOp::LDR_imm:  case lir::LOp::LDR_reg:
        case lir::LOp::LDRB_imm: return 4;
        case lir::LOp::STR_imm:  case lir::LOp::STR_reg:
        case lir::LOp::STRB_imm: return 1;
        case lir::LOp::LDP:      return 5;
        case lir::LOp::STP:      return 2;
        // Integer multiply-divide
        case lir::LOp::MUL:  case lir::LOp::MADD: case lir::LOp::MSUB: return 4;
        case lir::LOp::SDIV: return 12;
        // Float
        case lir::LOp::FADD: case lir::LOp::FSUB: return 4;
        case lir::LOp::FMUL: case lir::LOp::FDIV: case lir::LOp::FNEG: return 4;
        case lir::LOp::FCMP: return 4;
        case lir::LOp::FCVTZS: case lir::LOp::SCVTF: return 5;
        // Branches / calls
        case lir::LOp::BL:   return 3;
        case lir::LOp::RET:  return 3;
        case lir::LOp::B:    case lir::LOp::BCOND:
        case lir::LOp::CBZ:  case lir::LOp::CBNZ: return 1;
        // Default (ALU ops: ADD, SUB, AND, OR, EOR, shifts, MOV, etc.)
        default: return 1;
        }
    }

    // Returns which pipeline this instruction can issue to.
    // 0 = pipeline 0 only, 1 = pipeline 1 only, 2 = either, -1 = either but occupies both
    int pipeline(lir::LOp op) const {
        switch (op) {
        // Pipeline 1 only: loads, stores, multiply, divide
        case lir::LOp::LDR_imm: case lir::LOp::LDR_reg: case lir::LOp::LDRB_imm:
        case lir::LOp::STR_imm: case lir::LOp::STR_reg: case lir::LOp::STRB_imm:
        case lir::LOp::LDP:     case lir::LOp::STP:
        case lir::LOp::MUL:     case lir::LOp::MADD: case lir::LOp::MSUB:
        case lir::LOp::SDIV:
            return 1;
        // Pipeline 0 only: branches
        case lir::LOp::B:    case lir::LOp::BCOND:
        case lir::LOp::CBZ:  case lir::LOp::CBNZ:
        case lir::LOp::BL:   case lir::LOp::RET:
            return 0;
        // FP ops: occupy both pipelines
        case lir::LOp::FADD: case lir::LOp::FSUB: case lir::LOp::FMUL:
        case lir::LOp::FDIV: case lir::LOp::FNEG: case lir::LOp::FCMP:
        case lir::LOp::FCVTZS: case lir::LOp::SCVTF: case lir::LOp::FMOV:
            return -1;
        // Either pipeline (ALU ops)
        default: return 2;
        }
    }

    // Resource tracking for dual-issue.
    static constexpr int kIssueWidth = 2;

    struct IssueSlot {
        int busyUntil = 0; // cycle when this pipeline becomes free
    };
};

} } // namespace sycc::codegen
