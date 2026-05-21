#pragma once

#include "Common/Types.h"
#include "Common/Casting.h"
#include <memory>
#include <string>
#include <vector>

namespace sycc {

// Primitive types.
enum class Ty { Int, Float, Void };

struct AstNode;
struct Decl; struct VarDecl; struct ConstDecl; struct FuncDecl;
struct Stmt; struct Block; struct AssignStmt; struct ExprStmt;
struct IfStmt; struct WhileStmt; struct BreakStmt; struct ContinueStmt;
struct ReturnStmt; struct DeclStmt; struct EmptyStmt;
struct Expr; struct BinaryExpr; struct UnaryExpr; struct CallExpr;
struct LValExpr; struct IntLitExpr; struct FloatLitExpr; struct StringLitExpr;
struct InitList;

// Base AST node kind (for isa<>/dyn_cast<>).
enum class NK {
    // Decls
    VarDecl, FuncDecl,
    // Stmts
    Block, AssignStmt, ExprStmt, IfStmt, WhileStmt, BreakStmt,
    ContinueStmt, ReturnStmt, DeclStmt, EmptyStmt,
    // Exprs
    BinaryExpr, UnaryExpr, CallExpr, LValExpr, IntLitExpr, FloatLitExpr,
    StringLitExpr, InitList,
};

struct AstNode {
    NK kind;
    int line = 0, col = 0;
    explicit AstNode(NK k) : kind(k) {}
    virtual ~AstNode() = default;
};

// ---- Expressions ----
struct Expr : AstNode {
    Ty type = Ty::Int;   // populated by sema
    bool isConst = false;
    int32_t constInt = 0;
    float constFloat = 0.0f;
    explicit Expr(NK k) : AstNode(k) {}
};

enum class BinOp { Add, Sub, Mul, Div, Mod, Lt, Le, Gt, Ge, Eq, Ne, And, Or };

struct BinaryExpr : Expr {
    BinOp op;
    std::unique_ptr<Expr> lhs, rhs;
    BinaryExpr() : Expr(NK::BinaryExpr) {}
    static bool classof(const AstNode* n) { return n->kind == NK::BinaryExpr; }
};

enum class UnOp { Plus, Neg, Not };

struct UnaryExpr : Expr {
    UnOp op;
    std::unique_ptr<Expr> operand;
    UnaryExpr() : Expr(NK::UnaryExpr) {}
    static bool classof(const AstNode* n) { return n->kind == NK::UnaryExpr; }
};

struct CallExpr : Expr {
    std::string callee;
    std::vector<std::unique_ptr<Expr>> args;
    CallExpr() : Expr(NK::CallExpr) {}
    static bool classof(const AstNode* n) { return n->kind == NK::CallExpr; }
};

// LVal: ident [ idx1 ] [ idx2 ] ...
struct LValExpr : Expr {
    std::string name;
    std::vector<std::unique_ptr<Expr>> indices;
    LValExpr() : Expr(NK::LValExpr) {}
    static bool classof(const AstNode* n) { return n->kind == NK::LValExpr; }
};

struct IntLitExpr : Expr {
    int32_t value = 0;
    IntLitExpr() : Expr(NK::IntLitExpr) { isConst = true; type = Ty::Int; }
    static bool classof(const AstNode* n) { return n->kind == NK::IntLitExpr; }
};

struct FloatLitExpr : Expr {
    float value = 0;
    FloatLitExpr() : Expr(NK::FloatLitExpr) { isConst = true; type = Ty::Float; }
    static bool classof(const AstNode* n) { return n->kind == NK::FloatLitExpr; }
};

struct StringLitExpr : Expr {
    std::string value;
    StringLitExpr() : Expr(NK::StringLitExpr) {}
    static bool classof(const AstNode* n) { return n->kind == NK::StringLitExpr; }
};

// Init list: either a single expr, or a brace-list.
struct InitList : Expr {
    bool isList = false;                              // true if `{ ... }`
    std::unique_ptr<Expr> scalar;                     // valid if !isList
    std::vector<std::unique_ptr<InitList>> children;  // valid if isList
    InitList() : Expr(NK::InitList) {}
    static bool classof(const AstNode* n) { return n->kind == NK::InitList; }
};

// ---- Statements ----
struct Stmt : AstNode {
    explicit Stmt(NK k) : AstNode(k) {}
};

struct Block : Stmt {
    std::vector<std::unique_ptr<AstNode>> items;  // DeclStmt or Stmt
    Block() : Stmt(NK::Block) {}
    static bool classof(const AstNode* n) { return n->kind == NK::Block; }
};

struct AssignStmt : Stmt {
    std::unique_ptr<LValExpr> lhs;
    std::unique_ptr<Expr> rhs;
    AssignStmt() : Stmt(NK::AssignStmt) {}
    static bool classof(const AstNode* n) { return n->kind == NK::AssignStmt; }
};

struct ExprStmt : Stmt {
    std::unique_ptr<Expr> expr;   // may be null for empty `;`
    ExprStmt() : Stmt(NK::ExprStmt) {}
    static bool classof(const AstNode* n) { return n->kind == NK::ExprStmt; }
};

struct IfStmt : Stmt {
    std::unique_ptr<Expr> cond;
    std::unique_ptr<Stmt> thenBr;
    std::unique_ptr<Stmt> elseBr;  // nullable
    IfStmt() : Stmt(NK::IfStmt) {}
    static bool classof(const AstNode* n) { return n->kind == NK::IfStmt; }
};

struct WhileStmt : Stmt {
    std::unique_ptr<Expr> cond;
    std::unique_ptr<Stmt> body;
    WhileStmt() : Stmt(NK::WhileStmt) {}
    static bool classof(const AstNode* n) { return n->kind == NK::WhileStmt; }
};

struct BreakStmt : Stmt {
    BreakStmt() : Stmt(NK::BreakStmt) {}
    static bool classof(const AstNode* n) { return n->kind == NK::BreakStmt; }
};

struct ContinueStmt : Stmt {
    ContinueStmt() : Stmt(NK::ContinueStmt) {}
    static bool classof(const AstNode* n) { return n->kind == NK::ContinueStmt; }
};

struct ReturnStmt : Stmt {
    std::unique_ptr<Expr> value;   // nullable
    ReturnStmt() : Stmt(NK::ReturnStmt) {}
    static bool classof(const AstNode* n) { return n->kind == NK::ReturnStmt; }
};

// DeclStmt wraps one or more VarDecls (from `int a, b = 3;` etc.)
struct DeclStmt : Stmt {
    std::vector<std::unique_ptr<VarDecl>> decls;
    DeclStmt() : Stmt(NK::DeclStmt) {}
    static bool classof(const AstNode* n) { return n->kind == NK::DeclStmt; }
};

// ---- Declarations ----
struct Decl : AstNode {
    explicit Decl(NK k) : AstNode(k) {}
};

// Variable / constant declaration.
// A single Ident { '[' ConstExp ']' }  ( '=' InitVal )? combined.
struct VarDecl : Decl {
    bool isConst = false;
    bool isGlobal = false;
    Ty baseType = Ty::Int;
    std::string name;
    // Dimension expressions (parsed). Sema evaluates to `dims` below.
    std::vector<std::unique_ptr<Expr>> dimExprs;
    std::vector<int32_t> dims;   // resolved dim lengths (post-sema)
    // For parameters: true if first dim is empty (pointer-like).
    bool firstDimEmpty = false;
    // Initializer tree (for globals and locals). For simple scalar, stored as scalar.
    std::unique_ptr<InitList> init;

