#pragma once
// MIR: SSA-form mid-level IR. Definitions are split across the plan.md file
// layout; this header remains the aggregate entry point.

#include "Common/ADT.h"
#include "Common/Casting.h"
#include "Common/Debug.h"
#include "Common/Types.h"
#include "MIR/MIRType.h"
#include "MIR/MIRValue.h"
#include "MIR/MIRConstant.h"
#include "MIR/MIRUser.h"
#include "MIR/MIRInstruction.h"
#include "MIR/MIRBasicBlock.h"
#include "MIR/MIRFunction.h"
#include "MIR/MIRModule.h"
