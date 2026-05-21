#pragma once
#include "ir/hir.h"
#include "frontend/ast.h"
#include <unordered_map>
#include <unordered_set>
#include <functional>
#include <cstdint>

namespace hir {

class Builder {
    Function* func = nullptr;
    BasicBlock* curBB = nullptr;
    int nextReg = 1;
    int blockCounter = 0;
    std::unordered_map<std::string, int> locals; // local var name → alloca virtreg
    std::unordered_map<std::string, common::Type> localTypes;
    std::unordered_map<std::string, common::Type> globalTypes;
    std::unordered_map<std::string, int32_t> constInts;
    std::unordered_map<std::string, float> constFloats;
    std::unordered_set<std::string> arrayParams;
    std::vector<std::string> breakLabels;
    std::vector<std::string> continueLabels;

public:
    Module build(const ast::CompUnit& cu);

private:
    int newReg() { return nextReg++; }
    std::string newLabel(const std::string& prefix = "L");
    void emit(Instr i);
    int emitOp(Op op, int a, int b, common::Type t) {
        int r = newReg();
        Instr in; in.op = op; in.dest = r; in.args = {a, b}; in.type = t;
        emit(std::move(in)); return r;
    }
    int emitOp1(Op op, int a, common::Type t) {
        int r = newReg();
        Instr in; in.op = op; in.dest = r; in.args = {a}; in.type = t;
        emit(std::move(in)); return r;
    }

    void buildFunc(const ast::FuncDef& fd, Function& f);
    void buildBlock(const ast::BlockStmt& b);
    void buildDecls(const std::vector<std::unique_ptr<ast::VarDecl>>& decls);
    void buildStmt(const ast::Stmt& s);
    struct ShortCircuit { int resultReg; std::string endLabel; };
    ShortCircuit buildCond(const ast::Expr& e, const std::string& t, const std::string& f);
    int buildExpr(const ast::Expr& e);
    int buildLValAddr(const ast::Expr& e); // get address reg for LVal (for store)
    void flattenInit(const ast::Expr& init, const common::Type& type, std::vector<const ast::Expr*>& out);
    void flattenInitInto(const ast::Expr& init, const common::Type& type, size_t dim, int& cursor, std::vector<const ast::Expr*>& out);
    void emitArrayInit(int baseAddr, const common::Type& type, const ast::Expr& init);
    int emitIntConst(int32_t value);
    int32_t evalConstInt(const ast::Expr& expr) const;
    float evalConstFloat(const ast::Expr& expr) const;
    int32_t floatBits(float value) const;
    int strideElems(const common::Type& type, size_t dim) const;

    Module mod;
};

} // namespace hir
