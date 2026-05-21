#include "Target/AArch64/AArch64ISelPattern.h"

#include "Target/AArch64/AArch64CallingConv.h"
#include "LIR/LIR.h"
#include "MIR/MIR.h"
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <unordered_map>

namespace sycc { namespace aarch64 {

using namespace mir;

namespace {

AArch64CallingConv callingConv;

bool isMulAddCandidateInst(const mir::Instruction& inst) {
    if (inst.op() != mir::Op::Add) return false;
    for (unsigned i = 0; i < inst.numOperands(); ++i) {
        auto* op = dynamic_cast<mir::Instruction*>(inst.operand(i));
        if (op && op->op() == mir::Op::Mul) return true;
    }
    return false;
}

lir::LRegClass classOf(Type* t) {
    if (t->isF32()) return lir::LRegClass::FPR32;
    if (t->isPtr()) return lir::LRegClass::GPR64;
    return lir::LRegClass::GPR32;
}

struct ISel {
    ISel(Module& mm, std::unique_ptr<lir::LModule>& out) : mm_(mm), out_(out) {}
    Module& mm_;
    std::unique_ptr<lir::LModule>& out_;
    lir::LFunction* curF_ = nullptr;
    lir::LBlock* curB_ = nullptr;
    std::unordered_map<BasicBlock*, lir::LBlock*> bbMap_;
    std::unordered_map<Value*, lir::LReg> vmap_;
    int labelCounter_ = 0;

    lir::LReg regOf(Value* v) {
        auto it = vmap_.find(v);
        if (it != vmap_.end()) return it->second;
        lir::LReg r = curF_->makeVReg(classOf(v->type()));
        vmap_[v] = r;
        curF_->valueReg[v] = r;
        return r;
    }

    lir::LReg loadOperand(Value* v) {
        if (auto* ci = dynamic_cast<ConstInt*>(v)) {
            lir::LReg dst = curF_->makeVReg(classOf(v->type()));
            emitMovI32(dst, ci->value());
            return dst;
        }
        if (auto* cf = dynamic_cast<ConstFloat*>(v)) {
            lir::LReg dst = curF_->makeVReg(lir::LRegClass::FPR32);
            emitMovF32(dst, cf->value());
            return dst;
        }
        if (auto* gv = dynamic_cast<GlobalVariable*>(v)) {
            lir::LReg dst = curF_->makeVReg(lir::LRegClass::GPR64);
            emitAdrp(dst, gv->name());
            return dst;
        }
        if (dynamic_cast<UndefValue*>(v)) {
            lir::LReg dst = curF_->makeVReg(classOf(v->type()));
            emitMovI32(dst, 0);
            return dst;
        }
        return regOf(v);
    }

    void emitMovI32(lir::LReg dst, i32 val) {
        u32 u = static_cast<u32>(val);
        u16 lo = u & 0xFFFF, hi = (u >> 16) & 0xFFFF;
        lir::LInst ins;
        if (u == 0) {
            ins.op = lir::LOp::MOV; ins.defs = {dst};
            lir::LOperand o; o.kind = lir::LOperand::Imm; o.imm = 0; ins.uses.push_back(o);
        } else if (hi == 0) {
            ins.op = lir::LOp::MOV; ins.defs = {dst};
            lir::LOperand o; o.kind = lir::LOperand::Imm; o.imm = lo; ins.uses.push_back(o);
        } else if (lo == 0) {
            ins.op = lir::LOp::MOVZ; ins.defs = {dst};
            lir::LOperand o1; o1.kind = lir::LOperand::Imm; o1.imm = hi; ins.uses.push_back(o1);
            lir::LOperand o2; o2.kind = lir::LOperand::Shift; o2.shiftOp = "lsl"; o2.shiftAmount = 16; ins.uses.push_back(o2);
        } else {
            lir::LInst m1; m1.op = lir::LOp::MOVZ; m1.defs = {dst};
            lir::LOperand o1; o1.kind = lir::LOperand::Imm; o1.imm = lo; m1.uses.push_back(o1);
            curB_->insts.push_back(std::move(m1));
            ins.op = lir::LOp::MOVK; ins.defs = {dst};
            lir::LOperand o2; o2.kind = lir::LOperand::Imm; o2.imm = hi; ins.uses.push_back(o2);
            lir::LOperand o3; o3.kind = lir::LOperand::Shift; o3.shiftOp = "lsl"; o3.shiftAmount = 16; ins.uses.push_back(o3);
        }
        curB_->insts.push_back(std::move(ins));
    }

