#pragma once

#include <string>

namespace sycc {

enum class TokenKind {
    // Keywords
    KwInt, KwFloat, KwVoid, KwConst, KwIf, KwElse, KwWhile,
    KwBreak, KwContinue, KwReturn,

    // Literals
    IntLit, FloatLit, StringLit,

    // Identifier
    Ident,

    // Operators
    Plus, Minus, Star, Slash, Percent,
    Lt, Le, Gt, Ge, EqEq, Ne,
    Assign,
    AndAnd, OrOr, Not,

    // Delimiters
    LParen, RParen, LBracket, RBracket, LBrace, RBrace,
    Comma, Semicolon,

    Eof, Error
};

struct Token {
    TokenKind kind = TokenKind::Eof;
    std::string text;    // for idents, string lits
    int line = 1;
    int col = 1;
    int32_t intVal = 0;
    float floatVal = 0.0f;
};

const char* tokenKindName(TokenKind k);

} // namespace sycc
