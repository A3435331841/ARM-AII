#pragma once
#include "lexer.h"
#include "ast.h"
#include <deque>

namespace parser {

class Parser {
    lexer::Lexer& lex;
    std::deque<common::Token> buf;
    common::Token peek();
    common::Token advance();
    bool match(common::TokenKind k);
    common::Token expect(common::TokenKind k, const char* ctx);
    void error(const std::string& msg);

public:
    explicit Parser(lexer::Lexer& l) : lex(l) {}
    ast::CompUnit parse();

private:
    // Declarations
    std::vector<std::unique_ptr<ast::VarDecl>> parseVarDecl(bool isConst);
    std::unique_ptr<ast::FuncDef> parseFuncDef(common::Type retType, const std::string& name);
    ast::ParamDecl parseParam();

    // Statements
    ast::StmtPtr parseStmt();
    ast::StmtPtr parseBlock();
    ast::StmtPtr parseIf();
    ast::StmtPtr parseWhile();
    ast::StmtPtr parseReturn();

    // Expressions (precedence climbing)
    ast::ExprPtr parseExpr();
    ast::ExprPtr parseLOr();
    ast::ExprPtr parseLAnd();
    ast::ExprPtr parseEq();
    ast::ExprPtr parseRel();
    ast::ExprPtr parseAdd();
    ast::ExprPtr parseMul();
    ast::ExprPtr parseUnary();
    ast::ExprPtr parsePrimary();
    ast::ExprPtr parseInitVal();
};

inline common::Token Parser::peek() {
    if (buf.empty()) buf.push_back(lex.next());
    return buf.front();
}
inline common::Token Parser::advance() {
    if (buf.empty()) return lex.next();
    auto t = buf.front(); buf.pop_front();
    return t;
}
inline bool Parser::match(common::TokenKind k) {
    if (peek().kind == k) { advance(); return true; }
    return false;
}

} // namespace parser