    void emitMovF32(lir::LReg dst, f32 v) {
        u32 bits; std::memcpy(&bits, &v, 4);
        lir::LReg tmp = curF_->makeVReg(lir::LRegClass::GPR32);
        emitMovI32(tmp, static_cast<i32>(bits));
        lir::LInst ins; ins.op = lir::LOp::FMOV; ins.defs = {dst};
        lir::LOperand o; o.kind = lir::LOperand::Reg; o.reg = tmp; ins.uses.push_back(o);
        curB_->insts.push_back(std::move(ins));
    }

    void emitAdrp(lir::LReg dst, const std::string& sym) {
        lir::LInst a; a.op = lir::LOp::ADRP; a.defs = {dst};
        lir::LOperand s; s.kind = lir::LOperand::SymbolHi; s.sym = sym; a.uses.push_back(s);
        curB_->insts.push_back(std::move(a));
        lir::LInst b; b.op = lir::LOp::ADD_adrp_lo12; b.defs = {dst};
        lir::LOperand r; r.kind = lir::LOperand::Reg; r.reg = dst; b.uses.push_back(r);
        lir::LOperand lo; lo.kind = lir::LOperand::SymbolLo; lo.sym = sym; b.uses.push_back(lo);
        curB_->insts.push_back(std::move(b));
    }

    void emit2(lir::LOp op, lir::LReg dst, lir::LReg a, lir::LReg b) {
        lir::LInst i; i.op = op; i.defs = {dst};
        lir::LOperand ra; ra.kind = lir::LOperand::Reg; ra.reg = a;
        lir::LOperand rb; rb.kind = lir::LOperand::Reg; rb.reg = b;
        i.uses.push_back(ra); i.uses.push_back(rb);
        curB_->insts.push_back(std::move(i));
    }
    void emit1(lir::LOp op, lir::LReg dst, lir::LReg a) {
        lir::LInst i; i.op = op; i.defs = {dst};
        lir::LOperand ra; ra.kind = lir::LOperand::Reg; ra.reg = a;
        i.uses.push_back(ra);
        curB_->insts.push_back(std::move(i));
    }

    void run() {
        out_ = std::make_unique<lir::LModule>();
        for (auto& g : mm_.globals()) out_->globals.push_back(g.get());
        for (auto& f : mm_.functions()) {
            if (f->isDeclaration()) continue;
            auto lf = std::make_unique<lir::LFunction>();
            lf->name = f->name();
            lf->srcF = f.get();
            out_->funcs.push_back(std::move(lf));
        }
        for (auto& lf : out_->funcs) {
            curF_ = lf.get();
            lower(*lf->srcF);
        }
    }

    void lower(Function& f) {
        bbMap_.clear(); vmap_.clear();
        for (auto& bb : f.blocks()) {
            auto lb = std::make_unique<lir::LBlock>();
            char buf[64]; std::snprintf(buf, sizeof(buf), ".L%s_%d", f.name().c_str(), labelCounter_++);
            lb->label = buf;
            lb->srcBB = bb.get();
            bbMap_[bb.get()] = lb.get();
            curF_->blocks.push_back(std::move(lb));
        }
        for (size_t i = 0; i < f.args().size(); i++) {
            auto* arg = f.args()[i].get();
            lir::LReg vr = curF_->makeVReg(classOf(arg->type()));
            vmap_[arg] = vr;
            curF_->valueReg[arg] = vr;
        }
        for (auto& bb : f.blocks()) {
            curB_ = bbMap_[bb.get()];
            for (auto* i = bb->first(); i; i = i->next()) lowerInst(i);
        }
    }

