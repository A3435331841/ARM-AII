#pragma once

#include "Frontend/AST.h"
#include <optional>
#include <string>
#include <unordered_map>
#include <vector>

namespace sycc {

struct SymInfo {
    enum class Kind { Var, Const, Func, Param };
    Kind kind;
    Ty type;
    VarDecl* decl = nullptr;     // for Var/Const/Param
    FuncDecl* funcDecl = nullptr; // for Func
};

class Sema {
public:
    Sema() = default;
    void analyze(CompUnit& cu);

    // Find top-level function. Returns nullptr if not found.
    FuncDecl* findFunc(const std::string& name) const {
        auto it = funcs_.find(name);
        return it == funcs_.end() ? nullptr : it->second;
    }

    const std::vector<FuncDecl*>& runtimeDecls() const { return runtime_; }

private:
    // Scope stack of symbol maps.
    std::vector<std::unordered_map<std::string, SymInfo>> scopes_;
    std::unordered_map<std::string, FuncDecl*> funcs_;
    std::vector<FuncDecl*> runtime_;
    FuncDecl* curFunc_ = nullptr;
    int loopDepth_ = 0;

    void enterScope() { scopes_.emplace_back(); }
    void leaveScope() { scopes_.pop_back(); }
    SymInfo* lookup(const std::string& name);
    void declare(const std::string& name, SymInfo info);

    void addRuntimeFuncs(CompUnit& cu);
    void visitTopItem(AstNode* n);
    void visitFunc(FuncDecl& f);
    void visitBlock(Block& b);
    void visitStmt(AstNode* s);
    void visitVarDecl(VarDecl& v, bool isGlobal);
    void visitExpr(Expr& e);
    void visitLVal(LValExpr& lv);
    void visitCall(CallExpr& c);

    // Evaluate constant int / float. Returns nullopt if non-const.
    std::optional<int32_t> evalConstInt(Expr& e);
    std::optional<float>   evalConstFloat(Expr& e);

    // Flatten an init list into row-major flat array.
    // For int arrays (baseType Int) stores into outInt; for float into outFloat.
    // Missing trailing elements are zero-filled.
    void flattenInit(InitList* il, const std::vector<int32_t>& dims, int depth,
                     int baseOffset, Ty ty,
                     std::vector<int32_t>& outInt,
                     std::vector<float>& outFloat,
                     bool& hasNonZero);

    // v2: flatten into VarDecl's slotInitExprs and constInt/FloatInit (zero if const-foldable).
    void flattenInitV2(InitList* il, const std::vector<int32_t>& dims, int depth,
                       int baseOffset, VarDecl& v);

    [[noreturn]] void error(const AstNode& at, const std::string& msg);
};

} // namespace sycc
