#pragma once
#include "LIR/MachineModule.h"
#include "LIR/MachineOperand.h"
#include "LIR/MachineInstr.h"
#include "LIR/MachineFunction.h"
#include <cstdio>

namespace sycc { namespace lir {

// Emit AArch64 assembly directly from LIR. This is the plan §3.3 path:
//   MIR → LIR (via ISel) → PhiElim → RegAlloc → Asm
class LIRAsmPrinter {
public:
    LIRAsmPrinter(LModule& m, FILE* out) : m_(m), out_(out) {}
    void emit();
private:
    LModule& m_;
    FILE* out_;
    void emitGlobal(mir::GlobalVariable& g);
    void emitFunction(LFunction& f);
    void emitInst(LFunction& f, LInst& i);
    static std::string regStr(const LReg& r);
    static std::string opStr(const LOperand& o);
};

} }
