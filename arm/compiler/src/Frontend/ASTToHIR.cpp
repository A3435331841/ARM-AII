#include "HIR/HIRBuilder.h"
#include "Frontend/AST.h"
#include "Frontend/Sema.h"
#include "Common/Debug.h"
#include <cstdio>
#include <cstdlib>
#include <unordered_map>

namespace sycc {
// AST nodes already live in namespace sycc.
}

namespace sycc { namespace hir {

namespace {

class Builder {
public:
    Builder(::sycc::CompUnit& cu, ::sycc::Sema& sema) : cu_(cu), sema_(sema) {
        mod_ = new HModule();
    }
    HModule* build() {
        addRuntime();
        for (auto& n : cu_.items) {
            if (auto* f = dyn_cast<::sycc::FuncDecl>(n.get())) declareFunc(*f);
        }
        for (auto& n : cu_.items) {
            if (auto* ds = dyn_cast<::sycc::DeclStmt>(n.get())) {
                for (auto& v : ds->decls) emitGlobal(*v);
            }
        }
        for (auto& n : cu_.items) {
            if (auto* f = dyn_cast<::sycc::FuncDecl>(n.get())) {
                if (!f->isRuntime && f->body) emitFuncBody(*f);
            }
        }
        return mod_;
    }
private:
    ::sycc::CompUnit& cu_;
    ::sycc::Sema& sema_;
    HModule* mod_;
    std::vector<std::unordered_map<std::string, HVar*>> scopes_;
    std::unordered_map<::sycc::VarDecl*, HVar*> vmap_;
    HFunction* curFn_ = nullptr;

    void pushScope() { scopes_.emplace_back(); }
    void popScope() { scopes_.pop_back(); }
    HVar* lookup(const std::string& n) {
        for (auto it = scopes_.rbegin(); it != scopes_.rend(); ++it) {
            auto f = it->find(n);
            if (f != it->end()) return f->second;
        }
        return nullptr;
    }
    void declare(const std::string& n, HVar* v) { scopes_.back()[n] = v; }

    HType* lowerTy(::sycc::Ty t) {
        switch (t) {
            case ::sycc::Ty::Int: return HType::getI32();
            case ::sycc::Ty::Float: return HType::getF32();
            case ::sycc::Ty::Void: return HType::getVoid();
        }
        return HType::getVoid();
    }

    HType* varHType(::sycc::VarDecl& v) {
        if (!v.isArray()) return lowerTy(v.baseType);
        i64 total = 1;
        for (auto d : v.dims) total *= d;
        return HType::getArray(lowerTy(v.baseType), total);
    }

    void addRuntime() {
        auto add = [&](const char* nm, ::sycc::Ty ret,
                       std::vector<std::pair<::sycc::Ty, bool>> params) {
            auto* f = mod_->createFunction();
            f->name = nm;
            f->retType = lowerTy(ret);
            f->isRuntime = true;
            for (auto [t, isArr] : params) {
                auto* p = mod_->createVar();
                p->name = "_a";
                p->type = lowerTy(t);
                p->firstDimEmpty = isArr;
                p->scope = HVarScope::Param;
                f->params.push_back(p);
            }
            mod_->functions.push_back(f);
        };
        using T = ::sycc::Ty;
        add("getint",     T::Int,   {});
        add("getch",      T::Int,   {});
        add("getfloat",   T::Float, {});
        add("getarray",   T::Int,   {{T::Int, true}});
        add("getfarray",  T::Int,   {{T::Float, true}});
        add("putint",     T::Void,  {{T::Int, false}});
        add("putch",      T::Void,  {{T::Int, false}});
        add("putfloat",   T::Void,  {{T::Float, false}});
        add("putarray",   T::Void,  {{T::Int, false}, {T::Int, true}});
        add("putfarray",  T::Void,  {{T::Int, false}, {T::Float, true}});
        add("putf",       T::Void,  {});
        add("_sysy_starttime", T::Void, {{T::Int, false}});
        add("_sysy_stoptime",  T::Void, {{T::Int, false}});
        add("starttime",  T::Void, {});
        add("stoptime",   T::Void, {});
        add("memset",     T::Void, {{T::Int, true}, {T::Int, false}, {T::Int, false}});
        pushScope();
    }

