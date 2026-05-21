#pragma once
#include "ir/common.h"

namespace lexer {

class Lexer {
    const char* cur;
    const char* end;
    int line = 1;
public:
    explicit Lexer(const std::string& src) : cur(src.data()), end(src.data() + src.size()) {}
    common::Token next();
private:
    void skipWS();
    void skipLineComment();
    void skipBlockComment();
    common::Token lexNum();
    common::Token lexIdentOrKW();
    common::Token lexString();
    char peek(int ahead = 0) const;
    char advance();
    bool match(char c);
};

inline char Lexer::peek(int ahead) const {
    return (cur + ahead < end) ? *(cur + ahead) : '\0';
}
inline char Lexer::advance() { return cur < end ? *cur++ : '\0'; }
inline bool Lexer::match(char c) {
    if (peek() == c) { advance(); return true; }
    return false;
}

} // namespace lexer
