#include "lexer.h"
#include <cctype>
#include <cstdlib>
#include <cstring>

namespace lexer {

using namespace common;

void Lexer::skipWS() {
    while (cur < end) {
        if (*cur == ' ' || *cur == '\t' || *cur == '\r') { cur++; }
        else if (*cur == '\n') { line++; cur++; }
        else break;
    }
}

void Lexer::skipLineComment() {
    while (cur < end && *cur != '\n') cur++;
}

void Lexer::skipBlockComment() {
    while (cur < end) {
        if (*cur == '*' && peek(1) == '/') { cur += 2; return; }
        else if (*cur == '\n') { line++; cur++; }
        else cur++;
    }
}

common::Token Lexer::lexNum() {
    Token t; t.line = line;
    bool isHex = false, isFloat = false;
    std::string s;

    if (*cur == '0') {
        if (peek(1) == 'x' || peek(1) == 'X') {
            isHex = true; s += advance(); s += advance();
            bool hasDigits = false;
            while (cur < end && isxdigit(*cur)) { s += advance(); hasDigits = true; }
            if (peek() == '.') {
                isFloat = true; s += advance();
                while (cur < end && isxdigit(*cur)) s += advance();
                hasDigits = true;
            }
            if (!hasDigits) { t.kind = TokenKind::Error; return t; }
            if (peek() == 'p' || peek() == 'P') {
                isFloat = true; s += advance();
                if (*cur == '+' || *cur == '-') s += advance();
                while (cur < end && isdigit(*cur)) s += advance();
            }
            t.text = s;
            if (isFloat) { t.kind = TokenKind::FloatConst; t.floatVal = strtof(s.c_str(), nullptr); }
            else { t.kind = TokenKind::IntConst; t.intVal = (int32_t)strtol(s.c_str(), nullptr, 16); }
            return t;
        } else if (isdigit(peek(1)) || peek(1) == '.') {
            s += advance();
            while (cur < end && isdigit(*cur)) s += advance();
        } else {
            s += advance();
        }
    }

    if (!isHex && s.empty()) {
        while (cur < end && isdigit(*cur)) s += advance();
    }

    if (!isHex && peek() == '.') {
        isFloat = true; s += advance();
        while (cur < end && isdigit(*cur)) s += advance();
    }

    if (!isHex && (peek() == 'e' || peek() == 'E')) {
        isFloat = true; s += advance();
        if (*cur == '+' || *cur == '-') s += advance();
        while (cur < end && isdigit(*cur)) s += advance();
    }

    if (peek() == 'f' || peek() == 'F') { isFloat = true; advance(); }

    t.text = s;
    if (isFloat) { t.kind = TokenKind::FloatConst; t.floatVal = strtof(s.c_str(), nullptr); }
    else { t.kind = TokenKind::IntConst; t.intVal = (int32_t)strtol(s.c_str(), nullptr, 0); }
    return t;
}

common::Token Lexer::lexIdentOrKW() {
    Token t; t.line = line; t.kind = TokenKind::Ident;
    while (cur < end && (isalnum(*cur) || *cur == '_')) t.text += advance();

    // Keywords
    if (t.text == "int")      t.kind = TokenKind::KW_int;
    else if (t.text == "float") t.kind = TokenKind::KW_float;
    else if (t.text == "void")  t.kind = TokenKind::KW_void;
    else if (t.text == "const") t.kind = TokenKind::KW_const;
    else if (t.text == "if")    t.kind = TokenKind::KW_if;
    else if (t.text == "else")  t.kind = TokenKind::KW_else;
    else if (t.text == "while") t.kind = TokenKind::KW_while;
    else if (t.text == "break") t.kind = TokenKind::KW_break;
    else if (t.text == "continue") t.kind = TokenKind::KW_continue;
    else if (t.text == "return") t.kind = TokenKind::KW_return;

    return t;
}

common::Token Lexer::lexString() {
    Token t; t.line = line; t.kind = TokenKind::StringConst;
    advance(); // skip opening "
    while (cur < end && *cur != '"') {
        if (*cur == '\\') {
            advance();
            if (cur < end) {
                switch (*cur) {
                    case 'n': t.text += '\n'; break;
                    case 't': t.text += '\t'; break;
                    case '\\': t.text += '\\'; break;
                    case '"': t.text += '"'; break;
                    default: t.text += *cur; break;
                }
                advance();
            }
        } else {
            t.text += advance();
        }
    }
    if (*cur == '"') advance();
    return t;
}

common::Token Lexer::next() {
    while (cur < end) {
        skipWS();
        if (cur >= end) break;

        // Comments
        if (*cur == '/' && peek(1) == '/') { cur += 2; skipLineComment(); continue; }
        if (*cur == '/' && peek(1) == '*') { cur += 2; skipBlockComment(); continue; }

        // String
        if (*cur == '"') return lexString();

        // Numbers
        if (isdigit(*cur)) return lexNum();
        // Fraction starting with .
        if (*cur == '.' && isdigit(peek(1))) return lexNum();

        // Identifiers
        if (isalpha(*cur) || *cur == '_') return lexIdentOrKW();

        // Operators
        char c = advance();
        Token t; t.line = line;

        switch (c) {
            case '+': t.kind = TokenKind::Plus; t.text = "+"; break;
            case '-': t.kind = TokenKind::Minus; t.text = "-"; break;
            case '*': t.kind = TokenKind::Star; t.text = "*"; break;
            case '/': t.kind = TokenKind::Slash; t.text = "/"; break;
            case '%': t.kind = TokenKind::Percent; t.text = "%"; break;
            case '(': t.kind = TokenKind::LParen; t.text = "("; break;
            case ')': t.kind = TokenKind::RParen; t.text = ")"; break;
            case '[': t.kind = TokenKind::LBracket; t.text = "["; break;
            case ']': t.kind = TokenKind::RBracket; t.text = "]"; break;
            case '{': t.kind = TokenKind::LBrace; t.text = "{"; break;
            case '}': t.kind = TokenKind::RBrace; t.text = "}"; break;
            case ',': t.kind = TokenKind::Comma; t.text = ","; break;
            case ';': t.kind = TokenKind::Semi; t.text = ";"; break;
            case '=': t.kind = match('=') ? TokenKind::EqEq : TokenKind::Assign;
                      t.text = (t.kind == TokenKind::EqEq) ? "==" : "="; break;
            case '!': t.kind = match('=') ? TokenKind::NotEq : TokenKind::Not;
                      t.text = (t.kind == TokenKind::NotEq) ? "!=" : "!"; break;
            case '<': t.kind = match('=') ? TokenKind::LessEq : TokenKind::Less;
                      t.text = (t.kind == TokenKind::LessEq) ? "<=" : "<"; break;
            case '>': t.kind = match('=') ? TokenKind::GreaterEq : TokenKind::Greater;
                      t.text = (t.kind == TokenKind::GreaterEq) ? ">=" : ">"; break;
            case '&': if (match('&')) { t.kind = TokenKind::AndAnd; t.text = "&&"; } break;
            case '|': if (match('|')) { t.kind = TokenKind::OrOr; t.text = "||"; } break;
            default:
                t.kind = TokenKind::Error; t.text = std::string(1, c); break;
        }
        return t;
    }
    return {TokenKind::Eof, "", line};
}

} // namespace lexer
