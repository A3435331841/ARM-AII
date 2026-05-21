#pragma once
#include "ast.h"
#include <unordered_map>
#include <vector>

namespace sema {

struct SymInfo {
    common::Type type;
    bool isConst = false;
    int32_t constVal = 0; // for const int
    bool isFunc = false;
    common::Type retType;
    std::vector<common::Type> paramTypes;
    std::vector<bool> paramIsArray;
};

class SemAnalyzer {
    struct Scope {
        std::unordered_map<std::string, SymInfo> vars;
        std::unordered_map<std::string, SymInfo> funcs;
        Scope* parent = nullptr;
    };
    std::vector<std::unique_ptr<Scope>> scopes;
    Scope* curScope = nullptr;
    ast::CompUnit* cu = nullptr;
    common::Type currentReturnType = common::voidTy();

    void enterScope();
    void leaveScope();
    SymInfo* lookupVar(const std::string& name);
    SymInfo* lookupFunc(const std::string& name);
    void declareVar(const std::string& name, const SymInfo& info);
    void declareFunc(const std::string& name, const SymInfo& info);

public:
    void analyze(ast::CompUnit& unit);

private:
    void injectRuntimeLib();
    void analyzeFunc(ast::FuncDef& fd);
    void analyzeDecls(std::vector<std::unique_ptr<ast::VarDecl>>& decls);
    void analyzeStmt(ast::Stmt& s);
    void analyzeBlock(ast::BlockStmt& b);
    common::Type analyzeExpr(ast::Expr& e);
    common::Type analyzeCond(ast::Expr& e); // same as analyzeExpr but marks context
    int32_t evalConstInt(ast::Expr& e);
    void checkReturnPaths(ast::BlockStmt& body, common::Type retType);
};

} // namespace sema