    void lowerInst(Instruction* i) {
        switch (i->op()) {
            case Op::Alloca: return;
            case Op::Load: return lowerLoad(static_cast<LoadInst*>(i));
            case Op::Store: return lowerStore(static_cast<StoreInst*>(i));
            case Op::GEP: return lowerGEP(static_cast<GEPInst*>(i));
            case Op::Add: case Op::Sub: case Op::Mul: case Op::SDiv: case Op::SRem:
            case Op::Shl: case Op::AShr: case Op::LShr:
            case Op::And: case Op::Or: case Op::Xor:
                if (i->op() == Op::Mul && shouldFoldMulIntoAdd(i)) return;
                return lowerIntArith(i);
            case Op::FAdd: case Op::FSub: case Op::FMul: case Op::FDiv:
                return lowerFloatArith(i);
            case Op::Neg: {
                lir::LReg dst = regOf(i); lir::LReg a = loadOperand(i->operand(0));
                emit1(lir::LOp::MVN, dst, a);
                lir::LInst& last = curB_->insts.back();
                last.op = lir::LOp::SUB;
                last.defs = {dst};
                last.uses.clear();
                lir::LOperand zero; zero.kind = lir::LOperand::Reg; zero.reg = curF_->physReg("wzr", lir::LRegClass::GPR32); last.uses.push_back(zero);
                lir::LOperand ra; ra.kind = lir::LOperand::Reg; ra.reg = a; last.uses.push_back(ra);
                return;
            }
            case Op::FNeg: {
                lir::LReg dst = regOf(i); lir::LReg a = loadOperand(i->operand(0));
                emit1(lir::LOp::FNEG, dst, a);
                return;
            }
            case Op::LNot: {
                lir::LReg dst = regOf(i); lir::LReg a = loadOperand(i->operand(0));
                lir::LInst cmp; cmp.op = lir::LOp::CMP_imm;
                lir::LOperand r; r.kind = lir::LOperand::Reg; r.reg = a; cmp.uses.push_back(r);
                lir::LOperand z; z.kind = lir::LOperand::Imm; z.imm = 0; cmp.uses.push_back(z);
                curB_->insts.push_back(std::move(cmp));
                lir::LInst cs; cs.op = lir::LOp::CSET; cs.defs = {dst};
                lir::LOperand c; c.kind = lir::LOperand::CondCode; c.cond = "eq"; cs.uses.push_back(c);
                curB_->insts.push_back(std::move(cs));
                return;
            }
            case Op::ICmpEq: case Op::ICmpNe: case Op::ICmpSlt:
            case Op::ICmpSle: case Op::ICmpSgt: case Op::ICmpSge:
                return lowerICmp(i);
            case Op::FCmpOeq: case Op::FCmpOne: case Op::FCmpOlt:
            case Op::FCmpOle: case Op::FCmpOgt: case Op::FCmpOge:
                return lowerFCmp(i);
            case Op::SIToFP: {
                lir::LReg dst = regOf(i); lir::LReg a = loadOperand(i->operand(0));
                emit1(lir::LOp::SCVTF, dst, a); return;
            }
            case Op::FPToSI: {
                lir::LReg dst = regOf(i); lir::LReg a = loadOperand(i->operand(0));
                emit1(lir::LOp::FCVTZS, dst, a); return;
            }
            case Op::ZExt: case Op::Trunc: case Op::BitCast: {
                lir::LReg dst = regOf(i); lir::LReg a = loadOperand(i->operand(0));
                emit1(lir::LOp::PSEUDO_COPY, dst, a); return;
            }
            case Op::Phi: {
                (void)regOf(i);
                return;
            }
            case Op::Br: {
                auto* br = static_cast<BrInst*>(i);
                lir::LInst ins; ins.op = lir::LOp::B;
                lir::LOperand t; t.kind = lir::LOperand::Label; t.sym = bbMap_[br->dest()]->label;
                ins.uses.push_back(t);
                ins.src = i;
                curB_->insts.push_back(std::move(ins));
                curB_->succs.push_back(bbMap_[br->dest()]);
                return;
            }
            case Op::CondBr: {
                auto* cb = static_cast<CondBrInst*>(i);
                lir::LReg c = loadOperand(cb->condition());
                lir::LInst cbz; cbz.op = lir::LOp::CBNZ;
                lir::LOperand r; r.kind = lir::LOperand::Reg; r.reg = c; cbz.uses.push_back(r);
                lir::LOperand lt; lt.kind = lir::LOperand::Label; lt.sym = bbMap_[cb->trueDest()]->label;
                cbz.uses.push_back(lt);
                cbz.src = i;
                curB_->insts.push_back(std::move(cbz));
                lir::LInst b; b.op = lir::LOp::B;
                lir::LOperand lf; lf.kind = lir::LOperand::Label; lf.sym = bbMap_[cb->falseDest()]->label;
                b.uses.push_back(lf);
                b.src = i;
                curB_->insts.push_back(std::move(b));
                curB_->succs.push_back(bbMap_[cb->trueDest()]);
                curB_->succs.push_back(bbMap_[cb->falseDest()]);
                return;
            }
            case Op::Ret: {
                auto* r = static_cast<RetInst*>(i);
                if (r->hasValue()) {
                    lir::LReg v = loadOperand(r->value());
                    std::string phys = r->value()->type()->isF32()
                        ? callingConv.floatReturnReg()
                        : callingConv.integerReturnReg();
                    if (r->value()->type()->isI32() && !phys.empty() && phys[0] == 'x') phys[0] = 'w';
                    lir::LReg pr = curF_->physReg(phys, classOf(r->value()->type()));
                    emit1(lir::LOp::PSEUDO_COPY, pr, v);
                }
                lir::LInst ret; ret.op = lir::LOp::RET;
                ret.src = i;
                curB_->insts.push_back(std::move(ret));
                return;
            }
            case Op::Call: return lowerCall(static_cast<CallInst*>(i));
            case Op::Select: return lowerSelect(static_cast<SelectInst*>(i));
            case Op::VAdd: case Op::VSub: case Op::VMul:
            case Op::VFAdd: case Op::VFMul:
                return lowerVecArith(i);
            case Op::VLoad: return lowerVLoad(i);
            case Op::VStore: return lowerVStore(i);
            case Op::VDup: return lowerVDup(i);
            case Op::VExtract: return lowerVExtract(i);
            default: return;
        }
    }

