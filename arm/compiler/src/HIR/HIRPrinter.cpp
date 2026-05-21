#include "HIR/HIRPrinter.h"
#include <cstdio>

namespace sycc { namespace hir {

static const char* binOpName(HBinOp o) {
    switch (o) {
        case HBinOp::Add: return "add"; case HBinOp::Sub: return "sub";
        case HBinOp::Mul: return "mul"; case HBinOp::SDiv: return "sdiv";
        case HBinOp::SRem: return "srem";
        case HBinOp::FAdd: return "fadd"; case HBinOp::FSub: return "fsub";
        case HBinOp::FMul: return "fmul"; case HBinOp::FDiv: return "fdiv";
        case HBinOp::ILt: return "ilt"; case HBinOp::ILe: return "ile";
        case HBinOp::IGt: return "igt"; case HBinOp::IGe: return "ige";
        case HBinOp::IEq: return "ieq"; case HBinOp::INe: return "ine";
        case HBinOp::FLt: return "flt"; case HBinOp::FLe: return "fle";
        case HBinOp::FGt: return "fgt"; case HBinOp::FGe: return "fge";
        case HBinOp::FEq: return "feq"; case HBinOp::FNe: return "fne";
        case HBinOp::LAnd: return "and"; case HBinOp::LOr: return "or";
    }
    return "?";
}

static void indent(FILE* o, int n) { for (int i = 0; i < n; i++) fputs("  ", o); }

static void printExpr(FILE* o, HExpr* e) {
    if (!e) { fputs("null", o); return; }
    switch (e->kind) {
        case HExprKind::IntLit:   fprintf(o, "%d", e->constInt); return;
        case HExprKind::FloatLit: fprintf(o, "%g", e->constFloat); return;
        case HExprKind::StringLit: fprintf(o, "\"%s\"", e->stringVal.c_str()); return;
        case HExprKind::VarRef:   fprintf(o, "%s", e->var ? e->var->name.c_str() : "?"); return;
        case HExprKind::ArrayAddr:
            fprintf(o, "&%s", e->var ? e->var->name.c_str() : "?");
            for (auto* i : e->indices) { fputc('[', o); printExpr(o, i); fputc(']', o); }
            return;
        case HExprKind::Binary:
            fputc('(', o); printExpr(o, e->lhs);
            fprintf(o, " %s ", binOpName(e->binOp));
            printExpr(o, e->rhs); fputc(')', o); return;
        case HExprKind::Unary: {
            const char* s = e->unOp == HUnOp::INeg ? "-" : e->unOp == HUnOp::FNeg ? "-." : "!";
            fputs(s, o); printExpr(o, e->operand); return;
        }
        case HExprKind::Call:
            fprintf(o, "%s(", e->calleeName.c_str());
            for (size_t i = 0; i < e->args.size(); i++) {
                if (i) fputs(", ", o);
                printExpr(o, e->args[i]);
            }
            fputc(')', o); return;
        case HExprKind::Load:
            fputs("load ", o); printExpr(o, e->address); return;
        case HExprKind::Cast:
            fputs("cast ", o); printExpr(o, e->operand); return;
        case HExprKind::SelectBool:
            fputs("<select>", o); return;
    }
}

static void printStmt(FILE* o, HStmt* s, int d) {
    if (!s) return;
    switch (s->kind) {
        case HStmtKind::Block: {
            indent(o, d); fputs("{\n", o);
            for (auto* c : s->stmts) printStmt(o, c, d + 1);
            indent(o, d); fputs("}\n", o); return;
        }
        case HStmtKind::Decl:
            indent(o, d);
            fprintf(o, "decl %s: %s", s->decl ? s->decl->name.c_str() : "?",
                    s->decl && s->decl->type ? s->decl->type->str().c_str() : "?");
            if (s->declInit) { fputs(" = ", o); printExpr(o, s->declInit); }
            fputc('\n', o); return;
        case HStmtKind::Assign:
            indent(o, d); fputs("store ", o);
            printExpr(o, s->rhs); fputs(" -> ", o); printExpr(o, s->lhs); fputc('\n', o); return;
        case HStmtKind::ExprStmt:
            indent(o, d); printExpr(o, s->rhs); fputc('\n', o); return;
        case HStmtKind::If:
            indent(o, d); fputs("if ", o); printExpr(o, s->cond); fputc('\n', o);
            printStmt(o, s->thenBr, d + 1);
            if (s->elseBr) { indent(o, d); fputs("else\n", o); printStmt(o, s->elseBr, d + 1); }
            return;
        case HStmtKind::While:
            indent(o, d); fputs("while ", o); printExpr(o, s->cond); fputc('\n', o);
            printStmt(o, s->body, d + 1); return;
        case HStmtKind::Break: indent(o, d); fputs("break\n", o); return;
        case HStmtKind::Continue: indent(o, d); fputs("continue\n", o); return;
        case HStmtKind::Return:
            indent(o, d); fputs("return", o);
            if (s->retValue) { fputc(' ', o); printExpr(o, s->retValue); }
            fputc('\n', o); return;
        case HStmtKind::AffineFor:
            indent(o, d); fprintf(o, "affine.for %s = %lld to %lld step %lld\n",
                                  s->loopVar ? s->loopVar->name.c_str() : "?",
                                  (long long)s->lowerBound, (long long)s->upperBound,
                                  (long long)s->step);
            printStmt(o, s->body, d + 1); return;
        case HStmtKind::AffineLoad:
            indent(o, d); fputs("affine.load ", o);
            if (s->lhs) fprintf(o, "%s = ", s->lhs->var ? s->lhs->var->name.c_str() : "?");
            fprintf(o, "%s[...]\n", s->buffer ? s->buffer->name.c_str() : "?");
            return;
        case HStmtKind::AffineStore:
            indent(o, d);
            fprintf(o, "affine.store %s[...]\n", s->buffer ? s->buffer->name.c_str() : "?");
            return;
    }
}

void printHIR(HModule& m, FILE* o) {
    fputs("; --- HIR ---\n", o);
    for (auto* g : m.globals) {
        fprintf(o, "global %s: %s\n", g->name.c_str(), g->type->str().c_str());
    }
    for (auto* f : m.functions) {
        if (f->isRuntime) continue;
        fprintf(o, "func %s(", f->name.c_str());
        for (size_t i = 0; i < f->params.size(); i++) {
            if (i) fputs(", ", o);
            fprintf(o, "%s: %s", f->params[i]->name.c_str(), f->params[i]->type->str().c_str());
        }
        fprintf(o, ") -> %s\n", f->retType->str().c_str());
        if (f->body) printStmt(o, f->body, 1);
    }
}

} } // namespace sycc::hir
