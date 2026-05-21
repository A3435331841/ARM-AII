#include "hir_builder.h"
#include <stdexcept>
#include <cstring>

namespace hir {
using namespace common;
using namespace ast;

std::string Builder::newLabel(const std::string& p) { return p + std::to_string(blockCounter++); }
void Builder::emit(Instr i) { curBB->instrs.push_back(std::move(i)); }

static bool blockHasTerminator(const BasicBlock& block) {
    if (block.instrs.empty()) return false;
    Op tail = block.instrs.back().op;
    return tail == Op::Br || tail == Op::CondBr || tail == Op::Ret;
}

void Builder::buildFunc(const FuncDef& fd, Function& f) {
    func = &f; locals.clear(); localTypes.clear(); arrayParams.clear();
    f.name = fd.name; f.retType = fd.retType;
    f.blocks.push_back({"entry", {}, "", ""});
    curBB = &f.blocks.back();

    for (auto& p : fd.params) {
        f.paramTypes.push_back(p.type);
        int r = newReg();
        f.paramRegs.push_back(r);
        Instr al; al.op = Op::Alloca; al.dest = r; al.imm = 8;
        emit(std::move(al));
        locals[p.name] = r;
        localTypes[p.name] = p.type;
        if (p.isArray) arrayParams.insert(p.name);
    }
    buildBlock(*fd.body);
    if (!blockHasTerminator(*curBB)) {
        Instr r;
        r.op = Op::Ret;
        if (fd.retType.prim == PrimType::Int) {
            r.args = {emitIntConst(0)};
        } else if (fd.retType.prim == PrimType::Float) {
            int zero = newReg();
            Instr zi;
            zi.op = Op::FAdd;
            zi.dest = zero;
            zi.args = {};
            zi.fImm = 0.0f;
            zi.type = floatTy();
            emit(std::move(zi));
            r.args = {zero};
        }
        emit(std::move(r));
    }
}

void Builder::buildBlock(const BlockStmt& b) {
    auto savedLocals = locals;
    auto savedTypes = localTypes;
    buildDecls(b.decls);
    for (auto& st : b.stmts) {
        buildStmt(*st);
        if (blockHasTerminator(*curBB)) break;
    }
    locals = std::move(savedLocals);
    localTypes = std::move(savedTypes);
}

void Builder::buildDecls(const std::vector<std::unique_ptr<VarDecl>>& decls) {
    for (auto& vd : decls) {
        int sz = std::max(4, vd->type.flatSize() * 4);
        int r = newReg();
        Instr al; al.op = Op::Alloca; al.dest = r; al.imm = sz; al.type = vd->type;
        emit(std::move(al));
        locals[vd->name] = r;
        localTypes[vd->name] = vd->type;
        if (vd->init) {
            if (vd->type.dims.empty()) {
                int value = buildExpr(*vd->init);
                Instr st; st.op = Op::Store; st.args = {r, value}; st.type = vd->type;
                emit(std::move(st));
            } else {
                emitArrayInit(r, vd->type, *vd->init);
            }
        }
    }
}

#define NEWBLK(lbl) func->blocks.push_back({lbl, {}, "", ""}); curBB = &func->blocks.back()

void Builder::buildStmt(const Stmt& s) {
    if (s.is<BlockStmt>()) { buildBlock(s.as<BlockStmt>()); return; }
    if (s.is<IfStmt>()) {
        auto& ifs = s.as<IfStmt>();
        auto tL = newLabel("if.then");
        auto endL = newLabel("if.end");
        auto eL = ifs.elseStmt ? newLabel("if.else") : endL;
        buildCond(*ifs.cond, tL, eL);
        NEWBLK(tL);
        buildStmt(*ifs.thenStmt);
        bool thenFallsThrough = !blockHasTerminator(func->blocks.back());
        if (thenFallsThrough) {
            Instr br; br.op = Op::Br; br.label = endL; emit(std::move(br));
        }
        if (ifs.elseStmt) {
            NEWBLK(eL);
            buildStmt(*ifs.elseStmt);
            bool elseFallsThrough = !blockHasTerminator(func->blocks.back());
            if (elseFallsThrough) {
                Instr br; br.op = Op::Br; br.label = endL; emit(std::move(br));
            }
            if (thenFallsThrough || elseFallsThrough) {
                NEWBLK(endL);
            }
        } else {
            NEWBLK(endL);
        }
        return;
    }
    if (s.is<WhileStmt>()) {
        auto& ws = s.as<WhileStmt>();
        auto condL = newLabel("while.cond"), bodyL = newLabel("while.body"), endL = newLabel("while.end");
        Instr br; br.op = Op::Br; br.label = condL; emit(std::move(br));
        NEWBLK(condL);
        buildCond(*ws.cond, bodyL, endL);
        NEWBLK(bodyL);
        breakLabels.push_back(endL);
        continueLabels.push_back(condL);
        buildStmt(*ws.body);
        continueLabels.pop_back();
        breakLabels.pop_back();
        if (!blockHasTerminator(func->blocks.back())) {
            Instr br2; br2.op = Op::Br; br2.label = condL; emit(std::move(br2));
        }
        NEWBLK(endL);
        return;
    }
    if (s.is<ReturnStmt>()) {
        auto& rs = s.as<ReturnStmt>();
        Instr r; r.op = Op::Ret;
        if (rs.value) r.args = {buildExpr(*rs.value)};
        emit(std::move(r)); return;
    }
    if (s.is<AssignStmt>()) {
        auto& as = s.as<AssignStmt>();
        int rhs = buildExpr(*as.rhs);
        int addr = buildLValAddr(*as.lhs);
        Instr st; st.op = Op::Store; st.args = {addr, rhs}; st.type = as.lhs->type; emit(std::move(st));
        return;
    }
    if (s.is<ExprStmt>()) { auto& es = s.as<ExprStmt>(); if (es.expr) buildExpr(*es.expr); return; }
    if (s.is<DeclStmt>()) { buildDecls(s.as<DeclStmt>().decls); return; }
    if (s.is<BreakStmt>()) {
        if (breakLabels.empty()) throw std::runtime_error("break outside loop");
        Instr br; br.op = Op::Br; br.label = breakLabels.back(); emit(std::move(br));
        return;
    }
    if (s.is<ContinueStmt>()) {
        if (continueLabels.empty()) throw std::runtime_error("continue outside loop");
        Instr br; br.op = Op::Br; br.label = continueLabels.back(); emit(std::move(br));
        return;
    }
}

#undef NEWBLK

Builder::ShortCircuit Builder::buildCond(const Expr& e, const std::string& tL, const std::string& fL) {
    ShortCircuit sc;
    if (e.is<BinaryExpr>()) {
        auto& b = e.as<BinaryExpr>();
        if (b.op == "&&") {
            auto mL = newLabel("and.mid"); buildCond(*b.lhs, mL, fL);
            func->blocks.push_back({mL, {}, "", ""}); curBB = &func->blocks.back();
            buildCond(*b.rhs, tL, fL);
        } else if (b.op == "||") {
            auto mL = newLabel("or.mid"); buildCond(*b.lhs, tL, mL);
            func->blocks.push_back({mL, {}, "", ""}); curBB = &func->blocks.back();
            buildCond(*b.rhs, tL, fL);
        } else {
            int vr = buildExpr(e);
            Instr cb; cb.op = Op::CondBr; cb.args = {vr}; cb.label = tL; cb.strVal = fL; cb.type = e.type;
            emit(std::move(cb));
        }
    } else {
        int vr = buildExpr(e);
        Instr cb; cb.op = Op::CondBr; cb.args = {vr}; cb.label = tL; cb.strVal = fL; cb.type = e.type;
        emit(std::move(cb));
    }
    return sc;
}

int Builder::buildLValAddr(const Expr& e) {
    auto& lv = e.as<LValExpr>();
    auto it = locals.find(lv.name);
    int addr;
    common::Type baseType;
    if (it != locals.end()) {
        addr = it->second;
        baseType = localTypes[lv.name];
        if (arrayParams.count(lv.name)) {
            int r = newReg();
            Instr ld; ld.op = Op::Load; ld.dest = r; ld.args = {addr}; ld.type = baseType;
            emit(std::move(ld));
            addr = r;
        }
    }
    else {
        int r = newReg();
        Instr ga; ga.op = Op::GlobalAddr; ga.dest = r; ga.strVal = lv.name;
        emit(std::move(ga)); addr = r;
        baseType = globalTypes[lv.name];
    }
    for (size_t i = 0; i < lv.indices.size(); ++i) {
        int idx = buildExpr(*lv.indices[i]);
        int stride = strideElems(baseType, i);
        if (stride != 1)
            idx = emitOp(Op::Mul, idx, emitIntConst(stride), intTy());
        addr = emitOp(Op::GEP, addr, idx, intTy());
    }
    return addr;
}

int Builder::emitIntConst(int32_t value) {
    int r = newReg();
    Instr i; i.op = Op::Add; i.dest = r; i.args = {}; i.imm = value;
    emit(std::move(i));
    return r;
}

int Builder::strideElems(const Type& type, size_t dim) const {
    int stride = 1;
    for (size_t i = dim + 1; i < type.dims.size(); ++i)
        stride *= type.dims[i];
    return stride;
}

void Builder::flattenInit(const Expr& init, const Type& type, std::vector<const Expr*>& out) {
    out.assign(type.flatSize(), nullptr);
    int cursor = 0;
    flattenInitInto(init, type, 0, cursor, out);
}

void Builder::flattenInitInto(const Expr& init, const Type& type, size_t dim, int& cursor, std::vector<const Expr*>& out) {
    if (cursor >= static_cast<int>(out.size())) return;
    if (!init.is<InitList>()) {
        out[cursor++] = &init;
        return;
    }
    auto& list = init.as<InitList>();
    int subSize = 1;
    if (dim + 1 < type.dims.size())
        subSize = strideElems(type, dim);
    for (auto& elem : list.elems) {
        if (cursor >= static_cast<int>(out.size())) return;
        if (elem->is<InitList>()) {
            int start = cursor;
            flattenInitInto(*elem, type, dim + 1, cursor, out);
            cursor = start + subSize;
        } else {
            out[cursor++] = elem.get();
        }
    }
}

void Builder::emitArrayInit(int baseAddr, const Type& type, const Expr& init) {
    std::vector<const Expr*> elems;
    flattenInit(init, type, elems);
    bool hasImplicitZero = false;
    for (auto* elem : elems) {
        if (!elem) {
            hasImplicitZero = true;
            break;
        }
    }
    if (hasImplicitZero) {
        Instr zero;
        zero.op = Op::MemZero;
        zero.args = {baseAddr};
        zero.imm = type.flatSize() * 4;
        emit(std::move(zero));
    }
    for (size_t i = 0; i < elems.size(); ++i) {
        if (!elems[i]) continue;
        int idx = emitIntConst(static_cast<int32_t>(i));
        int addr = emitOp(Op::GEP, baseAddr, idx, intTy());
        int value = buildExpr(*elems[i]);
        Instr st; st.op = Op::Store; st.args = {addr, value}; st.type = type;
        emit(std::move(st));
    }
}

int32_t Builder::evalConstInt(const Expr& expr) const {
    if (expr.is<IntLit>()) return expr.as<IntLit>().value;
    if (expr.is<FloatLit>()) return static_cast<int32_t>(expr.as<FloatLit>().value);
    if (expr.is<LValExpr>()) {
        auto& name = expr.as<LValExpr>().name;
        auto iit = constInts.find(name);
        if (iit != constInts.end()) return iit->second;
        auto fit = constFloats.find(name);
        if (fit != constFloats.end()) return static_cast<int32_t>(fit->second);
        return 0;
    }
    if (expr.is<UnaryExpr>()) {
        auto& u = expr.as<UnaryExpr>();
        int32_t v = evalConstInt(*u.operand);
        if (u.op == "-") return -v;
        if (u.op == "!") return !v;
        return v;
    }
    if (expr.is<BinaryExpr>()) {
        auto& b = expr.as<BinaryExpr>();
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

float Builder::evalConstFloat(const Expr& expr) const {
    if (expr.is<FloatLit>()) return expr.as<FloatLit>().value;
    if (expr.is<IntLit>()) return static_cast<float>(expr.as<IntLit>().value);
    if (expr.is<LValExpr>()) {
        auto& name = expr.as<LValExpr>().name;
        auto fit = constFloats.find(name);
        if (fit != constFloats.end()) return fit->second;
        auto iit = constInts.find(name);
        if (iit != constInts.end()) return static_cast<float>(iit->second);
        return 0.0f;
    }
    if (expr.is<UnaryExpr>()) {
        auto& u = expr.as<UnaryExpr>();
        float v = evalConstFloat(*u.operand);
        if (u.op == "-") return -v;
        if (u.op == "!") return !v;
        return v;
    }
    if (expr.is<BinaryExpr>()) {
        auto& b = expr.as<BinaryExpr>();
        float l = evalConstFloat(*b.lhs);
        float r = evalConstFloat(*b.rhs);
        if (b.op == "+") return l + r;
        if (b.op == "-") return l - r;
        if (b.op == "*") return l * r;
        if (b.op == "/" && r != 0.0f) return l / r;
        if (b.op == "==") return l == r;
        if (b.op == "!=") return l != r;
        if (b.op == "<") return l < r;
        if (b.op == "<=") return l <= r;
        if (b.op == ">") return l > r;
        if (b.op == ">=") return l >= r;
        if (b.op == "&&") return l && r;
        if (b.op == "||") return l || r;
    }
    return static_cast<float>(evalConstInt(expr));
}

int32_t Builder::floatBits(float value) const {
    int32_t bits = 0;
    std::memcpy(&bits, &value, sizeof(bits));
    return bits;
}

int Builder::buildExpr(const Expr& e) {
    if (e.is<IntLit>()) { int r = newReg(); Instr i; i.op = Op::Add; i.dest = r; i.args = {}; i.imm = e.as<IntLit>().value; emit(std::move(i)); return r; }
    if (e.is<FloatLit>()) { int r = newReg(); Instr i; i.op = Op::FAdd; i.dest = r; i.args = {}; i.fImm = e.as<FloatLit>().value; i.type = floatTy(); emit(std::move(i)); return r; }
    if (e.is<BinaryExpr>()) {
        auto& b = e.as<BinaryExpr>();
        int l = buildExpr(*b.lhs), r = buildExpr(*b.rhs);
        Op o; bool isF = e.type.prim == PrimType::Float;
        if (b.op == "+") o = isF ? Op::FAdd : Op::Add;
        else if (b.op == "-") o = isF ? Op::FSub : Op::Sub;
        else if (b.op == "*") o = isF ? Op::FMul : Op::Mul;
        else if (b.op == "/") o = isF ? Op::FDiv : Op::SDiv;
        else if (b.op == "%") o = Op::SRem;
        else if (b.op == "==") o = (b.lhs->type.prim == PrimType::Float || b.rhs->type.prim == PrimType::Float) ? Op::FEq : Op::IEq;
        else if (b.op == "!=") o = (b.lhs->type.prim == PrimType::Float || b.rhs->type.prim == PrimType::Float) ? Op::FNe : Op::INe;
        else if (b.op == "<") o = (b.lhs->type.prim == PrimType::Float || b.rhs->type.prim == PrimType::Float) ? Op::FLt : Op::ILt;
        else if (b.op == "<=") o = (b.lhs->type.prim == PrimType::Float || b.rhs->type.prim == PrimType::Float) ? Op::FLe : Op::ILe;
        else if (b.op == ">") o = (b.lhs->type.prim == PrimType::Float || b.rhs->type.prim == PrimType::Float) ? Op::FGt : Op::IGt;
        else if (b.op == ">=") o = (b.lhs->type.prim == PrimType::Float || b.rhs->type.prim == PrimType::Float) ? Op::FGe : Op::IGe;
        else throw std::runtime_error("bad binop: " + b.op);
        return emitOp(o, l, r, e.type);
    }
    if (e.is<UnaryExpr>()) {
        auto& u = e.as<UnaryExpr>(); int v = buildExpr(*u.operand);
        if (u.op == "-") return emitOp1(e.type.prim == PrimType::Float ? Op::FSub : Op::Sub, v, e.type);
        if (u.op == "!") {
            if (u.operand->type.prim == PrimType::Float) {
                int z = newReg(); Instr zi; zi.op = Op::FAdd; zi.dest = z; zi.args = {}; zi.fImm = 0.0f; zi.type = floatTy(); emit(std::move(zi));
                return emitOp(Op::FEq, v, z, intTy());
            }
            int z = newReg(); Instr zi; zi.op = Op::Add; zi.dest = z; zi.args = {}; zi.imm = 0; emit(std::move(zi)); return emitOp(Op::IEq, v, z, intTy());
        }
        if (u.op == "__itof") return emitOp1(Op::SIToFP, v, floatTy());
        if (u.op == "__ftoi") return emitOp1(Op::FPToSI, v, intTy());
        return v;
    }
    if (e.is<FuncCall>()) {
        auto& fc = e.as<FuncCall>(); std::vector<int> args; std::vector<Type> argTypes;
        for (auto& a : fc.args) { args.push_back(buildExpr(*a)); argTypes.push_back(a->type); }
        int r = newReg();
        Instr c; c.op = fc.isIntrinsic ? Op::SysYCall : Op::Call; c.dest = r; c.args = args; c.argTypes = std::move(argTypes); c.funcName = fc.name; c.type = e.type;
        emit(std::move(c)); return r;
    }
    if (e.is<LValExpr>()) {
        const auto& lv = e.as<LValExpr>();
        if (lv.indices.empty() && locals.find(lv.name) == locals.end()) {
            auto iit = constInts.find(lv.name);
            if (iit != constInts.end())
                return emitIntConst(iit->second);
            auto fit = constFloats.find(lv.name);
            if (fit != constFloats.end()) {
                int r = newReg();
                Instr i;
                i.op = Op::FAdd;
                i.dest = r;
                i.args = {};
                i.fImm = fit->second;
                i.type = floatTy();
                emit(std::move(i));
                return r;
            }
        }
        int addr = buildLValAddr(e);
        if (e.type.isArray())
            return addr;
        int r = newReg();
        Instr ld; ld.op = Op::Load; ld.dest = r; ld.args = {addr}; ld.type = e.type;
        emit(std::move(ld)); return r;
    }
    throw std::runtime_error("unhandled expr");
}

Module Builder::build(const CompUnit& cu) {
    mod = Module{};
    for (auto& g : cu.globals) {
        mod.globals.push_back({g->name, g->type});
        globalTypes[g->name] = g->type;
        if (g->init && g->type.dims.empty()) {
            if (g->type.prim == PrimType::Float) {
                float value = evalConstFloat(*g->init);
                if (g->isConst) constFloats[g->name] = value;
                mod.globalInits.push_back({g->name, {floatBits(value)}});
            } else {
                int32_t value = evalConstInt(*g->init);
                if (g->isConst) constInts[g->name] = value;
                mod.globalInits.push_back({g->name, {value}});
            }
        }
        else if (g->init && !g->type.dims.empty()) {
            std::vector<const Expr*> elems;
            flattenInit(*g->init, g->type, elems);
            std::vector<int32_t> values;
            values.reserve(elems.size());
            for (auto* elem : elems)
                values.push_back(elem ? (g->type.prim == PrimType::Float ? floatBits(evalConstFloat(*elem)) : evalConstInt(*elem)) : 0);
            mod.globalInits.push_back({g->name, std::move(values)});
        }
    }
    for (auto& fd : cu.funcs) {
        Function f;
        buildFunc(*fd, f);
        mod.funcs.push_back(std::move(f));
    }
    return mod;
}

} // namespace hir
