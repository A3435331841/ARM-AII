#pragma once
#include <string>
#include <vector>
#include <memory>
#include <variant>
#include <unordered_map>
#include <cstdint>
#include <optional>
#include <iostream>

namespace common {

enum class PrimType { Void, Int, Float };

struct Type {
    PrimType prim;
    std::vector<int> dims; // empty = scalar, [d0,d1,...] = array
    bool isArray() const { return !dims.empty(); }
    int flatSize() const {
        int s = 1;
        for (int d : dims) s *= d;
        return s;
    }
    int elemSize() const { return prim == PrimType::Float ? 4 : 4; }
    bool operator==(const Type& o) const { return prim == o.prim && dims == o.dims; }
};

inline Type intTy()  { return {PrimType::Int, {}}; }
inline Type floatTy(){ return {PrimType::Float, {}}; }
inline Type voidTy() { return {PrimType::Void, {}}; }
inline Type ptrTy()  { return {PrimType::Int, {}}; } // all pointers are i32* for simplicity

enum class TokenKind {
    KW_int, KW_float, KW_void, KW_const,
    KW_if, KW_else, KW_while, KW_break, KW_continue, KW_return,
    Ident, IntConst, FloatConst, StringConst,
    Plus, Minus, Star, Slash, Percent,
    Less, LessEq, Greater, GreaterEq, EqEq, NotEq,
    AndAnd, OrOr, Not,
    Assign, LParen, RParen, LBracket, RBracket, LBrace, RBrace,
    Comma, Semi, Eof, Error
};

struct Token {
    TokenKind kind;
    std::string text;
    int line = 0;
    int32_t intVal = 0;
    float floatVal = 0.0f;
};

enum class IntrKind {
    PUTINT, PUTCH, PUTFLOAT, PUTARRAY, PUTFARRAY, PUTF,
    GETINT, GETCH, GETFLOAT, GETARRAY, GETFARRAY,
    STARTTIME, STOPTIME, NONE
};

inline IntrKind getIntrinsic(const std::string& name) {
    static std::unordered_map<std::string, IntrKind> m = {
        {"getint", IntrKind::GETINT}, {"getch", IntrKind::GETCH},
        {"getfloat", IntrKind::GETFLOAT}, {"getarray", IntrKind::GETARRAY},
        {"getfarray", IntrKind::GETFARRAY}, {"putint", IntrKind::PUTINT},
        {"putch", IntrKind::PUTCH}, {"putfloat", IntrKind::PUTFLOAT},
        {"putarray", IntrKind::PUTARRAY}, {"putfarray", IntrKind::PUTFARRAY},
        {"putf", IntrKind::PUTF}, {"starttime", IntrKind::STARTTIME},
        {"stoptime", IntrKind::STOPTIME},
    };
    auto it = m.find(name);
    return it != m.end() ? it->second : IntrKind::NONE;
}

inline bool isIntrinsic(const std::string& name) {
    return getIntrinsic(name) != IntrKind::NONE;
}

} // namespace common