    void declareFunc(FuncDecl& f) {
        if (f.isRuntime) return;
        auto* hf = mod_->createFunction();
        hf->name = f.name;
        hf->retType = lowerTy(f.retType);
        for (auto& p : f.params) {
            auto* pv = mod_->createVar();
            pv->name = p->name;
            pv->type = lowerTy(p->baseType);
            pv->scope = HVarScope::Param;
            pv->firstDimEmpty = p->firstDimEmpty;
            for (auto& e : p->dimExprs) (void)e;
            pv->dims = p->dims;
            pv->parentFn = hf;
            hf->params.push_back(pv);
            vmap_[p.get()] = pv;
        }
        mod_->functions.push_back(hf);
    }

    void emitGlobal(VarDecl& v) {
        auto* gv = mod_->createVar();
        gv->name = v.name;
        gv->type = varHType(v);
        gv->scope = HVarScope::Global;
        gv->isConst = v.isConst;
        gv->dims = v.dims;
        gv->intInit = v.constIntInit;
        gv->floatInit = v.constFloatInit;
        gv->hasNonZeroInit = v.hasNonZeroInit;
        mod_->globals.push_back(gv);
        vmap_[&v] = gv;
        declare(v.name, gv);
    }

    void emitFuncBody(FuncDecl& f) {
        HFunction* hf = mod_->findFunction(f.name);
        SYCC_ASSERT(hf, "missing HFunction");
        curFn_ = hf;
        pushScope();
        for (auto* p : hf->params) declare(p->name, p);
        hf->body = emitStmt(f.body.get());
        popScope();
        curFn_ = nullptr;
    }

    HStmt* emitBlock(Block& b) {
        auto* s = mod_->createStmt(HStmtKind::Block);
        s->line = b.line; s->col = b.col;
        pushScope();
        for (auto& it : b.items) {
            if (auto* ds = dyn_cast<DeclStmt>(it.get())) {
                for (auto& v : ds->decls) {
                    auto* decl = emitLocalDecl(*v);
                    if (decl) s->stmts.push_back(decl);
                }
            } else {
                auto* st = emitStmt(it.get());
                if (st) s->stmts.push_back(st);
            }
        }
        popScope();
        return s;
    }

    HStmt* emitLocalDecl(VarDecl& v) {
        auto* lv = mod_->createVar();
        lv->name = v.name;
        lv->type = varHType(v);
        lv->scope = HVarScope::Local;
        lv->isConst = v.isConst;
        lv->dims = v.dims;
        lv->intInit = v.constIntInit;
        lv->floatInit = v.constFloatInit;
        lv->hasNonZeroInit = v.hasNonZeroInit;
        lv->parentFn = curFn_;
        vmap_[&v] = lv;
        declare(v.name, lv);
        curFn_->locals.push_back(lv);

        auto* st = mod_->createStmt(HStmtKind::Decl);
        st->decl = lv;

        if (lv->isArray()) {
            lv->slotInit.assign(lv->totalElems(), nullptr);
            if (v.init) {
                for (size_t i = 0; i < v.slotInitExprs.size() && i < lv->slotInit.size(); i++) {
                    auto* e = v.slotInitExprs[i];
                    if (e) lv->slotInit[i] = emitExpr(e);
                }
            }
        } else if (v.init && !v.init->isList && v.init->scalar) {
            st->declInit = emitExpr(v.init->scalar.get());
        }
        return st;
    }

    HStmt* emitStmt(AstNode* s) {
        if (!s) return nullptr;
        switch (s->kind) {
            case NK::Block: return emitBlock(*static_cast<Block*>(s));
            case NK::ExprStmt: {
                auto* e = static_cast<ExprStmt*>(s);
                auto* h = mod_->createStmt(HStmtKind::ExprStmt);
                h->line = s->line; h->col = s->col;
                if (e->expr) h->rhs = emitExpr(e->expr.get());
                return h;
            }
            case NK::AssignStmt: {
                auto* as = static_cast<AssignStmt*>(s);
                auto* h = mod_->createStmt(HStmtKind::Assign);
                h->line = s->line; h->col = s->col;
                h->lhs = emitLValAddr(as->lhs.get());
                h->rhs = emitExpr(as->rhs.get());
                return h;
            }
            case NK::IfStmt: {
                auto* is_ = static_cast<IfStmt*>(s);
                auto* h = mod_->createStmt(HStmtKind::If);
                h->line = s->line; h->col = s->col;
                h->cond = emitExpr(is_->cond.get());
                h->thenBr = emitStmt(is_->thenBr.get());
                if (is_->elseBr) h->elseBr = emitStmt(is_->elseBr.get());
                return h;
            }
            case NK::WhileStmt: {
                auto* ws = static_cast<WhileStmt*>(s);
                auto* h = mod_->createStmt(HStmtKind::While);
                h->line = s->line; h->col = s->col;
                h->cond = emitExpr(ws->cond.get());
                h->body = emitStmt(ws->body.get());
                return h;
            }
            case NK::BreakStmt: {
                auto* h = mod_->createStmt(HStmtKind::Break);
                h->line = s->line; h->col = s->col;
                return h;
            }
            case NK::ContinueStmt: {
                auto* h = mod_->createStmt(HStmtKind::Continue);
                h->line = s->line; h->col = s->col;
                return h;
            }
            case NK::ReturnStmt: {
                auto* rs = static_cast<ReturnStmt*>(s);
                auto* h = mod_->createStmt(HStmtKind::Return);
                h->line = s->line; h->col = s->col;
                if (rs->value) h->retValue = emitExpr(rs->value.get());
                return h;
            }
            default: return nullptr;
        }
    }

