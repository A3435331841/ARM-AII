#include "Frontend/Sema.h"
#include "Common/Debug.h"
#include <cstdio>
#include <cstdlib>
#include <cstring>

namespace sycc {

void Sema::error(const AstNode& at, const std::string& msg) {
    fprintf(stderr, "sema error at %d:%d: %s\n", at.line, at.col, msg.c_str());
    std::exit(1);
}

SymInfo* Sema::lookup(const std::string& name) {
    for (auto it = scopes_.rbegin(); it != scopes_.rend(); ++it) {
        auto f = it->find(name);
        if (f != it->end()) return &f->second;
    }
    return nullptr;
}

void Sema::declare(const std::string& name, SymInfo info) {
    scopes_.back().emplace(name, info);
}

// Inject runtime-library declarations (getint/putint/etc) as FuncDecls
// visible for name lookup but with no body.
void Sema::addRuntimeFuncs(CompUnit& cu) {
    auto make = [&](const char* nm, Ty ret, std::vector<std::pair<Ty,bool>> params) {
        auto f = std::make_unique<FuncDecl>();
        f->retType = ret; f->name = nm; f->isRuntime = true;
        for (auto [t, isArr] : params) {
            auto p = std::make_unique<VarDecl>();
            p->baseType = t; p->firstDimEmpty = isArr; p->name = "_arg";
            f->params.push_back(std::move(p));
        }
        funcs_[nm] = f.get();
        runtime_.push_back(f.get());
        cu.items.push_back(std::move(f));
    };
    make("getint",     Ty::Int,   {});
    make("getch",      Ty::Int,   {});
    make("getfloat",   Ty::Float, {});
    make("getarray",   Ty::Int,   {{Ty::Int, true}});
    make("getfarray",  Ty::Int,   {{Ty::Float, true}});
    make("putint",     Ty::Void,  {{Ty::Int, false}});
    make("putch",      Ty::Void,  {{Ty::Int, false}});
    make("putfloat",   Ty::Void,  {{Ty::Float, false}});
    make("putarray",   Ty::Void,  {{Ty::Int, false}, {Ty::Int, true}});
    make("putfarray",  Ty::Void,  {{Ty::Int, false}, {Ty::Float, true}});
    make("putf",       Ty::Void,  {});  // variadic; not checking arg count
    make("_sysy_starttime", Ty::Void, {{Ty::Int, false}});
    make("_sysy_stoptime",  Ty::Void, {{Ty::Int, false}});
    make("starttime",  Ty::Void, {});
    make("stoptime",   Ty::Void, {});
}

void Sema::analyze(CompUnit& cu) {
    addRuntimeFuncs(cu);
    // First pass: collect top-level user functions (to allow forward calls).
    for (auto& n : cu.items) {
        if (auto* f = dyn_cast<FuncDecl>(n.get())) {
            if (f->isRuntime) continue;
            if (funcs_.count(f->name)) error(*f, "function redefinition: " + f->name);
            funcs_[f->name] = f;
        }
    }
    // Global scope for vars.
    enterScope();
    for (auto& n : cu.items) visitTopItem(n.get());
    leaveScope();
}

void Sema::visitTopItem(AstNode* n) {
    if (auto* ds = dyn_cast<DeclStmt>(n)) {
        for (auto& vd : ds->decls) visitVarDecl(*vd, /*isGlobal=*/true);
        return;
    }
    if (auto* f = dyn_cast<FuncDecl>(n)) {
        if (!f->isRuntime) visitFunc(*f);
        return;
    }
    // Unknown top-level; skip.
}

void Sema::visitFunc(FuncDecl& f) {
    curFunc_ = &f;
    enterScope();
    for (auto& p : f.params) {
        // Evaluate param dims (excluding first-empty for array params).
        for (auto& e : p->dimExprs) {
            auto v = evalConstInt(*e);
            if (!v) error(*e, "parameter array dim must be constant");
            p->dims.push_back(*v);
        }
        SymInfo si; si.kind = SymInfo::Kind::Param; si.type = p->baseType; si.decl = p.get();
        declare(p->name, si);
    }
    if (f.body) visitBlock(*f.body);
    leaveScope();
    curFunc_ = nullptr;
}

void Sema::visitBlock(Block& b) {
    enterScope();
    for (auto& it : b.items) {
        if (auto* ds = dyn_cast<DeclStmt>(it.get())) {
            for (auto& vd : ds->decls) visitVarDecl(*vd, /*isGlobal=*/false);
        } else {
            visitStmt(it.get());
        }
    }
    leaveScope();
}

void Sema::visitStmt(AstNode* s) {
    switch (s->kind) {
        case NK::Block: visitBlock(*static_cast<Block*>(s)); return;
        case NK::AssignStmt: {
            auto* st = static_cast<AssignStmt*>(s);
            visitLVal(*st->lhs);
            visitExpr(*st->rhs);
            return;
        }
        case NK::ExprStmt: {
            auto* st = static_cast<ExprStmt*>(s);
            if (st->expr) visitExpr(*st->expr);
            return;
        }
        case NK::IfStmt: {
            auto* st = static_cast<IfStmt*>(s);
            visitExpr(*st->cond);
            visitStmt(st->thenBr.get());
            if (st->elseBr) visitStmt(st->elseBr.get());
            return;
        }
        case NK::WhileStmt: {
            auto* st = static_cast<WhileStmt*>(s);
            visitExpr(*st->cond);
            loopDepth_++;
            visitStmt(st->body.get());
            loopDepth_--;
            return;
        }
        case NK::BreakStmt:
        case NK::ContinueStmt:
            if (loopDepth_ == 0) error(*s, "break/continue outside of loop");
            return;
        case NK::ReturnStmt: {
            auto* st = static_cast<ReturnStmt*>(s);
            if (st->value) visitExpr(*st->value);
            return;
        }
        default: return;
    }
}

void Sema::visitExpr(Expr& e) {
    switch (e.kind) {
        case NK::IntLitExpr:
            e.type = Ty::Int; e.isConst = true;
            e.constInt = static_cast<IntLitExpr&>(e).value;
            return;
        case NK::FloatLitExpr:
            e.type = Ty::Float; e.isConst = true;
            e.constFloat = static_cast<FloatLitExpr&>(e).value;
            return;
        case NK::StringLitExpr:
            e.type = Ty::Int; e.isConst = false;   // treated as pointer for putf
            return;
        case NK::LValExpr:
            visitLVal(static_cast<LValExpr&>(e));
            return;
        case NK::CallExpr:
            visitCall(static_cast<CallExpr&>(e));
            return;
        case NK::UnaryExpr: {
            auto& u = static_cast<UnaryExpr&>(e);
            visitExpr(*u.operand);
            u.type = u.op == UnOp::Not ? Ty::Int : u.operand->type;
            if (u.operand->isConst) {
                u.isConst = true;
                if (u.operand->type == Ty::Int) {
                    int32_t v = u.operand->constInt;
                    if (u.op == UnOp::Neg) v = -v;
                    else if (u.op == UnOp::Not) v = !v;
                    u.constInt = v;
                    u.type = Ty::Int;
                } else {
                    float v = u.operand->constFloat;
                    if (u.op == UnOp::Neg) v = -v;
                    else if (u.op == UnOp::Not) { u.constInt = (v == 0.0f); u.type = Ty::Int; u.constFloat = 0; return; }
                    u.constFloat = v;
                }
            }
            return;
        }
        case NK::BinaryExpr: {
            auto& b = static_cast<BinaryExpr&>(e);
            visitExpr(*b.lhs); visitExpr(*b.rhs);
            // Promote types: if either side is float, result is float (except logical/rel).
            bool anyFloat = b.lhs->type == Ty::Float || b.rhs->type == Ty::Float;
            switch (b.op) {
                case BinOp::Lt: case BinOp::Le: case BinOp::Gt: case BinOp::Ge:
                case BinOp::Eq: case BinOp::Ne:
                case BinOp::And: case BinOp::Or:
                    b.type = Ty::Int; break;
                default:
                    b.type = anyFloat ? Ty::Float : Ty::Int; break;
            }
            if (b.lhs->isConst && b.rhs->isConst) {
                // Promote to common type for arithmetic.
                if (b.type == Ty::Float || (anyFloat &&
                    (b.op == BinOp::Lt || b.op == BinOp::Le || b.op == BinOp::Gt
                     || b.op == BinOp::Ge || b.op == BinOp::Eq || b.op == BinOp::Ne
                     || b.op == BinOp::And || b.op == BinOp::Or))) {
                    float l = b.lhs->type == Ty::Float ? b.lhs->constFloat : (float)b.lhs->constInt;
                    float r = b.rhs->type == Ty::Float ? b.rhs->constFloat : (float)b.rhs->constInt;
                    switch (b.op) {
                        case BinOp::Add: b.constFloat = l + r; b.isConst = true; break;
                        case BinOp::Sub: b.constFloat = l - r; b.isConst = true; break;
                        case BinOp::Mul: b.constFloat = l * r; b.isConst = true; break;
                        case BinOp::Div: if (r != 0) { b.constFloat = l / r; b.isConst = true; } break;
                        case BinOp::Lt: b.constInt = l < r; b.isConst = true; break;
                        case BinOp::Le: b.constInt = l <= r; b.isConst = true; break;
                        case BinOp::Gt: b.constInt = l > r; b.isConst = true; break;
                        case BinOp::Ge: b.constInt = l >= r; b.isConst = true; break;
                        case BinOp::Eq: b.constInt = l == r; b.isConst = true; break;
                        case BinOp::Ne: b.constInt = l != r; b.isConst = true; break;
                        case BinOp::And: b.constInt = (l != 0.0f) && (r != 0.0f); b.isConst = true; break;
                        case BinOp::Or:  b.constInt = (l != 0.0f) || (r != 0.0f); b.isConst = true; break;
                        default: break;
                    }
                } else {
                    int32_t l = b.lhs->constInt, r = b.rhs->constInt;
                    switch (b.op) {
                        case BinOp::Add: b.constInt = (int32_t)((uint32_t)l + (uint32_t)r); b.isConst = true; break;
                        case BinOp::Sub: b.constInt = (int32_t)((uint32_t)l - (uint32_t)r); b.isConst = true; break;
                        case BinOp::Mul: b.constInt = (int32_t)((uint32_t)l * (uint32_t)r); b.isConst = true; break;
                        case BinOp::Div: if (r != 0) { b.constInt = l / r; b.isConst = true; } break;
                        case BinOp::Mod: if (r != 0) { b.constInt = l % r; b.isConst = true; } break;
                        case BinOp::Lt: b.constInt = l < r; b.isConst = true; break;
                        case BinOp::Le: b.constInt = l <= r; b.isConst = true; break;
                        case BinOp::Gt: b.constInt = l > r; b.isConst = true; break;
                        case BinOp::Ge: b.constInt = l >= r; b.isConst = true; break;
                        case BinOp::Eq: b.constInt = l == r; b.isConst = true; break;
                        case BinOp::Ne: b.constInt = l != r; b.isConst = true; break;
                        case BinOp::And: b.constInt = (l != 0) && (r != 0); b.isConst = true; break;
                        case BinOp::Or:  b.constInt = (l != 0) || (r != 0); b.isConst = true; break;
                    }
                }
            }
            return;
        }
        default: return;
    }
}

void Sema::visitLVal(LValExpr& lv) {
    SymInfo* si = lookup(lv.name);
    if (!si) error(lv, "undeclared identifier: " + lv.name);
    lv.type = si->type;
    for (auto& idx : lv.indices) visitExpr(*idx);
    // If all indices present AND symbol is const scalar/array with known value,
    // fold to its value.
    if (si->kind == SymInfo::Kind::Const && si->decl) {
        bool allConst = true;
        for (auto& idx : lv.indices) if (!idx->isConst) { allConst = false; break; }
        if (allConst) {
            auto* vd = si->decl;
            if (lv.indices.size() == (size_t)vd->dims.size()) {
                size_t off = 0, stride = 1;
                for (size_t i = vd->dims.size(); i-- > 0; ) {
                    off += (size_t)lv.indices[i]->constInt * stride;
                    stride *= (size_t)vd->dims[i];
                }
                if (si->type == Ty::Int && off < vd->constIntInit.size()) {
                    lv.isConst = true;
                    lv.constInt = vd->constIntInit[off];
                } else if (si->type == Ty::Float && off < vd->constFloatInit.size()) {
                    lv.isConst = true;
                    lv.constFloat = vd->constFloatInit[off];
                }
            }
        }
    }
}

void Sema::visitCall(CallExpr& c) {
    auto it = funcs_.find(c.callee);
    if (it == funcs_.end()) error(c, "undeclared function: " + c.callee);
    c.type = it->second->retType;
    for (auto& a : c.args) visitExpr(*a);
}

void Sema::visitVarDecl(VarDecl& v, bool isGlobal) {
    v.isGlobal = isGlobal;
    // Resolve dimensions.
    for (auto& e : v.dimExprs) {
        auto d = evalConstInt(*e);
        if (!d) error(*e, "array dim must be constant integer");
        v.dims.push_back(*d);
    }
    // Evaluate initializer.
    if (v.init) {
        if (v.isArray()) {
            int64_t total = v.totalElems();
            if (total < 0) error(v, "incomplete array type for initializer");
            if (!v.init->isList) error(v, "array initializer must be a brace list");

            // Always flatten expressions into slotInitExprs (size == total).
            v.slotInitExprs.assign((size_t)total, nullptr);

            if (v.baseType == Ty::Int)   v.constIntInit.assign((size_t)total, 0);
            else                          v.constFloatInit.assign((size_t)total, 0.0f);

            flattenInitV2(v.init.get(), v.dims, 0, 0, v);
        } else {
            // Scalar.
            if (v.init->isList) error(v, "scalar initializer cannot be a brace list");
            visitExpr(*v.init->scalar);
            if (v.isConst || isGlobal) {
                if (!v.init->scalar->isConst) error(v, "global/const scalar needs constant initializer");
                if (v.baseType == Ty::Int) {
                    int32_t vi = v.init->scalar->type == Ty::Float
                        ? (int32_t)v.init->scalar->constFloat
                        : v.init->scalar->constInt;
                    v.constIntInit.push_back(vi);
                    if (vi != 0) v.hasNonZeroInit = true;
                } else {
                    float vf = v.init->scalar->type == Ty::Int
                        ? (float)v.init->scalar->constInt
                        : v.init->scalar->constFloat;
                    v.constFloatInit.push_back(vf);
                    if (vf != 0.0f) v.hasNonZeroInit = true;
                }
            }
        }
    } else {
        if (v.isConst) error(v, "const decl missing initializer");
        if (isGlobal) {
            // Zero-initialized globals.
            if (v.isArray()) {
                int64_t total = v.totalElems();
                if (total < 0) error(v, "incomplete array type");
                if (v.baseType == Ty::Int) v.constIntInit.assign((size_t)total, 0);
                else v.constFloatInit.assign((size_t)total, 0.0f);
            } else {
                if (v.baseType == Ty::Int) v.constIntInit.push_back(0);
                else v.constFloatInit.push_back(0.0f);
            }
        }
    }
    SymInfo si;
    si.kind = v.isConst ? SymInfo::Kind::Const : SymInfo::Kind::Var;
    si.type = v.baseType; si.decl = &v;
    declare(v.name, si);
}

// SysY init list rules:
//   Given dims [D0, D1, ..., Dn-1] at depth d, the current list is for
//   the sub-array [D_d, D_{d+1}, ...].  Each element at this level may be:
//     - a brace-list itself (for a complete sub-dim), starting at the next-deeper "row"
//       boundary, OR
//     - a scalar expression, in which case we fill element-by-element.
//   Partial init → zero-fill the rest; overfill → error.
//
//   Our algorithm (common approach): maintain a flat cursor `baseOffset` into the
//   output buffer, and a "capacity-at-this-depth" = D_d * D_{d+1} * ... Dn-1.
//   For each child in the list:
//     - if it is a brace-list: descend one level deeper. Its offset must be aligned
//       to the sub-dim capacity. Recurse with depth+1, then advance cursor.
//     - if scalar: evaluate, store at cursor, ++cursor.
void Sema::flattenInit(InitList* il,
                       const std::vector<int32_t>& dims, int depth,
                       int baseOffset, Ty ty,
                       std::vector<int32_t>& outInt,
                       std::vector<float>& outFloat,
                       bool& hasNonZero) {
    int totalCap = 1;
    for (size_t i = depth; i < dims.size(); i++) totalCap *= dims[i];
    int cursor = baseOffset;
    int endOff = baseOffset + totalCap;

    auto subCapForChildBrace = [&](int currentOff) {
        // If cursor at the start of a row boundary of dim `depth`,
        // a brace-list child covers exactly the innermost incomplete sub-dim.
        // Heuristic: find deepest k >= depth such that (cursor-baseOffset) is
        // divisible by prod(D_k..D_{n-1}), and consume that block.
        int relative = currentOff - baseOffset;
        int k = depth + 1;
        int cap = 1;
        for (size_t i = depth + 1; i < dims.size(); i++) cap *= dims[i];
        // Choose the largest k (smallest cap) such that relative % prod(D_k..) == 0.
        // Walk outward: cap starts as prod(D_{depth+1}..). Each step increase k:
        // smaller cap; but we want the deepest non-innermost dim that fits.
        // Simpler & matching spec: a brace-list at the outermost compatible level.
        // i.e. at depth d, a brace-list child fills one sub-slot = prod(D_{depth+1}...).
        (void)k;
        (void)relative;
        return cap;
    };

    for (auto& child : il->children) {
        if (cursor >= endOff) error(*il, "too many initializer elements");
        if (child->isList) {
            int cap = subCapForChildBrace(cursor);
            if (cap == 0) error(*il, "nested init list in innermost dim");
            // Align: must be at cap-boundary.
            if ((cursor - baseOffset) % cap != 0)
                error(*il, "misaligned nested initializer");
            // Recurse. Child starts at depth+1.
            flattenInit(child.get(), dims, depth + 1, cursor, ty, outInt, outFloat, hasNonZero);
            cursor += cap;
        } else {
            if (!child->scalar) error(*il, "missing expression in init list");
            visitExpr(*child->scalar);
            if (!child->scalar->isConst)
                error(*child->scalar, "initializer must be constant for global/const");
            if (ty == Ty::Int) {
                int32_t v = child->scalar->type == Ty::Float
                    ? (int32_t)child->scalar->constFloat
                    : child->scalar->constInt;
                outInt[cursor] = v;
                if (v != 0) hasNonZero = true;
            } else {
                float v = child->scalar->type == Ty::Int
                    ? (float)child->scalar->constInt
                    : child->scalar->constFloat;
                outFloat[cursor] = v;
                if (v != 0.0f) hasNonZero = true;
            }
            cursor++;
        }
    }
    // Remaining slots already zero.
}

// Flatten into VarDecl.slotInitExprs. If an element is a compile-time constant,
// also record into constIntInit/constFloatInit; otherwise, store the expr for
// runtime lowering (valid for local non-const arrays; illegal for globals/consts).
void Sema::flattenInitV2(InitList* il,
                         const std::vector<int32_t>& dims, int depth,
                         int baseOffset, VarDecl& v) {
    int totalCap = 1;
    for (size_t i = depth; i < dims.size(); i++) totalCap *= dims[i];
    int cursor = baseOffset;
    int endOff = baseOffset + totalCap;

    int subCap = 1;
    for (size_t i = depth + 1; i < dims.size(); i++) subCap *= dims[i];

    for (auto& child : il->children) {
        if (cursor >= endOff) error(*il, "too many initializer elements");
        if (child->isList) {
            // Find the deepest sub-dim for which capAt(k) divides (cursor - baseOffset).
            // capAt(k) = prod(dims[k..]) for k > depth.
            // Start from depth+1 (largest cap) and walk inward until cap divides.
            int relOff = cursor - baseOffset;
            int chosenCap = 0, chosenDepth = depth + 1;
            int curCap = subCap;
            for (size_t k = depth + 1; k < dims.size(); k++) {
                if (curCap != 0 && relOff % curCap == 0) {
                    chosenCap = curCap;
                    chosenDepth = (int)k;
                    break;
                }
                if (dims[k] != 0) curCap /= dims[k];
            }
            if (chosenCap == 0) {
                // Fallback: at the innermost (one scalar per slot).
                chosenDepth = (int)dims.size() - 1;
                chosenCap = dims.empty() ? 1 : dims.back();
                if (chosenCap == 0) chosenCap = 1;
            }
            flattenInitV2(child.get(), dims, chosenDepth, cursor, v);
            cursor += chosenCap;
        } else {
            visitExpr(*child->scalar);
            v.slotInitExprs[cursor] = child->scalar.get();
            if (child->scalar->isConst) {
                if (v.baseType == Ty::Int) {
                    int32_t val = child->scalar->type == Ty::Float
                        ? (int32_t)child->scalar->constFloat
                        : child->scalar->constInt;
                    v.constIntInit[cursor] = val;
                    if (val != 0) v.hasNonZeroInit = true;
                } else {
                    float val = child->scalar->type == Ty::Int
                        ? (float)child->scalar->constInt
                        : child->scalar->constFloat;
                    v.constFloatInit[cursor] = val;
                    if (val != 0.0f) v.hasNonZeroInit = true;
                }
            } else {
                // Non-const initializer: illegal for globals/consts.
                if (v.isGlobal || v.isConst)
                    error(*child->scalar, "initializer must be constant for global/const");
            }
            cursor++;
        }
    }
}

std::optional<int32_t> Sema::evalConstInt(Expr& e) {
    visitExpr(e);
    if (!e.isConst) return std::nullopt;
    if (e.type == Ty::Float) return (int32_t)e.constFloat;
    return e.constInt;
}
std::optional<float> Sema::evalConstFloat(Expr& e) {
    visitExpr(e);
    if (!e.isConst) return std::nullopt;
    if (e.type == Ty::Int) return (float)e.constInt;
    return e.constFloat;
}

} // namespace sycc