    bool shouldFoldMulIntoAdd(Instruction* i) {
        if (!i || i->op() != Op::Mul) return false;
        if (i->users().size() != 1) return false;
        auto* user = dynamic_cast<Instruction*>(i->users()[0]);
        if (!user || user->op() != Op::Add) return false;
        return isMulAddCandidateInst(*user);
    }

    void lowerIntArith(Instruction* i) {
        lir::LReg dst = regOf(i);
        if (i->op() == Op::Add && isMulAddCandidateInst(*i)) {
            auto* mul = dynamic_cast<Instruction*>(i->operand(0));
            Value* acc = i->operand(1);
            if (!mul || mul->op() != Op::Mul) {
                mul = dynamic_cast<Instruction*>(i->operand(1));
                acc = i->operand(0);
            }
            if (mul && mul->op() == Op::Mul && mul->numOperands() == 2) {
                lir::LReg a = loadOperand(mul->operand(0));
                lir::LReg b = loadOperand(mul->operand(1));
                lir::LReg c = loadOperand(acc);
                lir::LInst madd;
                madd.op = lir::LOp::MADD;
                madd.defs = {dst};
                lir::LOperand ra; ra.kind = lir::LOperand::Reg; ra.reg = a; madd.uses.push_back(ra);
                lir::LOperand rb; rb.kind = lir::LOperand::Reg; rb.reg = b; madd.uses.push_back(rb);
                lir::LOperand rc; rc.kind = lir::LOperand::Reg; rc.reg = c; madd.uses.push_back(rc);
                curB_->insts.push_back(std::move(madd));
                return;
            }
        }
        lir::LReg a = loadOperand(i->operand(0));
        lir::LReg b = loadOperand(i->operand(1));
        lir::LOp op;
        switch (i->op()) {
            case Op::Add: op = lir::LOp::ADD; break;
            case Op::Sub: op = lir::LOp::SUB; break;
            case Op::Mul: op = lir::LOp::MUL; break;
            case Op::SDiv: op = lir::LOp::SDIV; break;
            case Op::Shl: op = lir::LOp::LSL; break;
            case Op::AShr: op = lir::LOp::ASR; break;
            case Op::LShr: op = lir::LOp::LSR; break;
            case Op::And: op = lir::LOp::AND; break;
            case Op::Or: op = lir::LOp::ORR; break;
            case Op::Xor: op = lir::LOp::EOR; break;
            case Op::SRem: {
                lir::LReg tmp = curF_->makeVReg(lir::LRegClass::GPR32);
                emit2(lir::LOp::SDIV, tmp, a, b);
                lir::LInst ins; ins.op = lir::LOp::MSUB; ins.defs = {dst};
                lir::LOperand rA; rA.kind = lir::LOperand::Reg; rA.reg = tmp; ins.uses.push_back(rA);
                lir::LOperand rB; rB.kind = lir::LOperand::Reg; rB.reg = b;   ins.uses.push_back(rB);
                lir::LOperand rC; rC.kind = lir::LOperand::Reg; rC.reg = a;   ins.uses.push_back(rC);
                curB_->insts.push_back(std::move(ins));
                return;
            }
            default: return;
        }
        emit2(op, dst, a, b);
    }

