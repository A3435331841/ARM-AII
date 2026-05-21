#include "arm.h"
#include <sstream>
#include <stdexcept>

namespace arm {

static const char* armRegsW[] = {"w0","w1","w2","w3","w4","w5","w6","w7",
    "w8","w9","w10","w11","w12","w13","w14","w15",
    "w16","w17","w18","w19","w20","w21","w22","w23",
    "w24","w25","w26","w27","w28","w29","w30","wzr"};
static const char* armRegsS[] = {"s0","s1","s2","s3","s4","s5","s6","s7",
    "s8","s9","s10","s11","s12","s13","s14","s15",
    "s16","s17","s18","s19","s20","s21","s22","s23",
    "s24","s25","s26","s27","s28","s29","s30","s31"};
static const char* condNames[] = {"eq","ne","cs","cc","mi","pl","vs","vc",
    "hi","ls","ge","lt","gt","le","al"};

std::string regName(int id, bool isFloat) {
    if (isFloat && id >= 0 && id < 32) return armRegsS[id];
    if (!isFloat && id >= 0 && id < 32) return armRegsW[id];
    return "???";
}

std::string armOpToString(ArmOp op) {
    switch (op) {
        case ArmOp::ADD: return "add"; case ArmOp::SUB: return "sub";
        case ArmOp::MUL: return "mul"; case ArmOp::SDIV: return "sdiv";
        case ArmOp::MSUB: return "msub"; case ArmOp::MADD: return "madd";
        case ArmOp::MNEG: return "mneg"; case ArmOp::AND: return "and";
        case ArmOp::ORR: return "orr"; case ArmOp::EOR: return "eor";
        case ArmOp::MVN: return "mvn"; case ArmOp::LSL: return "lsl";
        case ArmOp::ASR: return "asr"; case ArmOp::LSR: return "lsr";
        case ArmOp::CMP: return "cmp"; case ArmOp::CSEL: return "csel";
        case ArmOp::CSET: return "cset";
        case ArmOp::MOV: return "mov"; case ArmOp::MOVK: return "movk";
        case ArmOp::ADRP: return "adrp"; case ArmOp::ADD_IMM: return "add";
        case ArmOp::FADD: return "fadd"; case ArmOp::FSUB: return "fsub";
        case ArmOp::FMUL: return "fmul"; case ArmOp::FDIV: return "fdiv";
        case ArmOp::FCVTZS: return "fcvtzs"; case ArmOp::SCVTF: return "scvtf";
        case ArmOp::FMOV: return "fmov"; case ArmOp::FCMP: return "fcmp";
        case ArmOp::LDR: return "ldr"; case ArmOp::STR: return "str";
        case ArmOp::LDP: return "ldp"; case ArmOp::STP: return "stp";
        case ArmOp::LDRSW: return "ldrsw";
        case ArmOp::B: return "b"; case ArmOp::BL: return "bl";
        case ArmOp::RET: return "ret"; case ArmOp::CBZ: return "cbz";
        case ArmOp::CBNZ: return "cbnz";
        default: return "???";
    }
}

std::string emitArmInstr(const ArmInstr& i) {
    std::stringstream ss;
    ss << "\t";

    switch (i.op) {
        case ArmOp::LABEL:
            return i.label + ":\n";

        case ArmOp::ADD:
        case ArmOp::SUB:
        case ArmOp::MUL:
        case ArmOp::AND:
        case ArmOp::ORR:
        case ArmOp::EOR:
        case ArmOp::LSL:
        case ArmOp::ASR:
        case ArmOp::LSR:
            if (i.op == ArmOp::LSL || i.op == ArmOp::ASR || i.op == ArmOp::LSR) {
                // lsl w8, w8, #2
                ss << armOpToString(i.op) << " " << armRegsW[i.dest] << ", "
                   << armRegsW[i.srcs[0]] << ", #" << i.imm;
            } else {
                ss << armOpToString(i.op) << " " << armRegsW[i.dest] << ", "
                   << armRegsW[i.srcs[0]] << ", " << armRegsW[i.srcs[1]];
            }
            break;

        case ArmOp::SDIV:
            ss << "sdiv " << armRegsW[i.dest] << ", " << armRegsW[i.srcs[0]]
               << ", " << armRegsW[i.srcs[1]];
            break;

        case ArmOp::MSUB:
            ss << "msub " << armRegsW[i.dest] << ", " << armRegsW[i.srcs[0]]
               << ", " << armRegsW[i.srcs[1]] << ", " << armRegsW[i.srcs[2]];
            break;

        case ArmOp::MADD:
            ss << "madd " << armRegsW[i.dest] << ", " << armRegsW[i.srcs[0]]
               << ", " << armRegsW[i.srcs[1]] << ", " << armRegsW[i.srcs[2]];
            break;

        case ArmOp::CMP:
            if (i.srcs.size() >= 2) {
                ss << "cmp " << armRegsW[i.srcs[0]] << ", " << armRegsW[i.srcs[1]];
            } else {
                ss << "cmp " << armRegsW[i.srcs[0]] << ", #" << i.imm;
            }
            break;

        case ArmOp::CSET:
            ss << "cset " << armRegsW[i.dest] << ", " << condNames[i.imm];
            break;

        case ArmOp::MOV:
            ss << "mov " << armRegsW[i.dest] << ", " << armRegsW[i.srcs[0]];
            break;

        case ArmOp::ADRP:
            ss << "adrp " << armRegsW[i.dest] << ", " << i.globalName;
            break;

        case ArmOp::ADD_IMM:
            ss << "add " << armRegsW[i.dest] << ", " << armRegsW[i.srcs[0]]
               << ", :lo12:" << i.globalName;
            break;

        case ArmOp::FADD: case ArmOp::FSUB: case ArmOp::FMUL: case ArmOp::FDIV:
            ss << armOpToString(i.op) << " " << armRegsS[i.dest] << ", "
               << armRegsS[i.srcs[0]] << ", " << armRegsS[i.srcs[1]];
            break;

        case ArmOp::FCVTZS:
            ss << "fcvtzs " << armRegsW[i.dest] << ", " << armRegsS[i.srcs[0]];
            break;

        case ArmOp::SCVTF:
            ss << "scvtf " << armRegsS[i.dest] << ", " << armRegsW[i.srcs[0]];
            break;

        case ArmOp::FMOV:
            if (i.imm == 0 && i.srcs.empty()) {
                ss << "fmov " << armRegsS[i.dest] << ", #1.0e+0";
            } else {
                ss << "fmov " << armRegsS[i.dest] << ", " << armRegsW[i.srcs[0]];
            }
            break;

        case ArmOp::LDR:
            if (!i.isFloat) {
                if (i.srcs.size() >= 2) {
                    // [base, offset]
                    ss << "ldr " << armRegsW[i.dest] << ", ["
                       << armRegsW[i.srcs[0]] << ", " << armRegsW[i.srcs[1]]
                       << ", lsl #2]";
                } else if (i.imm != 0) {
                    ss << "ldr " << armRegsW[i.dest] << ", [" << armRegsW[i.srcs[0]]
                       << ", #" << i.imm << "]";
                } else {
                    ss << "ldr " << armRegsW[i.dest] << ", [" << armRegsW[i.srcs[0]] << "]";
                }
            } else {
                if (i.imm != 0) {
                    ss << "ldr s" << i.dest << ", [sp, #" << i.imm << "]";
                } else {
                    ss << "ldr s" << i.dest << ", [" << armRegsW[i.srcs[0]] << "]";
                }
            }
            break;

        case ArmOp::STR:
            if (!i.isFloat) {
                ss << "str " << armRegsW[i.srcs[1]] << ", [" << armRegsW[i.srcs[0]]
                   << ", #" << i.imm << "]";
            } else {
                ss << "str s" << i.srcs[1] << ", [sp, #" << i.imm << "]";
            }
            break;

        case ArmOp::LDP:
            ss << "ldp " << armRegsW[i.dest] << ", " << armRegsW[i.srcs[0]]
               << ", [sp], #" << i.imm;
            break;

        case ArmOp::STP:
            ss << "stp " << armRegsW[i.dest] << ", " << armRegsW[i.srcs[0]]
               << ", [sp, #-" << i.imm << "]!";
            break;

        case ArmOp::B:
            ss << "b " << i.label;
            if (i.imm == 1) ss = std::stringstream(); ss << "\tb.ne " << i.label;
            break;

        case ArmOp::BL:
            ss << "bl " << i.label;
            break;

        case ArmOp::RET:
            ss << "ret";
            break;

        default:
            ss << "// unhandled op " << (int)i.op;
            break;
    }
    ss << "\n";
    return ss.str();
}

std::string emitModule(const ArmModule& mod) {
    std::stringstream ss;
    ss << "\t.arch armv8-a\n\n";

    // .rodata
    if (!mod.rodata.empty()) {
        ss << "\t.section .rodata\n";
        for (size_t i = 0; i < mod.rodata.size(); i++) {
            ss << ".LC" << i << ":\n";
            ss << "\t.string \"" << mod.rodata[i] << "\"\n";
        }
    }

    // .data
    for (auto& [name, vals] : mod.globalData) {
        ss << "\t.data\n";
        ss << "\t.global " << name << "\n";
        ss << name << ":\n";
        for (auto v : vals)
            ss << "\t.word " << v << "\n";
    }

    // .bss
    for (auto& [name, size] : mod.globalZerosSized) {
        ss << "\t.bss\n";
        ss << "\t.global " << name << "\n";
        ss << "\t.align 3\n";
        ss << name << ":\n";
        ss << "\t.zero " << size << "\n";
    }
    for (auto& name : mod.globalZeros) {
        ss << "\t.bss\n\t.global " << name << "\n\t.align 2\n";
        ss << name << ":\n\t.zero 4\n";
    }

    // .text
    ss << "\t.text\n";

    // External declarations for runtime
    ss << "\t.global getint, getch, getfloat\n";
    ss << "\t.global getarray, getfarray\n";
    ss << "\t.global putint, putch, putfloat\n";
    ss << "\t.global putarray, putfarray, putf\n";
    ss << "\t.global starttime, stoptime\n";

    for (auto& func : mod.funcs) {
        ss << "\n\t.global " << func.name << "\n";
        ss << "\t.type " << func.name << ", %function\n";
        ss << func.name << ":\n";

        // Prologue
        int stack = (func.stackSize + 15) & ~15; // 16-byte align
        if (stack > 0) {
            ss << "\tstp x29, x30, [sp, #-" << stack << "]!\n";
            ss << "\tmov x29, sp\n";
        }

        for (auto& blk : func.blocks) {
            if (!blk.label.empty()) ss << blk.label << ":\n";
            for (auto& instr : blk.instrs) {
                ss << emitArmInstr(instr);
            }
        }

        // Epilogue (already emitted as part of exit block)
    }

    ss << "\t.ident \"SysY2022 Compiler\"\n";
    ss << "\t.section .note.GNU-stack,\"\",@progbits\n";
    return ss.str();
}

} // namespace arm
