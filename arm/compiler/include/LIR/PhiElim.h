#pragma once
#include "LIR/MachineModule.h"
namespace sycc { namespace lir {
// Resolve MIR phi instructions into explicit PSEUDO_COPY at predecessor terminators.
void phiElim(LModule& m, mir::Module& mm);
// Linear scan register allocation over LIR virtual registers.
void regAlloc(LModule& m);
// Frame lowering: compute frame size, assign stack slots to spilled vregs.
void frameLowering(LModule& m, mir::Module& mm);
} }