    void lowerFloatArith(Instruction* i) {
        lir::LReg dst = regOf(i);
        lir::LReg a = loadOperand(i->operand(0));
        lir::LReg b = loadOperand(i->operand(1));
        lir::LOp op;
        switch (i->op()) {
            case Op::FAdd: op = lir::LOp::FADD; break;
            case Op::FSub: op = lir::LOp::FSUB; break;
            case Op::FMul: op = lir::LOp::FMUL; break;
            case Op::FDiv: op = lir::LOp::FDIV; break;
            default: return;
        }
        emit2(op, dst, a, b);
    }

    void lowerICmp(Instruction* i) {
        lir::LReg dst = regOf(i);
        lir::LReg a = loadOperand(i->operand(0));
        lir::LReg b = loadOperand(i->operand(1));
        lir::LInst cmp; cmp.op = lir::LOp::CMP;
        lir::LOperand ra; ra.kind = lir::LOperand::Reg; ra.reg = a; cmp.uses.push_back(ra);
        lir::LOperand rb; rb.kind = lir::LOperand::Reg; rb.reg = b; cmp.uses.push_back(rb);
        curB_->insts.push_back(std::move(cmp));
        const char* cc = "eq";
        switch (i->op()) {
            case Op::ICmpEq: cc = "eq"; break;
            case Op::ICmpNe: cc = "ne"; break;
            case Op::ICmpSlt: cc = "lt"; break;
            case Op::ICmpSle: cc = "le"; break;
            case Op::ICmpSgt: cc = "gt"; break;
            case Op::ICmpSge: cc = "ge"; break;
            default: break;
        }
        lir::LInst cs; cs.op = lir::LOp::CSET; cs.defs = {dst};
        lir::LOperand c; c.kind = lir::LOperand::CondCode; c.cond = cc; cs.uses.push_back(c);
        curB_->insts.push_back(std::move(cs));
    }

