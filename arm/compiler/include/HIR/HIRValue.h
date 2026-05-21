#pragma once

#include "HIR/HIRType.h"
#include <cstdint>
#include <string>
#include <vector>

namespace sycc { namespace hir {

class HFunction;
class HExpr;
class HVar;

enum class HVarScope : uint8_t { Global, Local, Param };

class HVar {
public:
    std::string name;
    HType* type = nullptr;
    HVarScope scope = HVarScope::Local;
    bool isConst = false;
    std::vector<i32> dims;
    bool firstDimEmpty = false;
    std::vector<i32> intInit;
    std::vector<f32> floatInit;
    bool hasNonZeroInit = false;
    std::vector<HExpr*> slotInit;
    HFunction* parentFn = nullptr;

    bool isArray() const { return !dims.empty() || firstDimEmpty; }
    i64 totalElems() const {
        i64 r = 1;
        for (auto d : dims) r *= d;
        return r;
    }
};

enum class HExprKind : uint8_t {
    IntLit, FloatLit, StringLit, VarRef, ArrayAddr,
    Binary, Unary, Call, Load, Cast, SelectBool
};

enum class HBinOp : uint8_t {
    Add, Sub, Mul, SDiv, SRem,
    FAdd, FSub, FMul, FDiv,
    ILt, ILe, IGt, IGe, IEq, INe,
    FLt, FLe, FGt, FGe, FEq, FNe,
    LAnd, LOr
};

enum class HUnOp : uint8_t { INeg, FNeg, LNot };
enum class HCastKind : uint8_t { I2F, F2I, I2I1, I12I };

class HExpr {
public:
    HExprKind kind;
    HType* type = nullptr;
    bool isConst = false;
    i32 constInt = 0;
    f32 constFloat = 0.0f;
    int line = 0;
    int col = 0;

    std::string stringVal;
    HVar* var = nullptr;
    std::vector<HExpr*> indices;
    HBinOp binOp;
    HExpr* lhs = nullptr;
    HExpr* rhs = nullptr;
    HUnOp unOp;
    HExpr* operand = nullptr;
    std::string calleeName;
    std::vector<HExpr*> args;
    HFunction* callee = nullptr;
    HExpr* address = nullptr;
    HCastKind castKind;

    explicit HExpr(HExprKind k) : kind(k) {}
};

} } // namespace sycc::hir
