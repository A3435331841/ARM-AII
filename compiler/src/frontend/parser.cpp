#include "parser.h"
#include <stdexcept>

namespace parser {

using namespace common;
using namespace ast;

void Parser::error(const std::string& msg) {
    auto t = peek();
    throw std::runtime_error("Line " + std::to_string(t.line) + ": " + msg);
}

Token Parser::expect(TokenKind k, const char* ctx) {
    if (peek().kind != k) error(std::string("expected ") + ctx);
    return advance();
}

// === Expressions (precedence climbing) ===

ExprPtr Parser::parsePrimary() {
    auto t = advance();
    switch (t.kind) {
        case TokenKind::IntConst:    return mkInt(t.intVal);
        case TokenKind::FloatConst:  return mkFloat(t.floatVal);
        case TokenKind::StringConst: return mkString(t.text);
        case TokenKind::Ident: {
            if (peek().kind == TokenKind::LParen) {
                // Function call
                advance(); // '('
                std::vector<ExprPtr> args;
                if (peek().kind != TokenKind::RParen) {
                    args.push_back(parseExpr());
                    while (match(TokenKind::Comma))
                        args.push_back(parseExpr());
                }
                expect(TokenKind::RParen, ")");
                return mkCall(t.text, std::move(args), isIntrinsic(t.text));
            }
            // LVal
            std::vector<ExprPtr> idx;
            while (peek().kind == TokenKind::LBracket) {
                advance();
                idx.push_back(parseExpr());
                expect(TokenKind::RBracket, "]");
            }
            return mkLVal(t.text, std::move(idx));
        }
        case TokenKind::LParen: {
            auto e = parseExpr();
            expect(TokenKind::RParen, ")");
            return e;
        }
        default: error("unexpected token in primary: " + t.text); return nullptr;
    }
}

ExprPtr Parser::parseUnary() {
    TokenKind k = peek().kind;
    if (k == TokenKind::Plus || k == TokenKind::Minus || k == TokenKind::Not) {
        std::string op;
        if (k == TokenKind::Plus)  op = "+";
        if (k == TokenKind::Minus) op = "-";
        if (k == TokenKind::Not)   op = "!";
        advance();
        return mkUnary(op, parseUnary());
    }
    return parsePrimary();
}

ExprPtr Parser::parseMul() {
    auto lhs = parseUnary();
    while (true) {
        auto k = peek().kind;
        if (k == TokenKind::Star || k == TokenKind::Slash || k == TokenKind::Percent) {
            std::string op;
            if (k == TokenKind::Star) op = "*";
            if (k == TokenKind::Slash) op = "/";
            if (k == TokenKind::Percent) op = "%";
            advance();
            lhs = mkBin(op, std::move(lhs), parseUnary());
        } else break;
    }
    return lhs;
}

ExprPtr Parser::parseAdd() {
    auto lhs = parseMul();
    while (true) {
        auto k = peek().kind;
        if (k == TokenKind::Plus || k == TokenKind::Minus) {
            std::string op = (k == TokenKind::Plus) ? "+" : "-";
            advance();
            lhs = mkBin(op, std::move(lhs), parseMul());
        } else break;
    }
    return lhs;
}

ExprPtr Parser::parseRel() {
    auto lhs = parseAdd();
    while (true) {
        auto k = peek().kind;
        if (k == TokenKind::Less || k == TokenKind::LessEq ||
            k == TokenKind::Greater || k == TokenKind::GreaterEq) {
            std::string op;
            if (k == TokenKind::Less) op = "<";
            else if (k == TokenKind::LessEq) op = "<=";
            else if (k == TokenKind::Greater) op = ">";
            else op = ">=";
            advance();
            lhs = mkBin(op, std::move(lhs), parseAdd());
        } else break;
    }
    return lhs;
}

ExprPtr Parser::parseEq() {
    auto lhs = parseRel();
    while (true) {
        auto k = peek().kind;
        if (k == TokenKind::EqEq || k == TokenKind::NotEq) {
            std::string op = (k == TokenKind::EqEq) ? "==" : "!=";
            advance();
            lhs = mkBin(op, std::move(lhs), parseRel());
        } else break;
    }
    return lhs;
}

ExprPtr Parser::parseLAnd() {
    auto lhs = parseEq();
    while (match(TokenKind::AndAnd))
        lhs = mkBin("&&", std::move(lhs), parseEq());
    return lhs;
}

ExprPtr Parser::parseLOr() {
    auto lhs = parseLAnd();
    while (match(TokenKind::OrOr))
        lhs = mkBin("||", std::move(lhs), parseLAnd());
    return lhs;
}

ExprPtr Parser::parseExpr() { return parseLOr(); }

ExprPtr Parser::parseInitVal() {
    if (peek().kind == TokenKind::LBrace) {
        // Array init: { ... }
        advance();
        std::vector<ExprPtr> elems;
        if (peek().kind != TokenKind::RBrace) {
            elems.push_back(parseInitVal());
            while (match(TokenKind::Comma))
                elems.push_back(parseInitVal());
        }
        expect(TokenKind::RBrace, "}");
        return mkInitList(std::move(elems));
    }
    return parseExpr();
}

// === Statements ===

StmtPtr Parser::parseBlock() {
    expect(TokenKind::LBrace, "{");
    auto b = std::make_unique<Stmt>();
    BlockStmt block;
    while (peek().kind != TokenKind::RBrace && peek().kind != TokenKind::Eof) {
        auto k = peek().kind;
        if (k == TokenKind::KW_const || k == TokenKind::KW_int || k == TokenKind::KW_float) {
            bool hasConst = match(TokenKind::KW_const);
            auto vds = parseVarDecl(hasConst);
            auto declStmt = std::make_unique<Stmt>();
            declStmt->v = DeclStmt{std::move(vds)};
            block.stmts.push_back(std::move(declStmt));
        } else {
            block.stmts.push_back(parseStmt());
        }
    }
    expect(TokenKind::RBrace, "}");
    b->v = std::move(block);
    return b;
}

StmtPtr Parser::parseIf() {
    advance(); // if
    expect(TokenKind::LParen, "(");
    auto cond = parseExpr();
    expect(TokenKind::RParen, ")");
    auto thenS = parseStmt();
    StmtPtr elseS;
    if (match(TokenKind::KW_else))
        elseS = parseStmt();
    auto s = std::make_unique<Stmt>();
    s->v = IfStmt{std::move(cond), std::move(thenS), std::move(elseS)};
    return s;
}

StmtPtr Parser::parseWhile() {
    advance(); // while
    expect(TokenKind::LParen, "(");
    auto cond = parseExpr();
    expect(TokenKind::RParen, ")");
    auto s = std::make_unique<Stmt>();
    s->v = WhileStmt{std::move(cond), parseStmt()};
    return s;
}

StmtPtr Parser::parseReturn() {
    advance(); // return
    ExprPtr val = nullptr;
    if (peek().kind != TokenKind::Semi)
        val = parseExpr();
    expect(TokenKind::Semi, ";");
    auto s = std::make_unique<Stmt>();
    s->v = ReturnStmt{std::move(val)};
    return s;
}

StmtPtr Parser::parseStmt() {
    auto k = peek().kind;
    if (k == TokenKind::LBrace) return parseBlock();
    if (k == TokenKind::KW_if) return parseIf();
    if (k == TokenKind::KW_while) return parseWhile();
    if (k == TokenKind::KW_return) return parseReturn();
    if (k == TokenKind::KW_break) {
        advance(); expect(TokenKind::Semi, ";");
        auto s = std::make_unique<Stmt>(); s->v = BreakStmt{}; return s;
    }
    if (k == TokenKind::KW_continue) {
        advance(); expect(TokenKind::Semi, ";");
        auto s = std::make_unique<Stmt>(); s->v = ContinueStmt{}; return s;
    }
    if (k == TokenKind::Semi) {
        advance(); auto s = std::make_unique<Stmt>(); s->v = ExprStmt{nullptr}; return s;
    }

    // Assignment or expression statement
    auto lhs = parseExpr();
    if (peek().kind == TokenKind::Assign) {
        advance();
        auto rhs = parseExpr();
        expect(TokenKind::Semi, ";");
        auto s = std::make_unique<Stmt>();
        s->v = AssignStmt{std::move(lhs), std::move(rhs)};
        return s;
    }
    expect(TokenKind::Semi, ";");
    auto s = std::make_unique<Stmt>();
    s->v = ExprStmt{std::move(lhs)};
    return s;
}

// === Declarations ===

ParamDecl Parser::parseParam() {
    TokenKind bt = advance().kind; // int or float
    std::string name = expect(TokenKind::Ident, "ident").text;
    ParamDecl p;
    p.type = (bt == TokenKind::KW_int) ? intTy() : floatTy();
    p.name = name;
    if (match(TokenKind::LBracket)) {
        p.isArray = true;
        expect(TokenKind::RBracket, "]");
        // subsequent dimensions
        while (peek().kind == TokenKind::LBracket) {
            advance();
            p.arrayDimExprs.push_back(parseExpr());
            expect(TokenKind::RBracket, "]");
        }
    }
    return p;
}

std::vector<std::unique_ptr<VarDecl>> Parser::parseVarDecl(bool isConst) {
    TokenKind bt = advance().kind; // int or float
    std::vector<std::unique_ptr<VarDecl>> result;

    while (true) {
        auto vd = std::make_unique<VarDecl>();
        vd->isConst = isConst;
        vd->type = (bt == TokenKind::KW_int) ? intTy() : floatTy();

        auto name = expect(TokenKind::Ident, "ident").text;
        std::vector<ExprPtr> dims;
        while (peek().kind == TokenKind::LBracket) {
            advance();
            dims.push_back(parseExpr());
            expect(TokenKind::RBracket, "]");
        }

        ExprPtr init = nullptr;
        if (match(TokenKind::Assign)) {
            if (dims.empty())
                init = parseInitVal();
            else
                init = parseInitVal();
        }

        vd->name = name;
        vd->dimExprs = std::move(dims);
        vd->init = std::move(init);
        result.push_back(std::move(vd));

        if (!match(TokenKind::Comma)) break;
    }
    expect(TokenKind::Semi, ";");
    return result;
}

std::unique_ptr<FuncDef> Parser::parseFuncDef(Type retType, const std::string& name) {
    auto fd = std::make_unique<FuncDef>();
    fd->retType = retType;
    fd->name = name;
    expect(TokenKind::LParen, "(");
    if (peek().kind != TokenKind::RParen) {
        fd->params.push_back(parseParam());
        while (match(TokenKind::Comma))
            fd->params.push_back(parseParam());
    }
    expect(TokenKind::RParen, ")");
    auto block = parseBlock();
    fd->body = std::make_unique<BlockStmt>(std::move(block->as<BlockStmt>()));
    return fd;
}

CompUnit Parser::parse() {
    CompUnit cu;
    while (peek().kind != TokenKind::Eof) {
        bool isConst = match(TokenKind::KW_const);

        TokenKind typeTok = peek().kind;
        if (typeTok != TokenKind::KW_int && typeTok != TokenKind::KW_float && typeTok != TokenKind::KW_void) {
            error("expected type, got: " + peek().text);
        }
        Type retType;
        if (typeTok == TokenKind::KW_int)  retType = intTy();
        else if (typeTok == TokenKind::KW_float) retType = floatTy();
        else retType = voidTy();
        advance(); // consume type

        std::string name = expect(TokenKind::Ident, "identifier").text;

        if (peek().kind == TokenKind::LParen) {
            // Function: type ident (
            cu.funcs.push_back(parseFuncDef(retType, name));
        } else {
            // Global variable: type ident [dims] [= init] [, ident ...];
            while (true) {
                auto vd = std::make_unique<VarDecl>();
                vd->isConst = isConst;
                vd->type = retType;
                vd->isGlobal = true;
                if (name.empty()) {
                    name = expect(TokenKind::Ident, "identifier").text;
                }
                vd->name = name;
                while (peek().kind == TokenKind::LBracket) {
                    advance();
                    vd->dimExprs.push_back(parseExpr());
                    expect(TokenKind::RBracket, "]");
                }
                if (match(TokenKind::Assign))
                    vd->init = parseInitVal();
                cu.globals.push_back(std::move(vd));
                name = "";
                if (!match(TokenKind::Comma)) break;
            }
            expect(TokenKind::Semi, ";");
        }
    }
    return cu;
}

} // namespace parser
