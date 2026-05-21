#pragma once

#include "Frontend/Token.h"
#include <string>
#include <string_view>

namespace sycc {

class Lexer {
public:
    Lexer(std::string src, std::string filename = "<input>");

    Token next();
    const Token& peek();
    const Token& current() const { return cur_; }

    int line() const { return line_; }
    int col() const { return col_; }
    const std::string& filename() const { return filename_; }

private:
    std::string src_;
    std::string filename_;
    size_t pos_ = 0;
    int line_ = 1;
    int col_ = 1;

    bool has_peek_ = false;
    Token peek_;
    Token cur_;

    char peekch(int off = 0) const;
    char advance();
    void skipWhitespaceAndComments();
    Token lexNumber();
    Token lexIdentifier();
    Token lexString();
    Token readOne();
    Token makeToken(TokenKind k, int l, int c);
    Token errorTok(int l, int c, const char* msg);
};

} // namespace sycc
