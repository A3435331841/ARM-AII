#pragma once

#include "LIR/MachineOperand.h"
#include <string>
#include <unordered_map>
#include <vector>

namespace sycc { namespace aarch64 {

class AArch64InstrInfo {
public:
    bool isBranch(lir::LOp op) const {
        return op == lir::LOp::B || op == lir::LOp::BCOND || op == lir::LOp::CBZ
               || op == lir::LOp::CBNZ || op == lir::LOp::BL || op == lir::LOp::RET;
    }

    bool isLoad(lir::LOp op) const {
        return op == lir::LOp::LDR_imm || op == lir::LOp::LDR_reg || op == lir::LOp::LDRB_imm
               || op == lir::LOp::LDP;
    }

    bool isStore(lir::LOp op) const {
        return op == lir::LOp::STR_imm || op == lir::LOp::STR_reg || op == lir::LOp::STRB_imm
               || op == lir::LOp::STP;
    }

    bool isCommutative(lir::LOp op) const {
        switch (op) {
            case lir::LOp::ADD: case lir::LOp::MUL:
            case lir::LOp::AND: case lir::LOp::ORR: case lir::LOp::EOR:
            case lir::LOp::FADD: case lir::LOp::FMUL:
            case lir::LOp::MADD: return true;
            default: return false;
        }
    }

    bool hasSideEffects(lir::LOp op) const {
        return isStore(op) || op == lir::LOp::BL || op == lir::LOp::RET;
    }

    int latency(lir::LOp op) const {
        // Cortex-A53-style latencies
        switch (op) {
            case lir::LOp::ADD: case lir::LOp::SUB: case lir::LOp::AND:
            case lir::LOp::ORR: case lir::LOp::EOR: case lir::LOp::MVN:
            case lir::LOp::LSL: case lir::LOp::LSR: case lir::LOp::ASR:
            case lir::LOp::ADD_imm: case lir::LOp::SUB_imm:
            case lir::LOp::MOV: case lir::LOp::MOVZ: case lir::LOp::MOVK:
            case lir::LOp::CMP: case lir::LOp::CMP_imm:
                return 1;
            case lir::LOp::MUL: case lir::LOp::MADD: case lir::LOp::MSUB:
                return 3;
            case lir::LOp::SDIV: return 12;
            case lir::LOp::LDR_imm: case lir::LOp::LDR_reg:
                return 4;
            case lir::LOp::LDP: return 5;
            case lir::LOp::FADD: case lir::LOp::FSUB:
                return 4;
            case lir::LOp::FMUL: return 5;
            case lir::LOp::FDIV: return 15;
            case lir::LOp::FCMP:  return 4;
            case lir::LOp::FCVTZS: case lir::LOp::SCVTF: return 4;
            case lir::LOp::CSET: return 1;
            default: return 1;
        }
    }

    // Implicit register uses for specific ops (condition flags, etc.)
    std::vector<lir::LReg> implicitUses(lir::LOp op) const {
        std::vector<lir::LReg> r;
        if (op == lir::LOp::BCOND || op == lir::LOp::CSET) {
            // These ops implicitly read NZCV flags
        }
        return r;
    }

    // Implicit register definitions for specific ops
    std::vector<lir::LReg> implicitDefs(lir::LOp op) const {
        std::vector<lir::LReg> r;
        if (op == lir::LOp::CMP || op == lir::LOp::CMP_imm || op == lir::LOp::FCMP) {
            // These ops implicitly define NZCV flags
        }
        return r;
    }

    std::string opcodeName(lir::LOp op) const {
        return lir::lopName(op);
    }
};

} } // namespace sycc::aarch64
