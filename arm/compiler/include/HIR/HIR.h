#pragma once
// HIR: High-level IR, sits between AST and MIR.
//
// Purpose: represent the program after Sema's type resolution and constant
// folding, but before SSA construction. Control flow stays structured
// (if/else, while), and arrays are explicitly typed with resolved dimensions.
// Provides:
//   * clean, typed, small node set easy to optimize at a high level
//   * a place to perform high-level rewrites (loop-range canonicalization,
//     array-bounds elimination) before lowering to SSA
//
// Every HIR node is owned by the parent HModule via BumpAllocator.

#include "Common/ADT.h"
#include "Common/Allocator.h"
#include "Common/Casting.h"
#include "Common/Types.h"

#include "HIR/HIRType.h"
#include "HIR/HIRValue.h"
#include "HIR/HIRInstruction.h"
#include "HIR/HIRFunction.h"
#include "HIR/HIRBasicBlock.h"
#include "HIR/HIRModule.h"
#include "HIR/HIRBuilder.h"
#include "HIR/HIRPrinter.h"
