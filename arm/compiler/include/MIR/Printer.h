#pragma once
#include "MIR/MIR.h"
#include <cstdio>
namespace sycc { namespace mir {
void printModule(Module& m, FILE* out);
void printFunction(Function& f, FILE* out);
void printBlock(BasicBlock& bb, FILE* out);
void printInst(Instruction& i, FILE* out);
} }