    void lowerFCmp(Instruction* i) {
        lir::LReg dst = regOf(i);
        lir::LReg a = loadOperand(i->operand(0));
        lir::LReg b = loadOperand(i->operand(1));
        lir::LInst cmp; cmp.op = lir::LOp::FCMP;
        lir::LOperand ra; ra.kind = lir::LOperand::Reg; ra.reg = a; cmp.uses.push_back(ra);
        lir::LOperand rb; rb.kind = lir::LOperand::Reg; rb.reg = b; cmp.uses.push_back(rb);
        curB_->insts.push_back(std::move(cmp));
        const char* cc = "eq";
        switch (i->op()) {
            case Op::FCmpOeq: cc = "eq"; break;
            case Op::FCmpOne: cc = "ne"; break;
            case Op::FCmpOlt: cc = "mi"; break;
            case Op::FCmpOle: cc = "ls"; break;
            case Op::FCmpOgt: cc = "gt"; break;
            case Op::FCmpOge: cc = "ge"; break;
            default: break;
        }
        lir::LInst cs; cs.op = lir::LOp::CSET; cs.defs = {dst};
        lir::LOperand c; c.kind = lir::LOperand::CondCode; c.cond = cc; cs.uses.push_back(c);
        curB_->insts.push_back(std::move(cs));
    }

    void lowerLoad(LoadInst* ld) {
        lir::LReg dst = regOf(ld);
        lir::LReg ptr = loadOperand(ld->pointer());
        lir::LInst ins;
        ins.op = lir::LOp::LDR_imm;
        ins.defs = {dst};
        lir::LOperand p; p.kind = lir::LOperand::Reg; p.reg = ptr; ins.uses.push_back(p);
        lir::LOperand off; off.kind = lir::LOperand::Imm; off.imm = 0; ins.uses.push_back(off);
        curB_->insts.push_back(std::move(ins));
    }

    void lowerStore(StoreInst* st) {
        lir::LReg val = loadOperand(st->value());
        lir::LReg ptr = loadOperand(st->pointer());
        lir::LInst ins;
        ins.op = lir::LOp::STR_imm;
        lir::LOperand v; v.kind = lir::LOperand::Reg; v.reg = val; ins.uses.push_back(v);
        lir::LOperand p; p.kind = lir::LOperand::Reg; p.reg = ptr; ins.uses.push_back(p);
        lir::LOperand off; off.kind = lir::LOperand::Imm; off.imm = 0; ins.uses.push_back(off);
        curB_->insts.push_back(std::move(ins));
    }

    void lowerGEP(GEPInst* g) {
        lir::LReg dst = regOf(g);
        lir::LReg base = loadOperand(g->base());
        i64 elemSize = g->sourceType()->isArray()
                       ? g->sourceType()->elem()->sizeBytes()
                       : g->sourceType()->sizeBytes();
        Value* idxV = nullptr;
        if (g->sourceType()->isArray() && g->numIndices() >= 2) idxV = g->index(1);
        else idxV = g->index(0);
        lir::LReg idx = loadOperand(idxV);
        lir::LReg idxX = curF_->makeVReg(lir::LRegClass::GPR64);
        lir::LInst s; s.op = lir::LOp::SXTW; s.defs = {idxX};
        lir::LOperand ro; ro.kind = lir::LOperand::Reg; ro.reg = idx; s.uses.push_back(ro);
        curB_->insts.push_back(std::move(s));
        if (elemSize == 1) {
            emit2(lir::LOp::ADD, dst, base, idxX);
        } else {
            int sh = 0; i64 e = elemSize;
            while (e > 1) { e >>= 1; sh++; }
            if ((1LL << sh) == elemSize) {
                lir::LInst add; add.op = lir::LOp::ADD_shifted; add.defs = {dst};
                lir::LOperand rB; rB.kind = lir::LOperand::Reg; rB.reg = base; add.uses.push_back(rB);
                lir::LOperand rI; rI.kind = lir::LOperand::Reg; rI.reg = idxX; add.uses.push_back(rI);
                lir::LOperand sh1; sh1.kind = lir::LOperand::Shift; sh1.shiftOp = "lsl"; sh1.shiftAmount = sh;
                add.uses.push_back(sh1);
                curB_->insts.push_back(std::move(add));
            } else {
                lir::LReg esz = curF_->makeVReg(lir::LRegClass::GPR64);
                lir::LReg tmp = curF_->makeVReg(lir::LRegClass::GPR64);
                {
                    lir::LReg esz32 = curF_->makeVReg(lir::LRegClass::GPR32);
                    emitMovI32(esz32, static_cast<i32>(elemSize));
                    lir::LInst m; m.op = lir::LOp::SXTW; m.defs = {esz};
                    lir::LOperand r; r.kind = lir::LOperand::Reg; r.reg = esz32; m.uses.push_back(r);
                    curB_->insts.push_back(std::move(m));
                }
                emit2(lir::LOp::MUL, tmp, idxX, esz);
                emit2(lir::LOp::ADD, dst, base, tmp);
            }
        }
    }