    HExpr* emitLValAddr(LValExpr* lv) {
        HVar* v = lookup(lv->name);
        if (!v) { fprintf(stderr, "hir: undeclared '%s'\n", lv->name.c_str()); std::exit(1); }
        auto* e = mod_->createExpr(HExprKind::ArrayAddr);
        e->line = lv->line; e->col = lv->col;
        e->var = v;
        for (auto& idx : lv->indices) e->indices.push_back(emitExpr(idx.get()));
        HType* elemTy = v->type;
        if (elemTy->isArray()) elemTy = elemTy->elem();
        e->type = HType::getPtr(elemTy);
        return e;
    }

    HExpr* buildBinaryExpr(BinaryExpr* b, HExpr* l, HExpr* r) {
        auto promote = [&](HExpr*& x, HType* to) {
            if (x->type == to) return;
            auto* c = mod_->createExpr(HExprKind::Cast);
            c->operand = x;
            if (to->isF32() && x->type->isInt()) { c->castKind = HCastKind::I2F; c->type = to; }
            else if (to->isInt() && x->type->isF32()) { c->castKind = HCastKind::F2I; c->type = to; }
            else if (to->isI32() && x->type->isI1()) { c->castKind = HCastKind::I12I; c->type = to; }
            else if (to->isI1() && x->type->isI32()) { c->castKind = HCastKind::I2I1; c->type = to; }
            else return;
            x = c;
        };

        bool anyFloat = (l->type->isF32() || r->type->isF32());
        auto* h = mod_->createExpr(HExprKind::Binary);
        h->lhs = l;
        h->rhs = r;
        switch (b->op) {
            case BinOp::Add: case BinOp::Sub: case BinOp::Mul:
            case BinOp::Div: case BinOp::Mod: {
                HType* common = anyFloat ? HType::getF32() : HType::getI32();
                promote(h->lhs, common); promote(h->rhs, common);
                h->type = common;
                switch (b->op) {
                    case BinOp::Add: h->binOp = anyFloat ? HBinOp::FAdd : HBinOp::Add; break;
                    case BinOp::Sub: h->binOp = anyFloat ? HBinOp::FSub : HBinOp::Sub; break;
                    case BinOp::Mul: h->binOp = anyFloat ? HBinOp::FMul : HBinOp::Mul; break;
                    case BinOp::Div: h->binOp = anyFloat ? HBinOp::FDiv : HBinOp::SDiv; break;
                    case BinOp::Mod: h->binOp = HBinOp::SRem; break;
                    default: break;
                }
                break;
            }
            case BinOp::Lt: case BinOp::Le: case BinOp::Gt: case BinOp::Ge:
            case BinOp::Eq: case BinOp::Ne: {
                HType* common = anyFloat ? HType::getF32() : HType::getI32();
                promote(h->lhs, common); promote(h->rhs, common);
                h->type = HType::getI1();
                bool F = anyFloat;
                switch (b->op) {
                    case BinOp::Lt: h->binOp = F ? HBinOp::FLt : HBinOp::ILt; break;
                    case BinOp::Le: h->binOp = F ? HBinOp::FLe : HBinOp::ILe; break;
                    case BinOp::Gt: h->binOp = F ? HBinOp::FGt : HBinOp::IGt; break;
                    case BinOp::Ge: h->binOp = F ? HBinOp::FGe : HBinOp::IGe; break;
                    case BinOp::Eq: h->binOp = F ? HBinOp::FEq : HBinOp::IEq; break;
                    default:        h->binOp = F ? HBinOp::FNe : HBinOp::INe; break;
                }
                break;
            }
            case BinOp::And: case BinOp::Or: {
                promote(h->lhs, HType::getI1());
                promote(h->rhs, HType::getI1());
                h->type = HType::getI1();
                h->binOp = (b->op == BinOp::And) ? HBinOp::LAnd : HBinOp::LOr;
                break;
            }
        }
        return h;
    }

