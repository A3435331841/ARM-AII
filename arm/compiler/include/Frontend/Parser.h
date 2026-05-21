#pragma once

#include "Frontend/AST.h"
#include "Frontend/Lexer.h"

namespace sycc {

class Parser {
public:
    explicit Parser(Lexer& lex);
    // May abort on fatal syntax errors.
    std::unique_ptr<CompUnit> parseCompUnit();

private:
    Lexer& lex_;
    Token tok_;

    // Token helpers.
    const Token& peek();
    Token consume();
    bool check(TokenKind k) const { return tok_.kind == k; }
    bool accept(TokenKind k);
    Token expect(TokenKind k, const char* ctx);
    [[noreturn]] void error(const char* msg);

    // Grammar.
    std::unique_ptr<AstNode> parseTopDecl();
    std::unique_ptr<FuncDecl> parseFuncDef(Ty retType, std::string name, int line, int col);
    void parseVarDecls(std::vector<std::unique_ptr<VarDecl>>& out, bool isConst, Ty baseType, bool isGlobal);
    std::unique_ptr<VarDecl> parseVarDef(bool isConst, Ty baseType, bool isGlobal);
    std::unique_ptr<VarDecl> parseFuncParam();

    std::unique_ptr<Block> parseBlock();
    std::unique_ptr<Stmt>  parseStmt();
    std::unique_ptr<Stmt>  parseIfStmt();
    std::unique_ptr<Stmt>  parseWhileStmt();
    std::unique_ptr<Stmt>  parseReturnStmt();
    std::unique_ptr<Stmt>  parseBreakStmt();
    std::unique_ptr<Stmt>  parseContinueStmt();
    std::unique_ptr<DeclStmt> parseLocalDecl();
    // Parses assign / exprstmt / empty stmt starting from a non-keyword token.
    std::unique_ptr<Stmt>  parseAssignOrExprStmt();

    std::unique_ptr<InitList> parseInitVal();

    // Expression precedence ladder.
    std::unique_ptr<Expr> parseExpr();         // AddExp top-level
    std::unique_ptr<Expr> parseLOr();
    std::unique_ptr<Expr> parseLAnd();
    std::unique_ptr<Expr> parseEq();
    std::unique_ptr<Expr> parseRel();
    std::unique_ptr<Expr> parseAdd();
    std::unique_ptr<Expr> parseMul();
    std::unique_ptr<Expr> parseUnary();
    std::unique_ptr<Expr> parsePrimary();
    std::unique_ptr<Expr> parseLValOrCall();
    std::unique_ptr<Expr> parseCond();

    Ty tokenToType(TokenKind k);
};

} // namespace sycc