    void lowerCall(CallInst* c) {
        unsigned nI = 0, nF = 0;
        int stackOff = 0;
        auto intArgRegs = callingConv.integerArgRegs();
        auto floatArgRegs = callingConv.floatArgRegs();
        for (unsigned k = 0; k < c->numArgs(); k++) {
            Value* a = c->arg(k);
            lir::LReg v = loadOperand(a);
            if (a->type()->isF32()) {
                if (nF < floatArgRegs.size()) {
                    lir::LReg pr = curF_->physReg(floatArgRegs[nF], lir::LRegClass::FPR32);
                    emit1(lir::LOp::PSEUDO_COPY, pr, v);
                    nF++;
                } else {
                    lir::LInst st; st.op = lir::LOp::STR_imm;
                    lir::LOperand rv; rv.kind = lir::LOperand::Reg; rv.reg = v; st.uses.push_back(rv);
                    lir::LOperand rp; rp.kind = lir::LOperand::Reg; rp.reg = curF_->physReg("sp", lir::LRegClass::GPR64); st.uses.push_back(rp);
                    lir::LOperand ro; ro.kind = lir::LOperand::Imm; ro.imm = stackOff; st.uses.push_back(ro);
                    curB_->insts.push_back(std::move(st));
                    stackOff += 8;
                }
            } else {
                bool isPtr = a->type()->isPtr();
                if (nI < intArgRegs.size()) {
                    std::string regName = intArgRegs[nI];
                    if (!isPtr && !regName.empty() && regName[0] == 'x') regName[0] = 'w';
                    lir::LReg pr = curF_->physReg(regName, isPtr ? lir::LRegClass::GPR64 : lir::LRegClass::GPR32);
                    emit1(lir::LOp::PSEUDO_COPY, pr, v);
                    nI++;
                } else {
                    lir::LInst st; st.op = lir::LOp::STR_imm;
                    lir::LOperand rv; rv.kind = lir::LOperand::Reg; rv.reg = v; st.uses.push_back(rv);
                    lir::LOperand rp; rp.kind = lir::LOperand::Reg; rp.reg = curF_->physReg("sp", lir::LRegClass::GPR64); st.uses.push_back(rp);
                    lir::LOperand ro; ro.kind = lir::LOperand::Imm; ro.imm = stackOff; st.uses.push_back(ro);
                    curB_->insts.push_back(std::move(st));
                    stackOff += 8;
                }
            }
        }
        lir::LInst bl; bl.op = lir::LOp::BL;
        lir::LOperand t; t.kind = lir::LOperand::Label; t.sym = c->callee()->name();
        bl.uses.push_back(t);
        bl.src = c;
        curB_->insts.push_back(std::move(bl));
        if (stackOff > curF_->outgoingArgsArea) curF_->outgoingArgsArea = stackOff;
        if (c->hasResult()) {
            std::string phys = c->type()->isF32()
                ? callingConv.floatReturnReg()
                : callingConv.integerReturnReg();
            if (c->type()->isI32() && !phys.empty() && phys[0] == 'x') phys[0] = 'w';
            lir::LReg pr = curF_->physReg(phys, classOf(c->type()));
            lir::LReg dst = regOf(c);
            emit1(lir::LOp::PSEUDO_COPY, dst, pr);
        }
    }

