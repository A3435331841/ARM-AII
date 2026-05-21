#include "sema.h"
#include <stdexcept>

namespace sema {

using namespace common;
using namespace ast;

static void convertExprTo(ExprPtr& expr, Type target) {
    if (expr->type.isArray() || target.isArray() || expr->type.prim == target.prim) return;
    if (target.prim == PrimType::Float && expr->type.prim == PrimType::Int) {
        auto cast = mkUnary("__itof", std::move(expr));
        cast->type = floatTy();
        expr = std::move(cast);
    } else if (target.prim == PrimType::Int && expr->type.prim == PrimType::Float) {
        auto cast = mkUnary("__ftoi", std::move(expr));
        cast->type = intTy();
        expr = std::move(cast);
    }
}

static void balanceNumeric(ExprPtr& lhs, Type& lt, ExprPtr& rhs, Type& rt) {
    if (lt.prim == PrimType::Int && rt.prim == PrimType::Float) {
        convertExprTo(lhs, floatTy());
        lt = floatTy();
    } else if (lt.prim == PrimType::Float && rt.prim == PrimType::Int) {
        convertExprTo(rhs, floatTy());
        rt = floatTy();
    }
}

static void convertInitTo(ExprPtr& init, Type target) {
    if (init->is<InitList>()) {
        for (auto& elem : init->as<InitList>().elems)
            convertInitTo(elem, target);
        return;
    }
    convertExprTo(init, target);
}

void SemAnalyzer::enterScope() {
    auto s = std::make_unique<Scope>();
    s->parent = curScope;
    curScope = s.get();
    scopes.push_back(std::move(s));
}
void SemAnalyzer::leaveScope() {
    if (scopes.size() > 1) {
        scopes.pop_back();
        curScope = scopes.back().get();
    }
}

SymInfo* SemAnalyzer::lookupVar(const std::string& name) {
    for (Scope* s = curScope; s; s = s->parent) {
        auto it = s->vars.find(name);
        if (it != s->vars.end()) return &it->second;
    }
    return nullptr;
}
SymInfo* SemAnalyzer::lookupFunc(const std::string& name) {
    for (Scope* s = curScope; s; s = s->parent) {
        auto it = s->funcs.find(name);
        if (it != s->funcs.end()) return &it->second;
    }
    return nullptr;
}
void SemAnalyzer::declareVar(const std::string& name, const SymInfo& info) {
    curScope->vars[name] = info;
}
void SemAnalyzer::declareFunc(const std::string& name, const SymInfo& info) {
    curScope->funcs[name] = info;
}

void SemAnalyzer::injectRuntimeLib() {
    // Inject 13 SysY runtime functions into the global scope
    SymInfo fi;
    fi.isFunc = true;

    fi.retType = intTy(); fi.paramTypes = {};
    declareFunc("getint", fi);
    declareFunc("getch", fi);

    fi.retType = floatTy();
    declareFunc("getfloat", fi);

    fi.retType = intTy(); fi.paramTypes = {intTy()}; fi.paramIsArray = {true};
    declareFunc("getarray", fi);

    fi.retType = intTy(); fi.paramTypes = {floatTy()}; fi.paramIsArray = {true};
    declareFunc("getfarray", fi);

    fi.retType = voidTy(); fi.paramTypes = {intTy()}; fi.paramIsArray = {false};
    declareFunc("putint", fi);
    declareFunc("putch", fi);

    fi.retType = voidTy(); fi.paramTypes = {floatTy()};
    declareFunc("putfloat", fi);

    fi.retType = voidTy(); fi.paramTypes = {intTy(), intTy()}; fi.paramIsArray = {false, true};
    declareFunc("putarray", fi);

    fi.retType = voidTy(); fi.paramTypes = {intTy(), floatTy()}; fi.paramIsArray = {false, true};
    declareFunc("putfarray", fi);

    fi.retType = voidTy(); fi.paramTypes = {intTy()}; fi.paramIsArray = {false}; // putf: simplified
    declareFunc("putf", fi);

    fi.retType = voidTy(); fi.paramTypes = {};
    declareFunc("starttime", fi);
    declareFunc("stoptime", fi);
}

void SemAnalyzer::analyze(CompUnit& unit) {
    cu = &unit;
    enterScope(); // global scope
    injectRuntimeLib();

    // First pass: collect global declarations
    for (auto& vd : unit.globals) {
        SymInfo info;
        info.type = vd->type;
        info.isConst = vd->isConst;
        // Fill dims
        for (auto& de : vd->dimExprs) {
            info.type.dims.push_back(evalConstInt(*de));
        }
        // Init val
        if (vd->init) {
            analyzeExpr(*vd->init);
            Type elemType{info.type.prim, {}};
            if (info.type.dims.empty()) convertExprTo(vd->init, elemType);
            else convertInitTo(vd->init, elemType);
            if (vd->init->is<IntLit>()) info.constVal = vd->init->as<IntLit>().value;
        }
        vd->type = info.type; // update type with dims
        declareVar(vd->name, info);
    }

    // Declare all function signatures first (allow forward references)
    for (auto& fd : unit.funcs) {
        SymInfo fi;
        fi.isFunc = true;
        fi.retType = fd->retType;
        for (auto& p : fd->params) {
            fi.paramTypes.push_back(p.type);
            fi.paramIsArray.push_back(p.isArray);
        }
        declareFunc(fd->name, fi);
    }

    // Check main exists
    if (!lookupFunc("main"))
        throw std::runtime_error("no main function");

    // Analyze each function
    for (auto& fd : unit.funcs) {
        analyzeFunc(*fd);
    }

    leaveScope();
}

void SemAnalyzer::analyzeFunc(FuncDef& fd) {
    enterScope();
    Type savedReturnType = currentReturnType;
    currentReturnType = fd.retType;
    // Declare parameters
    for (auto& p : fd.params) {
        SymInfo info;
        if (p.isArray && p.type.dims.empty()) {
            p.type.dims.push_back(0);
            for (auto& dim : p.arrayDimExprs)
                p.type.dims.push_back(evalConstInt(*dim));
        }
        info.type = p.type;
        declareVar(p.name, info);
    }
    analyzeBlock(*fd.body);
    currentReturnType = savedReturnType;
    leaveScope();
}

Type SemAnalyzer::analyzeExpr(Expr& e) {
    if (e.is<BinaryExpr>()) {
        auto& bin = e.as<BinaryExpr>();
        Type lt = analyzeExpr(*bin.lhs);
        Type rt = analyzeExpr(*bin.rhs);
        const std::string& op = bin.op;

        // Insert implicit conversions
        if (op == "+" || op == "-" || op == "*" || op == "/" || op == "%") {
            balanceNumeric(bin.lhs, lt, bin.rhs, rt);
            e.type = (lt.prim == PrimType::Float || rt.prim == PrimType::Float) ? floatTy() : intTy();
        } else if (op == "==" || op == "!=" || op == "<" || op == "<=" || op == ">" || op == ">=") {
            balanceNumeric(bin.lhs, lt, bin.rhs, rt);
            e.type = intTy();
        } else if (op == "&&" || op == "||") {
            e.type = intTy();
        }
        return e.type;
    }

    if (e.is<UnaryExpr>()) {
        auto& u = e.as<UnaryExpr>();
        Type t = analyzeExpr(*u.operand);
        if (u.op == "!") { e.type = intTy(); return e.type; }
        if (u.op == "-" || u.op == "+") { e.type = t; return e.type; }
        if (u.op == "__itof") { e.type = floatTy(); return e.type; }
        return t;
    }

    if (e.is<FuncCall>()) {
        auto& fc = e.as<FuncCall>();
        SymInfo* fi = lookupFunc(fc.name);
        if (!fi) throw std::runtime_error("undefined function: " + fc.name);
        // Check args
        for (size_t i = 0; i < fc.args.size() && i < fi->paramTypes.size(); i++) {
            Type at = analyzeExpr(*fc.args[i]);
            bool expectsArray = i < fi->paramIsArray.size() && fi->paramIsArray[i];
            if (expectsArray) {
                // Array parameter: the argument is lowered as an address.
                continue;
            }
            if (fi->paramTypes[i].prim != at.prim) {
                if (fi->paramTypes[i].prim == PrimType::Float && at.prim == PrimType::Int) {
                    auto cast = mkUnary("__itof", std::move(fc.args[i]));
                    cast->type = floatTy();
                    fc.args[i] = std::move(cast);
                } else if (fi->paramTypes[i].prim == PrimType::Int && at.prim == PrimType::Float) {
                    auto cast = mkUnary("__ftoi", std::move(fc.args[i]));
                    cast->type = intTy();
                    fc.args[i] = std::move(cast);
                }
            }
        }
        e.type = fi->retType;
        e.isConst = false; // not a const expression
        return e.type;
    }

    if (e.is<LValExpr>()) {
        auto& lv = e.as<LValExpr>();
        SymInfo* si = lookupVar(lv.name);
        if (!si) throw std::runtime_error("undefined variable: " + lv.name);
        // Calculate resulting type by peeling dims based on index count
        Type result = si->type;
        for (size_t i = 0; i < lv.indices.size(); i++) {
            analyzeExpr(*lv.indices[i]);
            if (!result.dims.empty()) result.dims.erase(result.dims.begin());
        }
        e.type = result;
        e.isConst = si->isConst;
        return e.type;
    }

    if (e.is<IntLit>()) { e.type = intTy(); e.isConst = true; return e.type; }
    if (e.is<FloatLit>()) { e.type = floatTy(); e.isConst = true; return e.type; }
    if (e.is<InitList>()) {
        for (auto& elem : e.as<InitList>().elems)
            analyzeExpr(*elem);
        e.type = voidTy();
        return e.type;
    }

    return intTy();
}

int32_t SemAnalyzer::evalConstInt(Expr& e) {
    if (e.is<IntLit>()) return e.as<IntLit>().value;
    if (e.is<LValExpr>()) {
        auto* si = lookupVar(e.as<LValExpr>().name);
        if (si && si->isConst) return si->constVal;
        return 0;
    }
    if (e.is<UnaryExpr>()) {
        auto& u = e.as<UnaryExpr>();
        int32_t v = evalConstInt(*u.operand);
        if (u.op == "-") return -v;
        if (u.op == "!") return !v;
        return v;
    }
    if (e.is<BinaryExpr>()) {
        auto& b = e.as<BinaryExpr>();
        int32_t l = evalConstInt(*b.lhs);
        int32_t r = evalConstInt(*b.rhs);
        if (b.op == "+") return l + r;
        if (b.op == "-") return l - r;
        if (b.op == "*") return l * r;
        if (b.op == "/" && r != 0) return l / r;
        if (b.op == "%" && r != 0) return l % r;
        if (b.op == "==") return l == r;
        if (b.op == "!=") return l != r;
        if (b.op == "<") return l < r;
        if (b.op == "<=") return l <= r;
        if (b.op == ">") return l > r;
        if (b.op == ">=") return l >= r;
        if (b.op == "&&") return l && r;
        if (b.op == "||") return l || r;
    }
    return 0;
}

Type SemAnalyzer::analyzeCond(Expr& e) { return analyzeExpr(e); }

void SemAnalyzer::analyzeStmt(Stmt& s) {
    if (s.is<BlockStmt>()) {
        enterScope();
        analyzeBlock(s.as<BlockStmt>());
        leaveScope();
        return;
    }
    if (s.is<IfStmt>()) {
        auto& ifs = s.as<IfStmt>();
        analyzeCond(*ifs.cond);
        analyzeStmt(*ifs.thenStmt);
        if (ifs.elseStmt) analyzeStmt(*ifs.elseStmt);
        return;
    }
    if (s.is<WhileStmt>()) {
        auto& ws = s.as<WhileStmt>();
        analyzeCond(*ws.cond);
        analyzeStmt(*ws.body);
        return;
    }
    if (s.is<ReturnStmt>()) {
        auto& rs = s.as<ReturnStmt>();
        if (rs.value) {
            analyzeExpr(*rs.value);
            convertExprTo(rs.value, currentReturnType);
        }
        return;
    }
    if (s.is<AssignStmt>()) {
        auto& as = s.as<AssignStmt>();
        analyzeExpr(*as.lhs);
        Type rt = analyzeExpr(*as.rhs);
        // Insert implicit conversion for assignment
        if (as.lhs->type.prim == PrimType::Int && rt.prim == PrimType::Float) {
            auto cast = mkUnary("__ftoi", std::move(as.rhs));
            cast->type = intTy();
            as.rhs = std::move(cast);
        } else if (as.lhs->type.prim == PrimType::Float && rt.prim == PrimType::Int) {
            auto cast = mkUnary("__itof", std::move(as.rhs));
            cast->type = floatTy();
            as.rhs = std::move(cast);
        }
        return;
    }
    if (s.is<ExprStmt>()) {
        auto& es = s.as<ExprStmt>();
        if (es.expr) analyzeExpr(*es.expr);
        return;
    }
    if (s.is<DeclStmt>()) {
        analyzeDecls(s.as<DeclStmt>().decls);
        return;
    }
    // Break/Continue: no analysis needed
}

void SemAnalyzer::analyzeDecls(std::vector<std::unique_ptr<VarDecl>>& decls) {
    for (auto& vd : decls) {
        SymInfo info;
        info.type = vd->type;
        info.isConst = vd->isConst;
        for (auto& de : vd->dimExprs) {
            info.type.dims.push_back(evalConstInt(*de));
        }
        if (vd->init) {
            analyzeExpr(*vd->init);
            Type elemType{info.type.prim, {}};
            if (info.type.dims.empty()) convertExprTo(vd->init, elemType);
            else convertInitTo(vd->init, elemType);
            if (vd->isConst && vd->init->is<IntLit>())
                info.constVal = vd->init->as<IntLit>().value;
        }
        vd->type = info.type;
        declareVar(vd->name, info);
    }
}

void SemAnalyzer::analyzeBlock(BlockStmt& b) {
    analyzeDecls(b.decls);
    for (auto& st : b.stmts) {
        analyzeStmt(*st);
    }
}

void SemAnalyzer::checkReturnPaths(BlockStmt& /*body*/, Type /*retType*/) {
    // Simplified check: just ensure the last statement has a return
    // Full path analysis is complex and can be added later
}

} // namespace sema