    HExpr* emitExpr(Expr* e) {
        if (!e) return nullptr;
        if (e->isConst && e->kind != NK::LValExpr) {
            if (e->type == Ty::Float) {
                auto* h = mod_->createExpr(HExprKind::FloatLit);
                h->type = HType::getF32();
                h->isConst = true; h->constFloat = e->constFloat;
                h->line = e->line; h->col = e->col;
                return h;
            }
            auto* h = mod_->createExpr(HExprKind::IntLit);
            h->type = HType::getI32();
            h->isConst = true; h->constInt = e->constInt;
            h->line = e->line; h->col = e->col;
            return h;
        }

        switch (e->kind) {
            case NK::IntLitExpr: {
                auto* h = mod_->createExpr(HExprKind::IntLit);
                h->type = HType::getI32();
                h->isConst = true;
                h->constInt = static_cast<IntLitExpr*>(e)->value;
                return h;
            }
            case NK::FloatLitExpr: {
                auto* h = mod_->createExpr(HExprKind::FloatLit);
                h->type = HType::getF32();
                h->isConst = true;
                h->constFloat = static_cast<FloatLitExpr*>(e)->value;
                return h;
            }
            case NK::StringLitExpr: {
                auto* h = mod_->createExpr(HExprKind::StringLit);
                h->type = HType::getPtr(HType::getI1());
                h->stringVal = static_cast<StringLitExpr*>(e)->value;
                return h;
            }
            case NK::LValExpr: {
                auto* lv = static_cast<LValExpr*>(e);
                HVar* v = lookup(lv->name);
                if (!v) { fprintf(stderr, "hir: undeclared '%s'\n", lv->name.c_str()); std::exit(1); }
                HExpr* addr = emitLValAddr(lv);

                size_t totalDims = v->dims.size() + (v->firstDimEmpty ? 1 : 0);
                bool partial = v->isArray() && (lv->indices.size() < totalDims);
                if (partial) return addr;
                if (v->isArray()) {
                    auto* ld = mod_->createExpr(HExprKind::Load);
                    ld->type = v->type->isArray() ? v->type->elem() : v->type;
                    ld->address = addr;
                    return ld;
                }
                auto* ld = mod_->createExpr(HExprKind::Load);
                ld->type = v->type;
                ld->address = addr;
                return ld;
            }
            case NK::UnaryExpr: {
                auto* u = static_cast<UnaryExpr*>(e);
                HExpr* op = emitExpr(u->operand.get());
                if (u->op == UnOp::Plus) return op;
                auto* h = mod_->createExpr(HExprKind::Unary);
                h->operand = op;
                if (u->op == UnOp::Neg) {
                    if (op->type->isF32()) { h->unOp = HUnOp::FNeg; h->type = HType::getF32(); }
                    else { h->unOp = HUnOp::INeg; h->type = HType::getI32(); }
                } else {
                    h->unOp = HUnOp::LNot; h->type = HType::getI1();
                }
                return h;
            }
            case NK::BinaryExpr: {
                std::vector<BinaryExpr*> spine;
                Expr* cur = e;
                while (cur && cur->kind == NK::BinaryExpr) {
                    auto* node = static_cast<BinaryExpr*>(cur);
                    spine.push_back(node);
                    cur = node->lhs.get();
                }
                HExpr* acc = emitExpr(cur);
                for (auto it = spine.rbegin(); it != spine.rend(); ++it) {
                    auto* node = *it;
                    HExpr* rhs = emitExpr(node->rhs.get());
                    acc = buildBinaryExpr(node, acc, rhs);
                }
                return acc;
            }
            case NK::CallExpr: {
                auto* c = static_cast<CallExpr*>(e);
                auto* h = mod_->createExpr(HExprKind::Call);
                h->calleeName = c->callee;
                h->callee = mod_->findFunction(c->callee);
                if (h->callee) h->type = h->callee->retType;
                else h->type = HType::getI32();
                for (auto& a : c->args) h->args.push_back(emitExpr(a.get()));
                return h;
            }
            default:
                return nullptr;
        }
    }
};

} // namespace

HModule* buildHIR(::sycc::CompUnit& cu, ::sycc::Sema& sema) {
    Builder b(cu, sema);
    return b.build();
}

} } // namespace sycc::hir