    // Filled by sema:
    //   for const & global: flattened constant initializer values (row-major).
    //   size == total element count. For pure scalar this has 1 element.
    std::vector<int32_t> constIntInit;
    std::vector<float>   constFloatInit;
    // For global arrays: whether any element was explicitly non-zero.
    bool hasNonZeroInit = false;

    // For local (non-const) arrays: per-slot initializer expressions (row-major).
    // Empty entries mean "zero-init".
    std::vector<Expr*> slotInitExprs;

    VarDecl() : Decl(NK::VarDecl) {}
    static bool classof(const AstNode* n) { return n->kind == NK::VarDecl; }

    bool isArray() const { return !dimExprs.empty() || firstDimEmpty; }
    int64_t totalElems() const {
        int64_t r = 1;
        for (auto d : dims) { if (d < 0) return -1; r *= d; }
        return r;
    }
};

// Function declaration / definition (both; body may be null for pure decls).
struct FuncDecl : Decl {
    Ty retType = Ty::Void;
    std::string name;
    std::vector<std::unique_ptr<VarDecl>> params;
    std::unique_ptr<Block> body;  // null for runtime-library declarations
    bool isRuntime = false;
    FuncDecl() : Decl(NK::FuncDecl) {}
    static bool classof(const AstNode* n) { return n->kind == NK::FuncDecl; }
};

// Compilation unit: global decls and function defs in source order.
struct CompUnit {
    std::vector<std::unique_ptr<AstNode>> items;  // VarDecl* (global) or FuncDecl*
};

} // namespace sycc
