#include "Frontend/Lexer.h"
#include "Common/Debug.h"
#include <cctype>
#include <cstdlib>
#include <cstring>
#include <unordered_map>

namespace sycc {

const char* tokenKindName(TokenKind k) {
    switch (k) {
        case TokenKind::KwInt: return "int";
        case TokenKind::KwFloat: return "float";
        case TokenKind::KwVoid: return "void";
        case TokenKind::KwConst: return "const";
        case TokenKind::KwIf: return "if";
        case TokenKind::KwElse: return "else";
        case TokenKind::KwWhile: return "while";
        case TokenKind::KwBreak: return "break";
        case TokenKind::KwContinue: return "continue";
        case TokenKind::KwReturn: return "return";
        case TokenKind::IntLit: return "int-literal";
        case TokenKind::FloatLit: return "float-literal";
        case TokenKind::StringLit: return "string-literal";
        case TokenKind::Ident: return "ident";
        case TokenKind::Plus: return "+"; case TokenKind::Minus: return "-";
        case TokenKind::Star: return "*"; case TokenKind::Slash: return "/";
        case TokenKind::Percent: return "%";
        case TokenKind::Lt: return "<"; case TokenKind::Le: return "<=";
        case TokenKind::Gt: return ">"; case TokenKind::Ge: return ">=";
        case TokenKind::EqEq: return "=="; case TokenKind::Ne: return "!=";
        case TokenKind::Assign: return "=";
        case TokenKind::AndAnd: return "&&"; case TokenKind::OrOr: return "||";
        case TokenKind::Not: return "!";
        case TokenKind::LParen: return "("; case TokenKind::RParen: return ")";
        case TokenKind::LBracket: return "["; case TokenKind::RBracket: return "]";
        case TokenKind::LBrace: return "{"; case TokenKind::RBrace: return "}";
        case TokenKind::Comma: return ","; case TokenKind::Semicolon: return ";";
        case TokenKind::Eof: return "eof"; case TokenKind::Error: return "error";
    }
    return "?";
}

static const std::unordered_map<std::string, TokenKind>& kwMap() {
    static const std::unordered_map<std::string, TokenKind> m = {
        {"int", TokenKind::KwInt}, {"float", TokenKind::KwFloat},
        {"void", TokenKind::KwVoid}, {"const", TokenKind::KwConst},
        {"if", TokenKind::KwIf}, {"else", TokenKind::KwElse},
        {"while", TokenKind::KwWhile}, {"break", TokenKind::KwBreak},
        {"continue", TokenKind::KwContinue}, {"return", TokenKind::KwReturn},
    };
    return m;
}

Lexer::Lexer(std::string src, std::string filename)
    : src_(std::move(src)), filename_(std::move(filename)) {}

char Lexer::peekch(int off) const {
    size_t p = pos_ + off;
    return p < src_.size() ? src_[p] : '\0';
}

char Lexer::advance() {
    char c = src_[pos_++];
    if (c == '\n') { line_++; col_ = 1; } else { col_++; }
    return c;
}

void Lexer::skipWhitespaceAndComments() {
    for (;;) {
        char c = peekch();
        if (c == ' ' || c == '\t' || c == '\r' || c == '\n') advance();
        else if (c == '/' && peekch(1) == '/') {
            while (pos_ < src_.size() && peekch() != '\n') advance();
        } else if (c == '/' && peekch(1) == '*') {
            advance(); advance();
            while (pos_ < src_.size()) {
                if (peekch() == '*' && peekch(1) == '/') { advance(); advance(); break; }
                advance();
            }
        } else break;
    }
}

Token Lexer::makeToken(TokenKind k, int l, int c) {
    Token t; t.kind = k; t.line = l; t.col = c; return t;
}

Token Lexer::errorTok(int l, int c, const char* msg) {
    Token t = makeToken(TokenKind::Error, l, c);
    t.text = msg;
    return t;
}

Token Lexer::lexNumber() {
    int l = line_, c = col_;
    size_t start = pos_;
    bool isFloat = false;

    if (peekch() == '.') {
        // Leading-dot float like .5E-3
        isFloat = true;
        advance();
        while (isdigit((unsigned char)peekch())) advance();
        if (peekch() == 'e' || peekch() == 'E') {
            advance();
            if (peekch() == '+' || peekch() == '-') advance();
            while (isdigit((unsigned char)peekch())) advance();
        }
    } else if (peekch() == '0' && (peekch(1) == 'x' || peekch(1) == 'X')) {
        advance(); advance();
        while (isxdigit((unsigned char)peekch())) advance();
        if (peekch() == '.' || peekch() == 'p' || peekch() == 'P') {
            isFloat = true;
            if (peekch() == '.') { advance(); while (isxdigit((unsigned char)peekch())) advance(); }
            if (peekch() == 'p' || peekch() == 'P') {
                advance();
                if (peekch() == '+' || peekch() == '-') advance();
                while (isdigit((unsigned char)peekch())) advance();
            }
        }
    } else {
        while (isdigit((unsigned char)peekch())) advance();
        if (peekch() == '.') { isFloat = true; advance(); while (isdigit((unsigned char)peekch())) advance(); }
        if (peekch() == 'e' || peekch() == 'E') {
            isFloat = true;
            advance();
            if (peekch() == '+' || peekch() == '-') advance();
            while (isdigit((unsigned char)peekch())) advance();
        }
    }

    std::string text = src_.substr(start, pos_ - start);
    Token t = makeToken(isFloat ? TokenKind::FloatLit : TokenKind::IntLit, l, c);
    t.text = text;
    if (isFloat) {
        t.floatVal = std::strtof(text.c_str(), nullptr);
    } else {
        long long v = std::strtoll(text.c_str(), nullptr, 0);
        t.intVal = static_cast<int32_t>(v);
    }
    return t;
}

Token Lexer::lexIdentifier() {
    int l = line_, c = col_;
    size_t start = pos_;
    while (isalnum((unsigned char)peekch()) || peekch() == '_') advance();
    std::string text = src_.substr(start, pos_ - start);
    auto it = kwMap().find(text);
    if (it != kwMap().end()) return makeToken(it->second, l, c);
    Token t = makeToken(TokenKind::Ident, l, c);
    t.text = std::move(text);
    return t;
}

Token Lexer::lexString() {
    int l = line_, c = col_;
    advance();
    std::string s;
    while (pos_ < src_.size() && peekch() != '"') {
        char ch = advance();
        if (ch == '\\') {
            char esc = advance();
            switch (esc) {
                case 'n': s += '\n'; break;
                case 't': s += '\t'; break;
                case 'r': s += '\r'; break;
                case '0': s += '\0'; break;
                case '\\': s += '\\'; break;
                case '"': s += '"'; break;
                case '\'': s += '\''; break;
                default: s += esc; break;
            }
        } else s += ch;
    }
    if (peekch() == '"') advance();
    Token t = makeToken(TokenKind::StringLit, l, c);
    t.text = std::move(s);
    return t;
}

Token Lexer::readOne() {
    skipWhitespaceAndComments();
    int l = line_, c = col_;
    if (pos_ >= src_.size()) return makeToken(TokenKind::Eof, l, c);
    char ch = peekch();
    if (isdigit((unsigned char)ch)) return lexNumber();
    // A leading '.' followed by a digit starts a float literal (e.g. .5E-3).
    if (ch == '.' && isdigit((unsigned char)peekch(1))) return lexNumber();
    if (isalpha((unsigned char)ch) || ch == '_') return lexIdentifier();
    if (ch == '"') return lexString();
    advance();
    switch (ch) {
        case '+': return makeToken(TokenKind::Plus, l, c);
        case '-': return makeToken(TokenKind::Minus, l, c);
        case '*': return makeToken(TokenKind::Star, l, c);
        case '/': return makeToken(TokenKind::Slash, l, c);
        case '%': return makeToken(TokenKind::Percent, l, c);
        case '(': return makeToken(TokenKind::LParen, l, c);
        case ')': return makeToken(TokenKind::RParen, l, c);
        case '[': return makeToken(TokenKind::LBracket, l, c);
        case ']': return makeToken(TokenKind::RBracket, l, c);
        case '{': return makeToken(TokenKind::LBrace, l, c);
        case '}': return makeToken(TokenKind::RBrace, l, c);
        case ',': return makeToken(TokenKind::Comma, l, c);
        case ';': return makeToken(TokenKind::Semicolon, l, c);
        case '<': if (peekch() == '=') { advance(); return makeToken(TokenKind::Le, l, c); } return makeToken(TokenKind::Lt, l, c);
        case '>': if (peekch() == '=') { advance(); return makeToken(TokenKind::Ge, l, c); } return makeToken(TokenKind::Gt, l, c);
        case '=': if (peekch() == '=') { advance(); return makeToken(TokenKind::EqEq, l, c); } return makeToken(TokenKind::Assign, l, c);
        case '!': if (peekch() == '=') { advance(); return makeToken(TokenKind::Ne, l, c); } return makeToken(TokenKind::Not, l, c);
        case '&': if (peekch() == '&') { advance(); return makeToken(TokenKind::AndAnd, l, c); } return errorTok(l, c, "unexpected '&'");
        case '|': if (peekch() == '|') { advance(); return makeToken(TokenKind::OrOr, l, c); } return errorTok(l, c, "unexpected '|'");
    }
    return errorTok(l, c, "unrecognized character");
}

Token Lexer::next() {
    if (has_peek_) { has_peek_ = false; cur_ = std::move(peek_); return cur_; }
    cur_ = readOne();
    return cur_;
}

const Token& Lexer::peek() {
    if (!has_peek_) { peek_ = readOne(); has_peek_ = true; }
    return peek_;
}

} // namespace sycc