    void lowerSelect(SelectInst* s) {
        lir::LReg dst = regOf(s);
        lir::LReg cond = loadOperand(s->cond());
        lir::LReg tV = loadOperand(s->trueVal());
        lir::LReg fV = loadOperand(s->falseVal());
        lir::LInst cmp; cmp.op = lir::LOp::CMP_imm;
        lir::LOperand rC; rC.kind = lir::LOperand::Reg; rC.reg = cond; cmp.uses.push_back(rC);
        lir::LOperand z;  z.kind = lir::LOperand::Imm; z.imm = 0; cmp.uses.push_back(z);
        curB_->insts.push_back(std::move(cmp));
        lir::LInst csel; csel.op = lir::LOp::CSEL; csel.defs = {dst};
        lir::LOperand rt; rt.kind = lir::LOperand::Reg; rt.reg = tV; csel.uses.push_back(rt);
        lir::LOperand rf; rf.kind = lir::LOperand::Reg; rf.reg = fV; csel.uses.push_back(rf);
        lir::LOperand cc; cc.kind = lir::LOperand::CondCode; cc.cond = "ne"; csel.uses.push_back(cc);
        curB_->insts.push_back(std::move(csel));
    }

    void lowerVecArith(Instruction* i) {
        lir::LReg dst = regOf(i);
        lir::LReg a = loadOperand(i->operand(0));
        lir::LReg b = loadOperand(i->operand(1));
        lir::LOp op;
        switch (i->op()) {
            case Op::VAdd:  op = lir::LOp::ADDV; break;
            case Op::VSub:  op = lir::LOp::SUBV; break;
            case Op::VMul:  op = lir::LOp::MULV; break;
            case Op::VFAdd: op = lir::LOp::FADDV; break;
            case Op::VFMul: op = lir::LOp::FMULV; break;
            default: return;
        }
        emit2(op, dst, a, b);
    }

    void lowerVLoad(Instruction* i) {
        lir::LReg dst = regOf(i);
        lir::LReg ptr = loadOperand(i->operand(0));
        lir::LInst ins;
        ins.op = lir::LOp::LD1;
        ins.defs = {dst};
        lir::LOperand p; p.kind = lir::LOperand::Reg; p.reg = ptr; ins.uses.push_back(p);
        curB_->insts.push_back(std::move(ins));
    }

    void lowerVStore(Instruction* i) {
        lir::LReg val = loadOperand(i->operand(0));
        lir::LReg ptr = loadOperand(i->operand(1));
        lir::LInst ins;
        ins.op = lir::LOp::ST1;
        lir::LOperand v; v.kind = lir::LOperand::Reg; v.reg = val; ins.uses.push_back(v);
        lir::LOperand p; p.kind = lir::LOperand::Reg; p.reg = ptr; ins.uses.push_back(p);
        curB_->insts.push_back(std::move(ins));
    }

    void lowerVDup(Instruction* i) {
        lir::LReg dst = regOf(i);
        lir::LReg src = loadOperand(i->operand(0));
        lir::LInst ins;
        ins.op = lir::LOp::DUP;
        ins.defs = {dst};
        lir::LOperand s; s.kind = lir::LOperand::Reg; s.reg = src; ins.uses.push_back(s);
        curB_->insts.push_back(std::move(ins));
    }

    void lowerVExtract(Instruction* i) {
        lir::LReg dst = regOf(i);
        lir::LReg src = loadOperand(i->operand(0));
        lir::LInst ins;
        ins.op = lir::LOp::EXTRACT;
        ins.defs = {dst};
        lir::LOperand s; s.kind = lir::LOperand::Reg; s.reg = src; ins.uses.push_back(s);
        // Index is operand(1)
        auto* idx = dynamic_cast<ConstInt*>(i->operand(1));
        lir::LOperand off; off.kind = lir::LOperand::Imm; off.imm = idx ? idx->value() : 0;
        ins.uses.push_back(off);
        curB_->insts.push_back(std::move(ins));
    }
};

} // namespace

std::unique_ptr<lir::LModule> AArch64ISelPattern::select(mir::Module& module) const {
    std::unique_ptr<lir::LModule> out;
    ISel s(module, out);
    s.run();
    return out;
}

bool AArch64ISelPattern::isMulAddCandidate(const mir::Instruction& inst) const {
    return isMulAddCandidateInst(inst);
}

} } // namespace sycc::aarch64
