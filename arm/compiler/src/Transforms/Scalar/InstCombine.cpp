#include "Transforms/Passes.h"
#include "MIR/IRBuilder.h"

namespace sycc { namespace mir {

class InstCombine : public FunctionPassBase {
public:
    const char* name() const override { return "InstCombine"; }
    PreservedAnalyses runOnFunction(Function& f, AnalysisManager&) override {
        bool any = false;
        bool changed = true;
        while (changed) {
            changed = false;
            for (auto& bb : f.blocks()) {
                for (auto* i = bb->first(); i;) {
                    auto* next = i->next();
                    if (tryFold(i)) { changed = true; any = true; }
                    i = next;
                }
            }
        }
        return any ? PreservedAnalyses::none() : PreservedAnalyses::all();
    }
private:
    static ConstInt* CI(Value* v) { return dynamic_cast<ConstInt*>(v); }
    static ConstFloat* CF(Value* v) { return dynamic_cast<ConstFloat*>(v); }
    static bool isPowerOfTwo(i64 v) {
        return v > 0 && (v & (v - 1)) == 0;
    }
    static int log2Pow2(i64 v) {
        int k = 0;
        while (v > 1) {
            v >>= 1;
            k++;
        }
        return k;
    }
    static bool replace(Instruction* i, Value* v) {
        i->replaceAllUsesWith(v);
        if (i->parent()) i->parent()->removeInst(i);
        return true;
    }
    static GenericInst* insertBinaryBefore(Instruction* before, Op op, Value* a, Value* b) {
        auto* inst = new GenericInst(op, Type::getI32(), a, b);
        before->parent()->parent()->trackInst(inst);
        before->parent()->insertBefore(before, inst);
        return inst;
    }
    static Value* buildSignedDivPow2(Instruction* before, Value* value, i64 divisor) {
        int shift = log2Pow2(divisor);
        auto* sign = insertBinaryBefore(before, Op::AShr, value, ConstInt::get(31));
        auto* bias = insertBinaryBefore(before, Op::And, sign, ConstInt::get((i32)divisor - 1));
        auto* adjusted = insertBinaryBefore(before, Op::Add, value, bias);
        return insertBinaryBefore(before, Op::AShr, adjusted, ConstInt::get(shift));
    }
    static void normComm(Instruction* i, bool c) {
        if (!c) return;
        if ((CI(i->operand(0)) || CF(i->operand(0)))
            && !(CI(i->operand(1)) || CF(i->operand(1)))) {
            Value* a = i->operand(0); Value* b = i->operand(1);
            i->setOperand(0, b); i->setOperand(1, a);
        }
    }
    bool tryFold(Instruction* i) {
        switch (i->op()) {
            case Op::Add: return foldAdd(i);
            case Op::Sub: return foldSub(i);
            case Op::Mul: return foldMul(i);
            case Op::SDiv: return foldSDiv(i);
            case Op::SRem: return foldSRem(i);
            case Op::FAdd: if (auto *a=CF(i->operand(0)),*b=CF(i->operand(1)); a&&b) return replace(i, ConstFloat::get(a->value()+b->value())); return false;
            case Op::FSub: if (auto *a=CF(i->operand(0)),*b=CF(i->operand(1)); a&&b) return replace(i, ConstFloat::get(a->value()-b->value())); return false;
            case Op::FMul: if (auto *a=CF(i->operand(0)),*b=CF(i->operand(1)); a&&b) return replace(i, ConstFloat::get(a->value()*b->value())); return false;
            case Op::FDiv: if (auto *a=CF(i->operand(0)),*b=CF(i->operand(1)); a&&b&&b->value()!=0) return replace(i, ConstFloat::get(a->value()/b->value())); return false;
            case Op::Neg: if (auto* c = CI(i->operand(0))) return replace(i, ConstInt::get(-c->value())); return false;
            case Op::FNeg: if (auto* c = CF(i->operand(0))) return replace(i, ConstFloat::get(-c->value())); return false;
            case Op::LNot: if (auto* c = CI(i->operand(0))) return replace(i, ConstInt::getBool(c->value() == 0)); return false;
            case Op::SIToFP: if (auto* c = CI(i->operand(0))) return replace(i, ConstFloat::get((f32)c->value())); return false;
            case Op::FPToSI: if (auto* c = CF(i->operand(0))) return replace(i, ConstInt::get((i32)c->value())); return false;
            case Op::ZExt: if (auto* c = CI(i->operand(0))) return replace(i, ConstInt::get(c->value() & 1)); return false;
            case Op::Trunc: if (auto* c = CI(i->operand(0))) return replace(i, ConstInt::get(c->value() & 1)); return false;
            case Op::Shl: return foldShl(i);
            case Op::AShr: return foldAShr(i);
            case Op::ICmpEq: case Op::ICmpNe:
            case Op::ICmpSlt: case Op::ICmpSle: case Op::ICmpSgt: case Op::ICmpSge:
                return foldICmp(i);
            case Op::FCmpOeq: case Op::FCmpOne:
            case Op::FCmpOlt: case Op::FCmpOle: case Op::FCmpOgt: case Op::FCmpOge:
                return foldFCmp(i);
            default: return false;
        }
    }
    bool foldAdd(Instruction* i) {
        normComm(i, true);
        auto* l = i->operand(0); auto* r = i->operand(1);
        if (auto *a = CI(l), *b = CI(r); a && b) return replace(i, ConstInt::get(a->value() + b->value()));
        if (auto* b = CI(r)) if (b->value() == 0) return replace(i, l);
        return false;
    }
    bool foldSub(Instruction* i) {
        auto* l = i->operand(0); auto* r = i->operand(1);
        if (auto *a = CI(l), *b = CI(r); a && b) return replace(i, ConstInt::get(a->value() - b->value()));
        if (auto* b = CI(r)) if (b->value() == 0) return replace(i, l);
        if (l == r) return replace(i, ConstInt::get(0));
        return false;
    }
    bool foldMul(Instruction* i) {
        normComm(i, true);
        auto* l = i->operand(0); auto* r = i->operand(1);
        if (auto *a = CI(l), *b = CI(r); a && b) return replace(i, ConstInt::get((i32)((i64)a->value() * b->value())));
        if (auto* b = CI(r)) {
            if (b->value() == 0) return replace(i, ConstInt::get(0));
            if (b->value() == 1) return replace(i, l);
            if (b->value() == -1) {
                auto* neg = new GenericInst(Op::Neg, Type::getI32(), l);
                i->parent()->parent()->trackInst(neg);
                i->parent()->insertBefore(i, neg);
                return replace(i, neg);
            }
            i32 v = b->value();
            if (v > 0 && (v & (v - 1)) == 0) {
                int k = 0; i32 t = v; while (t > 1) { t >>= 1; k++; }
                auto* sh = new GenericInst(Op::Shl, Type::getI32(), l, ConstInt::get(k));
                i->parent()->parent()->trackInst(sh);
                i->parent()->insertBefore(i, sh);
                return replace(i, sh);
            }
        }
        return false;
    }
    bool foldSDiv(Instruction* i) {
        auto* l = i->operand(0); auto* r = i->operand(1);
        if (auto *a = CI(l), *b = CI(r); a && b && b->value() != 0) return replace(i, ConstInt::get(a->value() / b->value()));
        if (auto* b = CI(r)) if (b->value() == 1) return replace(i, l);
        if (auto* b = CI(r)) {
            i64 divisor = b->value();
            i64 absDivisor = divisor < 0 ? -divisor : divisor;
            if (divisor != -2147483648LL && isPowerOfTwo(absDivisor) && absDivisor > 1) {
                auto* q = buildSignedDivPow2(i, l, absDivisor);
                if (divisor < 0) {
                    auto* neg = new GenericInst(Op::Neg, Type::getI32(), q);
                    i->parent()->parent()->trackInst(neg);
                    i->parent()->insertBefore(i, neg);
                    return replace(i, neg);
                }
                return replace(i, q);
            }
        }
        return false;
    }
    bool foldSRem(Instruction* i) {
        auto* l = i->operand(0); auto* r = i->operand(1);
        if (auto *a = CI(l), *b = CI(r); a && b && b->value() != 0) return replace(i, ConstInt::get(a->value() % b->value()));
        if (auto* b = CI(r)) if (b->value() == 1 || b->value() == -1) return replace(i, ConstInt::get(0));
        if (auto* b = CI(r)) {
            i64 divisor = b->value();
            i64 absDivisor = divisor < 0 ? -divisor : divisor;
            if (divisor != -2147483648LL && isPowerOfTwo(absDivisor) && absDivisor > 1) {
                // If all users compare with 0, emit And(x, mask) for tbz folding
                bool allCmpZero = !i->users().empty();
                for (auto* u : i->users()) {
                    auto* ci = dynamic_cast<Instruction*>(u);
                    if (!ci || (ci->op() != Op::ICmpEq && ci->op() != Op::ICmpNe)) { allCmpZero = false; break; }
                    auto* z = CI(ci->operand(1));
                    if (!z || z->value() != 0) { allCmpZero = false; break; }
                }
                if (allCmpZero) {
                    auto* mask = insertBinaryBefore(i, Op::And, l, ConstInt::get((i32)(absDivisor - 1)));
                    return replace(i, mask);
                }
                int shift = log2Pow2(absDivisor);
                auto* q = buildSignedDivPow2(i, l, absDivisor);
                auto* scaled = insertBinaryBefore(i, Op::Shl, q, ConstInt::get(shift));
                auto* rem = insertBinaryBefore(i, Op::Sub, l, scaled);
                return replace(i, rem);
            }
        }
        return false;
    }
    bool foldShl(Instruction* i) {
        if (auto *a = CI(i->operand(0)), *b = CI(i->operand(1)); a && b) {
            return replace(i, ConstInt::get(a->value() << (b->value() & 31)));
        }
        return false;
    }
    bool foldAShr(Instruction* i) {
        if (auto *a = CI(i->operand(0)), *b = CI(i->operand(1)); a && b) {
            return replace(i, ConstInt::get(a->value() >> (b->value() & 31)));
        }
        return false;
    }
    bool foldICmp(Instruction* i) {
        auto* l = i->operand(0); auto* r = i->operand(1);
        if (auto *a = CI(l), *b = CI(r); a && b) {
            i32 x = a->value(), y = b->value();
            bool v;
            switch (i->op()) {
                case Op::ICmpEq: v = x == y; break;
                case Op::ICmpNe: v = x != y; break;
                case Op::ICmpSlt: v = x < y; break;
                case Op::ICmpSle: v = x <= y; break;
                case Op::ICmpSgt: v = x > y; break;
                case Op::ICmpSge: v = x >= y; break;
                default: return false;
            }
            return replace(i, ConstInt::getBool(v));
        }
        if (l == r) {
            switch (i->op()) {
                case Op::ICmpEq: case Op::ICmpSle: case Op::ICmpSge:
                    return replace(i, ConstInt::getBool(true));
                case Op::ICmpNe: case Op::ICmpSlt: case Op::ICmpSgt:
                    return replace(i, ConstInt::getBool(false));
                default: break;
            }
        }
        return false;
    }
    bool foldFCmp(Instruction* i) {
        auto* l = i->operand(0); auto* r = i->operand(1);
        if (auto *a = CF(l), *b = CF(r); a && b) {
            f32 x = a->value(), y = b->value();
            bool v;
            switch (i->op()) {
                case Op::FCmpOeq: v = x == y; break;
                case Op::FCmpOne: v = x != y; break;
                case Op::FCmpOlt: v = x <  y; break;
                case Op::FCmpOle: v = x <= y; break;
                case Op::FCmpOgt: v = x >  y; break;
                case Op::FCmpOge: v = x >= y; break;
                default: return false;
            }
            return replace(i, ConstInt::getBool(v));
        }
        return false;
    }
};
FunctionPassBase* createInstCombine() { return new InstCombine(); }

} }
