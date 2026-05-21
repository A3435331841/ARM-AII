#include "Frontend/Parser.h"
#include "Common/Debug.h"
#include <cstdio>
#include <cstdlib>

namespace sycc {

Parser::Parser(Lexer& lex) : lex_(lex) { tok_ = lex_.next(); }

const Token& Parser::peek() { return lex_.peek(); }

Token Parser::consume() {
    Token t = tok_;
    tok_ = lex_.next();
    return t;
}

bool Parser::accept(TokenKind k) {
    if (tok_.kind == k) { consume(); return true; }
    return false;
}

Token Parser::expect(TokenKind k, const char* ctx) {
    if (tok_.kind != k) {
        fprintf(stderr, "parse error at %s:%d:%d: expected %s in %s, got '%s'\n",
                lex_.filename().c_str(), tok_.line, tok_.col,
                tokenKindName(k), ctx, tokenKindName(tok_.kind));
        std::exit(1);
    }
    return consume();
}

void Parser::error(const char* msg) {
    fprintf(stderr, "parse error at %s:%d:%d: %s (tok='%s')\n",
            lex_.filename().c_str(), tok_.line, tok_.col, msg, tokenKindName(tok_.kind));
    std::exit(1);
}

Ty Parser::tokenToType(TokenKind k) {
    switch (k) {
        case TokenKind::KwInt: return Ty::Int;
        case TokenKind::KwFloat: return Ty::Float;
        case TokenKind::KwVoid: return Ty::Void;
        default: error("expected type"); return Ty::Int;
    }
}

// CompUnit -> { Decl | FuncDef }
std::unique_ptr<CompUnit> Parser::parseCompUnit() {
    auto cu = std::make_unique<CompUnit>();
    while (tok_.kind != TokenKind::Eof) {
        auto d = parseTopDecl();
        if (d) cu->items.push_back(std::move(d));
    }
    return cu;
}

// Disambiguation: `const` => decl; otherwise BType ident LParen => funcDef,
// BType ident [..]... => varDecl, also 'void' ident '(' => funcDef.
std::unique_ptr<AstNode> Parser::parseTopDecl() {
    if (tok_.kind == TokenKind::KwConst) {
        consume();
        Ty base = tokenToType(tok_.kind); consume();
        auto declStmt = std::make_unique<DeclStmt>();
        std::vector<std::unique_ptr<VarDecl>> vs;
        parseVarDecls(vs, true, base, true);
        // Wrap as a tag-less compound: push each into top-level items.
        // But top-level wants AstNode; we return the first and push the rest...
        // Simpler: return a DeclStmt holding all, and CompUnit treats it as items.
        for (auto& v : vs) declStmt->decls.push_back(std::move(v));
        // Lift: push each VarDecl directly into compunit. Easier via a little hack:
        // Use a Block node? No. We'll just wrap as DeclStmt at top-level.
        return declStmt;
    }
    // 'void' marks a function only.
    if (tok_.kind == TokenKind::KwVoid) {
        Token t = consume();
        Token nameTok = expect(TokenKind::Ident, "function name");
        expect(TokenKind::LParen, "function parameter list");
        return parseFuncDef(Ty::Void, nameTok.text, t.line, t.col);
    }
    // 'int' / 'float' : could be var or func.
    if (tok_.kind == TokenKind::KwInt || tok_.kind == TokenKind::KwFloat) {
        Ty base = tokenToType(tok_.kind); Token t = consume();
        // Expect an ident next.
        if (tok_.kind != TokenKind::Ident) error("expected identifier after type");
        Token nameTok = consume();
        if (tok_.kind == TokenKind::LParen) {
            consume();
            return parseFuncDef(base, nameTok.text, t.line, t.col);
        }
        // Otherwise it's a var decl: re-inject nameTok into a manual var def path.
        // We'll parse this first def manually and then parseVarDecls-tail for the rest.
        auto firstDecl = [&]() -> std::unique_ptr<VarDecl> {
            auto vd = std::make_unique<VarDecl>();
            vd->isConst = false; vd->baseType = base; vd->isGlobal = true;
            vd->name = nameTok.text; vd->line = nameTok.line; vd->col = nameTok.col;
            while (accept(TokenKind::LBracket)) {
                auto e = parseExpr();
                expect(TokenKind::RBracket, "array dim");
                vd->dimExprs.push_back(std::move(e));
            }
            if (accept(TokenKind::Assign)) vd->init = parseInitVal();
            return vd;
        }();

        auto declStmt = std::make_unique<DeclStmt>();
        declStmt->decls.push_back(std::move(firstDecl));
        while (accept(TokenKind::Comma)) {
            declStmt->decls.push_back(parseVarDef(false, base, true));
        }
        expect(TokenKind::Semicolon, "var decl");
        return declStmt;
    }
    error("expected top-level declaration");
}

// Expects the opening '(' already consumed.
std::unique_ptr<FuncDecl> Parser::parseFuncDef(Ty retType, std::string name, int line, int col) {
    auto fn = std::make_unique<FuncDecl>();
    fn->retType = retType; fn->name = std::move(name);
    fn->line = line; fn->col = col;
    if (!check(TokenKind::RParen)) {
        fn->params.push_back(parseFuncParam());
        while (accept(TokenKind::Comma)) fn->params.push_back(parseFuncParam());
    }
    expect(TokenKind::RParen, "function parameter list");
    fn->body = parseBlock();
    return fn;
}

// FuncFParam -> BType Ident ['[' ']' { '[' Exp ']' }]
std::unique_ptr<VarDecl> Parser::parseFuncParam() {
    Ty base;
    if (tok_.kind == TokenKind::KwInt) { base = Ty::Int; consume(); }
    else if (tok_.kind == TokenKind::KwFloat) { base = Ty::Float; consume(); }
    else { error("expected int/float as parameter type"); }
    Token nameTok = expect(TokenKind::Ident, "parameter name");
    auto vd = std::make_unique<VarDecl>();
    vd->baseType = base; vd->name = nameTok.text;
    vd->line = nameTok.line; vd->col = nameTok.col;
    if (accept(TokenKind::LBracket)) {
        vd->firstDimEmpty = true;
        expect(TokenKind::RBracket, "array param first dim");
        while (accept(TokenKind::LBracket)) {
            auto e = parseExpr();
            expect(TokenKind::RBracket, "array param dim");
            vd->dimExprs.push_back(std::move(e));
        }
    }
    return vd;
}

void Parser::parseVarDecls(std::vector<std::unique_ptr<VarDecl>>& out,
                           bool isConst, Ty baseType, bool isGlobal) {
    out.push_back(parseVarDef(isConst, baseType, isGlobal));
    while (accept(TokenKind::Comma)) out.push_back(parseVarDef(isConst, baseType, isGlobal));
    expect(TokenKind::Semicolon, "declaration");
}

std::unique_ptr<VarDecl> Parser::parseVarDef(bool isConst, Ty baseType, bool isGlobal) {
    Token nameTok = expect(TokenKind::Ident, "variable name");
    auto vd = std::make_unique<VarDecl>();
    vd->isConst = isConst; vd->baseType = baseType; vd->isGlobal = isGlobal;
    vd->name = nameTok.text; vd->line = nameTok.line; vd->col = nameTok.col;
    while (accept(TokenKind::LBracket)) {
        auto e = parseExpr();
        expect(TokenKind::RBracket, "array dim");
        vd->dimExprs.push_back(std::move(e));
    }
    if (accept(TokenKind::Assign)) vd->init = parseInitVal();
    else if (isConst) error("const decl must have initializer");
    return vd;
}

std::unique_ptr<InitList> Parser::parseInitVal() {
    auto n = std::make_unique<InitList>();
    n->line = tok_.line; n->col = tok_.col;
    if (accept(TokenKind::LBrace)) {
        n->isList = true;
        if (!check(TokenKind::RBrace)) {
            n->children.push_back(parseInitVal());
            while (accept(TokenKind::Comma)) {
                if (check(TokenKind::RBrace)) break; // trailing comma tolerant
                n->children.push_back(parseInitVal());
            }
        }
        expect(TokenKind::RBrace, "init list");
    } else {
        n->isList = false;
        n->scalar = parseExpr();
    }
    return n;
}

// ---- Statements ----
std::unique_ptr<Block> Parser::parseBlock() {
    expect(TokenKind::LBrace, "block");
    auto b = std::make_unique<Block>();
    b->line = tok_.line; b->col = tok_.col;
    while (!check(TokenKind::RBrace) && !check(TokenKind::Eof)) {
        if (tok_.kind == TokenKind::KwInt || tok_.kind == TokenKind::KwFloat
            || tok_.kind == TokenKind::KwConst) {
            b->items.push_back(parseLocalDecl());
        } else {
            b->items.push_back(parseStmt());
        }
    }
    expect(TokenKind::RBrace, "block");
    return b;
}

std::unique_ptr<DeclStmt> Parser::parseLocalDecl() {
    auto ds = std::make_unique<DeclStmt>();
    bool isConst = accept(TokenKind::KwConst);
    Ty base;
    if (tok_.kind == TokenKind::KwInt) { base = Ty::Int; consume(); }
    else if (tok_.kind == TokenKind::KwFloat) { base = Ty::Float; consume(); }
    else error("expected int/float");
    parseVarDecls(ds->decls, isConst, base, false);
    return ds;
}

std::unique_ptr<Stmt> Parser::parseStmt() {
    switch (tok_.kind) {
        case TokenKind::LBrace:    return parseBlock();
        case TokenKind::KwIf:      return parseIfStmt();
        case TokenKind::KwWhile:   return parseWhileStmt();
        case TokenKind::KwReturn:  return parseReturnStmt();
        case TokenKind::KwBreak:   return parseBreakStmt();
        case TokenKind::KwContinue:return parseContinueStmt();
        case TokenKind::Semicolon: {
            consume();
            auto e = std::make_unique<ExprStmt>(); e->expr = nullptr;
            return e;
        }
        default: return parseAssignOrExprStmt();
    }
}

std::unique_ptr<Stmt> Parser::parseIfStmt() {
    Token t = consume();
    expect(TokenKind::LParen, "if condition");
    auto s = std::make_unique<IfStmt>();
    s->line = t.line; s->col = t.col;
    s->cond = parseCond();
    expect(TokenKind::RParen, "if condition");
    s->thenBr = parseStmt();
    if (accept(TokenKind::KwElse)) s->elseBr = parseStmt();
    return s;
}

std::unique_ptr<Stmt> Parser::parseWhileStmt() {
    Token t = consume();
    expect(TokenKind::LParen, "while condition");
    auto s = std::make_unique<WhileStmt>();
    s->line = t.line; s->col = t.col;
    s->cond = parseCond();
    expect(TokenKind::RParen, "while condition");
    s->body = parseStmt();
    return s;
}

std::unique_ptr<Stmt> Parser::parseReturnStmt() {
    Token t = consume();
    auto s = std::make_unique<ReturnStmt>();
    s->line = t.line; s->col = t.col;
    if (!check(TokenKind::Semicolon)) s->value = parseExpr();
    expect(TokenKind::Semicolon, "return");
    return s;
}

std::unique_ptr<Stmt> Parser::parseBreakStmt() {
    Token t = consume();
    expect(TokenKind::Semicolon, "break");
    auto s = std::make_unique<BreakStmt>();
    s->line = t.line; s->col = t.col;
    return s;
}

std::unique_ptr<Stmt> Parser::parseContinueStmt() {
    Token t = consume();
    expect(TokenKind::Semicolon, "continue");
    auto s = std::make_unique<ContinueStmt>();
    s->line = t.line; s->col = t.col;
    return s;
}

// assignOrExprStmt:
//   Exp ';'
//   LVal '=' Exp ';'
std::unique_ptr<Stmt> Parser::parseAssignOrExprStmt() {
    // Parse an expression first. If it is an LVal and the next token is '=',
    // reinterpret as assignment.
    auto expr = parseExpr();
    if (check(TokenKind::Assign)) {
        auto* lval = dyn_cast<LValExpr>(expr.get());
        if (!lval) error("left-hand side of '=' is not an lvalue");
        consume();
        auto rhs = parseExpr();
        expect(TokenKind::Semicolon, "assignment");
        auto st = std::make_unique<AssignStmt>();
        expr.release();
        st->lhs.reset(lval);
        st->rhs = std::move(rhs);
        st->line = lval->line; st->col = lval->col;
        return st;
    }
    expect(TokenKind::Semicolon, "expression statement");
    auto st = std::make_unique<ExprStmt>();
    st->expr = std::move(expr);
    return st;
}

// ---- Expressions ----
// Cond -> LOr
std::unique_ptr<Expr> Parser::parseCond() { return parseLOr(); }
// Exp -> AddExp  (SysY grammar rule)
std::unique_ptr<Expr> Parser::parseExpr() { return parseAdd(); }

std::unique_ptr<Expr> Parser::parseLOr() {
    auto lhs = parseLAnd();
    while (check(TokenKind::OrOr)) {
        consume();
        auto rhs = parseLAnd();
        auto b = std::make_unique<BinaryExpr>();
        b->op = BinOp::Or; b->lhs = std::move(lhs); b->rhs = std::move(rhs);
        b->line = b->lhs->line; b->col = b->lhs->col;
        lhs = std::move(b);
    }
    return lhs;
}
std::unique_ptr<Expr> Parser::parseLAnd() {
    auto lhs = parseEq();
    while (check(TokenKind::AndAnd)) {
        consume();
        auto rhs = parseEq();
        auto b = std::make_unique<BinaryExpr>();
        b->op = BinOp::And; b->lhs = std::move(lhs); b->rhs = std::move(rhs);
        b->line = b->lhs->line; b->col = b->lhs->col;
        lhs = std::move(b);
    }
    return lhs;
}
std::unique_ptr<Expr> Parser::parseEq() {
    auto lhs = parseRel();
    while (check(TokenKind::EqEq) || check(TokenKind::Ne)) {
        BinOp op = check(TokenKind::EqEq) ? BinOp::Eq : BinOp::Ne;
        consume();
        auto rhs = parseRel();
        auto b = std::make_unique<BinaryExpr>();
        b->op = op; b->lhs = std::move(lhs); b->rhs = std::move(rhs);
        b->line = b->lhs->line; b->col = b->lhs->col;
        lhs = std::move(b);
    }
    return lhs;
}
std::unique_ptr<Expr> Parser::parseRel() {
    auto lhs = parseAdd();
    while (check(TokenKind::Lt) || check(TokenKind::Le)
        || check(TokenKind::Gt) || check(TokenKind::Ge)) {
        BinOp op;
        switch (tok_.kind) {
            case TokenKind::Lt: op = BinOp::Lt; break;
            case TokenKind::Le: op = BinOp::Le; break;
            case TokenKind::Gt: op = BinOp::Gt; break;
            default: op = BinOp::Ge; break;
        }
        consume();
        auto rhs = parseAdd();
        auto b = std::make_unique<BinaryExpr>();
        b->op = op; b->lhs = std::move(lhs); b->rhs = std::move(rhs);
        b->line = b->lhs->line; b->col = b->lhs->col;
        lhs = std::move(b);
    }
    return lhs;
}
std::unique_ptr<Expr> Parser::parseAdd() {
    auto lhs = parseMul();
    while (check(TokenKind::Plus) || check(TokenKind::Minus)) {
        BinOp op = check(TokenKind::Plus) ? BinOp::Add : BinOp::Sub;
        consume();
        auto rhs = parseMul();
        auto b = std::make_unique<BinaryExpr>();
        b->op = op; b->lhs = std::move(lhs); b->rhs = std::move(rhs);
        b->line = b->lhs->line; b->col = b->lhs->col;
        lhs = std::move(b);
    }
    return lhs;
}
std::unique_ptr<Expr> Parser::parseMul() {
    auto lhs = parseUnary();
    while (check(TokenKind::Star) || check(TokenKind::Slash) || check(TokenKind::Percent)) {
        BinOp op = check(TokenKind::Star) ? BinOp::Mul
                   : check(TokenKind::Slash) ? BinOp::Div : BinOp::Mod;
        consume();
        auto rhs = parseUnary();
        auto b = std::make_unique<BinaryExpr>();
        b->op = op; b->lhs = std::move(lhs); b->rhs = std::move(rhs);
        b->line = b->lhs->line; b->col = b->lhs->col;
        lhs = std::move(b);
    }
    return lhs;
}
std::unique_ptr<Expr> Parser::parseUnary() {
    if (check(TokenKind::Plus) || check(TokenKind::Minus) || check(TokenKind::Not)) {
        UnOp op = check(TokenKind::Plus) ? UnOp::Plus
                 : check(TokenKind::Minus) ? UnOp::Neg : UnOp::Not;
        Token t = consume();
        auto u = std::make_unique<UnaryExpr>();
        u->op = op; u->operand = parseUnary();
        u->line = t.line; u->col = t.col;
        return u;
    }
    return parsePrimary();
}

std::unique_ptr<Expr> Parser::parsePrimary() {
    switch (tok_.kind) {
        case TokenKind::LParen: {
            consume();
            auto e = parseCond();        // inside parens we allow full cond expr
            expect(TokenKind::RParen, "parenthesized expression");
            return e;
        }
        case TokenKind::IntLit: {
            Token t = consume();
            auto e = std::make_unique<IntLitExpr>();
            e->value = t.intVal; e->constInt = t.intVal;
            e->line = t.line; e->col = t.col;
            return e;
        }
        case TokenKind::FloatLit: {
            Token t = consume();
            auto e = std::make_unique<FloatLitExpr>();
            e->value = t.floatVal; e->constFloat = t.floatVal;
            e->line = t.line; e->col = t.col;
            return e;
        }
        case TokenKind::StringLit: {
            Token t = consume();
            auto e = std::make_unique<StringLitExpr>();
            e->value = t.text;
            e->line = t.line; e->col = t.col;
            return e;
        }
        case TokenKind::Ident: return parseLValOrCall();
        default: error("expected expression");
    }
}

// Ident ( '(' [args] ')' | { '[' Exp ']' } )
std::unique_ptr<Expr> Parser::parseLValOrCall() {
    Token id = consume();
    if (accept(TokenKind::LParen)) {
        auto c = std::make_unique<CallExpr>();
        c->callee = id.text; c->line = id.line; c->col = id.col;
        if (!check(TokenKind::RParen)) {
            c->args.push_back(parseExpr());
            while (accept(TokenKind::Comma)) c->args.push_back(parseExpr());
        }
        expect(TokenKind::RParen, "call args");
        return c;
    }
    auto lv = std::make_unique<LValExpr>();
    lv->name = id.text; lv->line = id.line; lv->col = id.col;
    while (accept(TokenKind::LBracket)) {
        lv->indices.push_back(parseExpr());
        expect(TokenKind::RBracket, "array index");
    }
    return lv;
}

} // namespace sycc
