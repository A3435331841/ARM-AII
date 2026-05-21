#pragma once
#include "ir/common.h"
#include <string>
#include <vector>
#include <memory>
#include <variant>

namespace ast {

struct Expr;
struct Stmt;
struct BlockItem;

using ExprPtr = std::unique_ptr<Expr>;
using StmtPtr = std::unique_ptr<Stmt>;

// === Expressions ===
struct BinaryExpr { std::string op; ExprPtr lhs; ExprPtr rhs; };
struct UnaryExpr  { std::string op; ExprPtr operand; };
struct FuncCall   { std::string name; std::vector<ExprPtr> args; bool isIntrinsic; };
struct LValExpr   { std::string name; std::vector<ExprPtr> indices; };
struct IntLit     { int32_t value; };
struct FloatLit   { float value; };
struct StringLit  { std::string value; };
struct InitList   { std::vector<ExprPtr> elems; };

using ExprVariant = std::variant<BinaryExpr, UnaryExpr, FuncCall, LValExpr, IntLit, FloatLit, StringLit, InitList>;

struct Expr {
    ExprVariant v;
    common::Type type; // set by sema
    bool isConst = false; // set by sema
    template<typename T> T& as() { return std::get<T>(v); }
    template<typename T> const T& as() const { return std::get<T>(v); }
    template<typename T> bool is() const { return std::holds_alternative<T>(v); }
};
struct FuncDef;
struct VarDecl;

inline ExprPtr mkBin(std::string op, ExprPtr l, ExprPtr r) {
    auto e = std::make_unique<Expr>();
    e->v = BinaryExpr{op, std::move(l), std::move(r)};
    return e;
}
inline ExprPtr mkUnary(std::string op, ExprPtr o) {
    auto e = std::make_unique<Expr>();
    e->v = UnaryExpr{op, std::move(o)};
    return e;
}
inline ExprPtr mkCall(std::string name, std::vector<ExprPtr> args, bool intr=false) {
    auto e = std::make_unique<Expr>();
    e->v = FuncCall{name, std::move(args), intr};
    return e;
}
inline ExprPtr mkLVal(std::string name, std::vector<ExprPtr> idx) {
    auto e = std::make_unique<Expr>();
    e->v = LValExpr{name, std::move(idx)};
    return e;
}
inline ExprPtr mkInt(int32_t v) {
    auto e = std::make_unique<Expr>();
    e->v = IntLit{v}; e->type = common::intTy(); e->isConst = true;
    return e;
}
inline ExprPtr mkFloat(float v) {
    auto e = std::make_unique<Expr>();
    e->v = FloatLit{v}; e->type = common::floatTy(); e->isConst = true;
    return e;
}
inline ExprPtr mkString(const std::string& s) {
    auto e = std::make_unique<Expr>();
    e->v = StringLit{s};
    return e;
}
inline ExprPtr mkInitList(std::vector<ExprPtr> elems) {
    auto e = std::make_unique<Expr>();
    e->v = InitList{std::move(elems)};
    e->type = common::voidTy();
    return e;
}

// === Statements ===
struct BlockStmt  { std::vector<std::unique_ptr<struct VarDecl>> decls; std::vector<StmtPtr> stmts; };
struct IfStmt     { ExprPtr cond; StmtPtr thenStmt; StmtPtr elseStmt; };
struct WhileStmt  { ExprPtr cond; StmtPtr body; };
struct ReturnStmt { ExprPtr value; }; // nullptr = void return
struct AssignStmt { ExprPtr lhs; ExprPtr rhs; };
struct ExprStmt   { ExprPtr expr; };
struct DeclStmt   { std::vector<std::unique_ptr<struct VarDecl>> decls; };
struct BreakStmt  {};
struct ContinueStmt{};

using StmtVariant = std::variant<BlockStmt, IfStmt, WhileStmt, ReturnStmt,
                                  AssignStmt, ExprStmt, DeclStmt, BreakStmt, ContinueStmt>;

struct Stmt {
    StmtVariant v;
    template<typename T> T& as() { return std::get<T>(v); }
    template<typename T> const T& as() const { return std::get<T>(v); }
    template<typename T> bool is() const { return std::holds_alternative<T>(v); }
};

// === Declarations ===
struct VarDecl {
    bool isConst;
    common::Type type; // base type, dims added by sema
    std::string name;
    std::vector<ExprPtr> dimExprs; // dimension expressions
    ExprPtr init; // can be nullptr
    bool isGlobal = false;
};

struct ParamDecl {
    common::Type type;
    std::string name;
    bool isArray = false;
    std::vector<ExprPtr> arrayDimExprs; // after the first []
};

struct FuncDef {
    common::Type retType;
    std::string name;
    std::vector<ParamDecl> params;
    std::unique_ptr<BlockStmt> body;
};

struct CompUnit {
    std::vector<std::unique_ptr<VarDecl>> globals;
    std::vector<std::unique_ptr<FuncDef>> funcs;
};

} // namespace ast
