#include "Target/AArch64/AArch64AsmPrinter.h"
#include <cstring>
#include <cstdlib>

namespace sycc { namespace aarch64 {

namespace {

bool isLowBitsMask(i32 v) {
    u32 x = (u32)v;
    return x != 0 && x != 0xFFFFFFFFu && ((x + 1) & x) == 0;
}

i32 floorLog2(i32 x) {
    if (x <= 1) return 0;
    i32 r = 0;
    while (x > 1) { x >>= 1; r++; }
    return r;
}

bool isPowerOf2Signed(i32 d) {
    if (d == 0 || d == i32(0x80000000)) return false;
    if (d < 0) d = -d;
    return (d & (d - 1)) == 0;
}

struct DivMagic { i32 magic; i32 shift; };

DivMagic computeDivMagic(i32 d) {
    bool neg = false;
    if (d < 0) { d = -d; neg = true; }
    i64 ad = d;
    i64 two31 = i64(0x80000000);
    i64 anc = two31 - 1 - (two31 - 1) % ad;
    i64 p = 31;
    i64 q1 = two31 / anc;
    i64 r1 = two31 - q1 * anc;
    i64 q2 = two31 / ad;
    i64 r2 = two31 - q2 * ad;
    do {
        p++;
        q1 *= 2; r1 *= 2;
        if (r1 >= anc) { q1++; r1 -= anc; }
        q2 *= 2; r2 *= 2;
        if (r2 >= ad)  { q2++; r2 -= ad; }
    } while (q1 < ad - r2 || (q1 == ad - r2 && r1 == 0));
    i32 magic = i32(q2 + 1);
    if (neg) magic = -magic;
    return {magic, i32(p - 32)};
}

} // namespace

void AsmPrinter::emitFunction(mir::Function& f) {
    curF_ = &f;
    label_.clear(); blkCounter_ = 0; trampCounter_ = 0;
    reg_.clear(); slot_.clear(); csSlot_.clear();
    calleeSavedIntUsed_.clear(); calleeSavedFloatUsed_.clear();
    computeReachable(f);
    allocateSlots(f);
    tryAllocateRegs(f);

    fprintf(out_, "\n.globl %s\n%s:\n", f.name().c_str(), f.name().c_str());
    // Prologue.
    // sub sp immediate range: imm12 scaled up to 4095; with LSL #12: multiples of 4096 up to ~16M.
    if (frameSize_ <= 4095) fprintf(out_, "  sub sp, sp, #%d\n", frameSize_);
    else if ((frameSize_ & 0xFFF) == 0 && frameSize_ <= 4095 * 4096) {
        fprintf(out_, "  sub sp, sp, #%d\n", frameSize_);
    } else {
        materializeI32(frameSize_, "w12");
        fprintf(out_, "  sub sp, sp, w12, sxtw\n");
    }
    int fpSlot = frameSize_ - 16;
    if (fpSlot >= 0 && fpSlot <= 504) fprintf(out_, "  stp x29, x30, [sp, #%d]\n", fpSlot);
    else {
        materializeI32(fpSlot, "w12");
        fprintf(out_, "  add x11, sp, w12, sxtw\n  stp x29, x30, [x11]\n");
    }
    if (fpSlot <= 4095) fprintf(out_, "  add x29, sp, #%d\n", fpSlot);
    else { materializeI32(fpSlot, "w12"); fprintf(out_, "  add x29, sp, w12, sxtw\n"); }

    // Save callee-saved regs.
    auto emitSaveRestore = [&](const std::string& reg, int off, bool isStore, bool isFloat) {
        std::string r = reg;
        if (!isFloat && r[0] == 'w') r[0] = 'x';
        if (isFloat && r[0] == 's') r[0] = 'd';
        // LDR/STR imm with 64-bit reg: offset must be in [0, 32760] with 8-byte alignment.
        if (off >= 0 && off <= 32760) {
            fprintf(out_, "  %s %s, [sp, #%d]\n", isStore ? "str" : "ldr", r.c_str(), off);
        } else {
            materializeI32(off, "w12");
            fprintf(out_, "  add x12, sp, w12, sxtw\n");
            fprintf(out_, "  %s %s, [x12]\n", isStore ? "str" : "ldr", r.c_str());
        }
    };
    for (auto& r : calleeSavedIntUsed_) emitSaveRestore(r, csSlot_[r], true, false);
    for (auto& r : calleeSavedFloatUsed_) emitSaveRestore(r, csSlot_[r], true, true);

    // Spill arguments into their slots.
    // If an argument has an assigned register (by RegAlloc), also copy the arg
    // into that register (since the Argument's value comes from a parameter
    // register that differs from the allocated register).
    {
        unsigned nI = 0, nF = 0, stackOff = 0;
        for (auto& arg : f.args()) {
            auto it = slot_.find(arg.get());
            if (it == slot_.end()) continue;
            int off = it->second;
            auto rit = reg_.find(arg.get());
            bool hasReg = (rit != reg_.end() && !rit->second.empty());
            if (arg->type()->isF32()) {
                if (nF < 8) {
                    char s[8]; std::snprintf(s, sizeof(s), "s%u", nF);
                    emitStoreSlot(s, off);
                    if (hasReg && rit->second != s) {
                        fprintf(out_, "  fmov %s, %s\n", rit->second.c_str(), s);
                    }
                    nF++;
                } else {
                    fprintf(out_, "  ldr s10, [sp, #%d]\n", frameSize_ + (int)stackOff);
                    emitStoreSlot("s10", off);
                    if (hasReg) fprintf(out_, "  fmov %s, s10\n", rit->second.c_str());
                    stackOff += 8;
                }
            } else if (arg->type()->isPtr()) {
                if (nI < 8) {
                    char s[8]; std::snprintf(s, sizeof(s), "x%u", nI);
                    emitStoreSlot(s, off);
                    if (hasReg) {
                        std::string dst = rit->second;
                        if (dst[0] == 'w') dst[0] = 'x';
                        if (dst != s) fprintf(out_, "  mov %s, %s\n", dst.c_str(), s);
                    }
                    nI++;
                } else {
                    fprintf(out_, "  ldr x10, [sp, #%d]\n", frameSize_ + (int)stackOff);
                    emitStoreSlot("x10", off);
                    if (hasReg) {
                        std::string dst = rit->second; if (dst[0] == 'w') dst[0] = 'x';
                        fprintf(out_, "  mov %s, x10\n", dst.c_str());
                    }
                    stackOff += 8;
                }
            } else {
                if (nI < 8) {
                    char s[8]; std::snprintf(s, sizeof(s), "w%u", nI);
                    emitStoreSlot(s, off);
                    if (hasReg && rit->second != s) {
                        fprintf(out_, "  mov %s, %s\n", rit->second.c_str(), s);
                    }
                    nI++;
                } else {
                    fprintf(out_, "  ldr w10, [sp, #%d]\n", frameSize_ + (int)stackOff);
                    emitStoreSlot("w10", off);
                    if (hasReg) fprintf(out_, "  mov %s, w10\n", rit->second.c_str());
                    stackOff += 8;
                }
            }
        }
    }

    for (auto& bb : f.blocks()) {
        if (!reachable_.count(bb.get())) continue;
        fprintf(out_, "%s:\n", labelOf(bb.get()).c_str());
        emitBlock(*bb);
    }
    curF_ = nullptr;
}

void AsmPrinter::emitBlock(mir::BasicBlock& bb) {
    for (auto* i = bb.first(); i; i = i->next()) emitInst(*i);
}

void AsmPrinter::emitInst(mir::Instruction& i) {
    using mir::Op;
    if (shouldSkipDeadResult(i)) return;

    auto isCondBrOnlyUser = [&](mir::Instruction& inst) {
        const auto& users = inst.users();
        return users.size() == 1 && dynamic_cast<mir::CondBrInst*>(users[0]) != nullptr;
    };
    auto isSelectOnlyUser = [&](mir::Instruction& inst) {
        const auto& users = inst.users();
        return users.size() == 1 && dynamic_cast<mir::SelectInst*>(users[0]) != nullptr;
    };
    auto emitLoadVecSlot = [&](const char* reg, int off) {
        if (off >= 0 && off <= 32760) {
            fprintf(out_, "  ldr %s, [sp, #%d]\n", reg, off);
        } else {
            materializeI32(off, "w12");
            fprintf(out_, "  add x12, sp, w12, sxtw\n");
            fprintf(out_, "  ldr %s, [x12]\n", reg);
        }
    };
    auto emitStoreVecSlot = [&](const char* reg, int off) {
        if (off >= 0 && off <= 32760) {
            fprintf(out_, "  str %s, [sp, #%d]\n", reg, off);
        } else {
            materializeI32(off, "w12");
            fprintf(out_, "  add x12, sp, w12, sxtw\n");
            fprintf(out_, "  str %s, [x12]\n", reg);
        }
    };
    auto loadVectorInto = [&](mir::Value* v, const char* reg) {
        auto sit = slot_.find(v);
        if (sit == slot_.end()) {
            fprintf(stderr, "asm: no vector slot for value\n");
            std::exit(1);
        }
        emitLoadVecSlot(reg, sit->second);
    };
    auto storeVectorFrom = [&](mir::Value* v, const char* reg) {
        auto sit = slot_.find(v);
        if (sit == slot_.end()) {
            fprintf(stderr, "asm: no vector slot for value\n");
            std::exit(1);
        }
        emitStoreVecSlot(reg, sit->second);
    };
    if (i.op() == Op::Load && isLoadFoldedIntoMAdd(i)) return;
    if (i.op() == Op::Mul && isMulFoldedIntoMAdd(i)) return;
    if (i.op() == Op::Add && tryEmitMAdd(i)) return;
    if (i.op() == Op::Store && isStoreFoldedFromMAdd(i)) return;
    if (isFoldedIntoTbz(i)) return;
    switch (i.op()) {
        case Op::Alloca: return;
        case Op::Load: {
            auto* ld = static_cast<mir::LoadInst*>(&i);
            loadInto(ld->pointer(), "x9");
            const char* dst;
            if (ld->type()->isF32()) { dst = "s10"; fprintf(out_, "  ldr s10, [x9]\n"); }
            else if (ld->type()->isPtr()) { dst = "x10"; fprintf(out_, "  ldr x10, [x9]\n"); }
            else { dst = "w10"; fprintf(out_, "  ldr w10, [x9]\n"); }
            storeFrom(&i, dst);
            return;
        }
        case Op::Store: {
            auto* st = static_cast<mir::StoreInst*>(&i);
            loadInto(st->pointer(), "x9");
            auto* val = st->value();
            if (val->type()->isF32()) { loadInto(val, "s10"); fprintf(out_, "  str s10, [x9]\n"); }
            else if (val->type()->isPtr()) { loadInto(val, "x10"); fprintf(out_, "  str x10, [x9]\n"); }
            else { loadInto(val, "w10"); fprintf(out_, "  str w10, [x9]\n"); }
            return;
        }
        case Op::GEP: {
            auto* g = static_cast<mir::GEPInst*>(&i);
            loadInto(g->base(), "x9");
            if (g->numIndices() >= 1) {
                if (g->sourceType()->isArray()) {
                    auto* flat = g->index(1);
                    if (auto* ci = dynamic_cast<mir::ConstInt*>(flat)) {
                        long long off = (long long)ci->value() * 4;
                        if (off >= 0 && off <= 4095) {
                            if (off != 0) fprintf(out_, "  add x9, x9, #%lld\n", off);
                            storeFrom(&i, "x9");
                            return;
                        }
                    }
                    loadInto(flat, "w10");
                    fprintf(out_, "  sxtw x10, w10\n  add x9, x9, x10, lsl #2\n");
                } else {
                    auto* idx = g->index(0);
                    i64 sz = g->sourceType()->sizeBytes();
                    if (auto* ci = dynamic_cast<mir::ConstInt*>(idx)) {
                        long long off = (long long)ci->value() * sz;
                        if (off >= 0 && off <= 4095) {
                            if (off != 0) fprintf(out_, "  add x9, x9, #%lld\n", off);
                            storeFrom(&i, "x9");
                            return;
                        }
                    }
                    loadInto(idx, "w10");
                    fprintf(out_, "  sxtw x10, w10\n");
                    if (sz == 4) fprintf(out_, "  add x9, x9, x10, lsl #2\n");
                    else if (sz == 8) fprintf(out_, "  add x9, x9, x10, lsl #3\n");
                    else if (sz == 1) fprintf(out_, "  add x9, x9, x10\n");
                    else {
                        materializeI32((i32)sz, "w11");
                        fprintf(out_, "  madd x9, x10, x11, x9\n");
                    }
                }
            }
            storeFrom(&i, "x9");
            return;
        }
        case Op::Add: case Op::Sub: case Op::Mul: case Op::SDiv: case Op::SRem:
        case Op::Shl: case Op::AShr: case Op::LShr:
        case Op::And: case Op::Or: case Op::Xor: {
            if (auto* rhs = dynamic_cast<mir::ConstInt*>(i.operand(1))) {
                i32 imm = rhs->value();
                if ((i.op() == Op::Shl || i.op() == Op::AShr || i.op() == Op::LShr) &&
                    imm >= 0 && imm < 32) {
                    loadInto(i.operand(0), "w9");
                    const char* op = i.op() == Op::Shl ? "lsl" : (i.op() == Op::AShr ? "asr" : "lsr");
                    fprintf(out_, "  %s w10, w9, #%d\n", op, imm);
                    storeFrom(&i, "w10");
                    return;
                }
        if (i.op() == Op::And && isLowBitsMask(imm)) {
            loadInto(i.operand(0), "w9");
            fprintf(out_, "  and w10, w9, #%u\n", (u32)imm);
            storeFrom(&i, "w10");
            return;
        }
        if (i.op() == Op::SDiv || i.op() == Op::SRem) {
            if (imm == 0) {} // fallthrough to generic sdiv
            else if (imm == 1) {
                loadInto(i.operand(0), "w9");
                if (i.op() == Op::SDiv) storeFrom(&i, "w9");
                else { fprintf(out_, "  mov w10, wzr\n"); storeFrom(&i, "w10"); }
                return;
            }
            else if (imm == -1) {
                loadInto(i.operand(0), "w9");
                if (i.op() == Op::SDiv) { fprintf(out_, "  neg w10, w9\n"); storeFrom(&i, "w10"); }
                else { fprintf(out_, "  mov w10, wzr\n"); storeFrom(&i, "w10"); }
                return;
            }
            else if (isPowerOf2Signed(imm)) {
                loadInto(i.operand(0), "w9");
                i32 ad = imm < 0 ? -imm : imm;
                i32 l2 = floorLog2(ad);
                fprintf(out_, "  asr w10, w9, #31\n");
                fprintf(out_, "  lsr w10, w10, #%d\n", 32 - l2);
                fprintf(out_, "  add w10, w9, w10\n");
                if (i.op() == Op::SDiv) {
                    fprintf(out_, "  asr w10, w10, #%d\n", l2);
                    if (imm < 0) fprintf(out_, "  neg w10, w10\n");
                    storeFrom(&i, "w10");
                } else {
                    fprintf(out_, "  asr w11, w10, #%d\n", l2);
                    if (imm < 0) fprintf(out_, "  neg w11, w11\n");
                    materializeI32(imm, "w12");
                    fprintf(out_, "  msub w10, w11, w12, w9\n");
                    storeFrom(&i, "w10");
                }
                return;
            }
        }
    }
    loadInto(i.operand(0), "w9");
    loadInto(i.operand(1), "w10");
    switch (i.op()) {
        case Op::Add: fprintf(out_, "  add w10, w9, w10\n"); break;
        case Op::Sub: fprintf(out_, "  sub w10, w9, w10\n"); break;
        case Op::Mul: fprintf(out_, "  mul w10, w9, w10\n"); break;
        case Op::SDiv: fprintf(out_, "  sdiv w10, w9, w10\n"); break;
        case Op::SRem:
            fprintf(out_, "  sdiv w11, w9, w10\n  msub w10, w11, w10, w9\n");
            break;
                case Op::Shl: fprintf(out_, "  lsl w10, w9, w10\n"); break;
                case Op::AShr: fprintf(out_, "  asr w10, w9, w10\n"); break;
                case Op::LShr: fprintf(out_, "  lsr w10, w9, w10\n"); break;
                case Op::And: fprintf(out_, "  and w10, w9, w10\n"); break;
                case Op::Or: fprintf(out_, "  orr w10, w9, w10\n"); break;
                case Op::Xor: fprintf(out_, "  eor w10, w9, w10\n"); break;
                default: break;
            }
            storeFrom(&i, "w10");
            return;
        }
        case Op::FAdd: case Op::FSub: case Op::FMul: case Op::FDiv: {
            loadInto(i.operand(0), "s9");
            loadInto(i.operand(1), "s10");
            switch (i.op()) {
                case Op::FAdd: fprintf(out_, "  fadd s10, s9, s10\n"); break;
                case Op::FSub: fprintf(out_, "  fsub s10, s9, s10\n"); break;
                case Op::FMul: fprintf(out_, "  fmul s10, s9, s10\n"); break;
                case Op::FDiv: fprintf(out_, "  fdiv s10, s9, s10\n"); break;
                default: break;
            }
            storeFrom(&i, "s10");
            return;
        }
        case Op::Neg:  loadInto(i.operand(0), "w9"); fprintf(out_, "  neg w10, w9\n"); storeFrom(&i, "w10"); return;
        case Op::FNeg: loadInto(i.operand(0), "s9"); fprintf(out_, "  fneg s10, s9\n"); storeFrom(&i, "s10"); return;
        case Op::LNot:
            loadInto(i.operand(0), "w9");
            fprintf(out_, "  cmp w9, #0\n  cset w10, eq\n");
            storeFrom(&i, "w10");
            return;
        case Op::ICmpEq: case Op::ICmpNe: case Op::ICmpSlt:
        case Op::ICmpSle: case Op::ICmpSgt: case Op::ICmpSge: {
            if (isCondBrOnlyUser(i) || isSelectOnlyUser(i)) return;
            loadInto(i.operand(0), "w9");
            loadInto(i.operand(1), "w10");
            const char* c;
            switch (i.op()) {
                case Op::ICmpEq: c = "eq"; break;
                case Op::ICmpNe: c = "ne"; break;
                case Op::ICmpSlt: c = "lt"; break;
                case Op::ICmpSle: c = "le"; break;
                case Op::ICmpSgt: c = "gt"; break;
                default:          c = "ge"; break;
            }
            fprintf(out_, "  cmp w9, w10\n  cset w10, %s\n", c);
            storeFrom(&i, "w10");
            return;
        }
        case Op::FCmpOeq: case Op::FCmpOne: case Op::FCmpOlt:
        case Op::FCmpOle: case Op::FCmpOgt: case Op::FCmpOge: {
            if (isCondBrOnlyUser(i) || isSelectOnlyUser(i)) return;
            loadInto(i.operand(0), "s9");
            loadInto(i.operand(1), "s10");
            const char* c;
            switch (i.op()) {
                case Op::FCmpOeq: c = "eq"; break;
                case Op::FCmpOne: c = "ne"; break;
                case Op::FCmpOlt: c = "mi"; break;
                case Op::FCmpOle: c = "ls"; break;
                case Op::FCmpOgt: c = "gt"; break;
                default:          c = "ge"; break;
            }
            fprintf(out_, "  fcmp s9, s10\n  cset w10, %s\n", c);
            storeFrom(&i, "w10");
            return;
        }
        case Op::SIToFP:
            loadInto(i.operand(0), "w9"); fprintf(out_, "  scvtf s10, w9\n"); storeFrom(&i, "s10"); return;
        case Op::FPToSI:
            loadInto(i.operand(0), "s9"); fprintf(out_, "  fcvtzs w10, s9\n"); storeFrom(&i, "w10"); return;
        case Op::ZExt: case Op::Trunc: case Op::BitCast:
            loadInto(i.operand(0), "w9");
            fprintf(out_, "  and w10, w9, #1\n");
            storeFrom(&i, "w10");
            return;
        case Op::Select: {
            auto* sel = static_cast<mir::SelectInst*>(&i);
            const char* cc = "ne";
            bool haveFlags = false;
            if (auto* cmp = dynamic_cast<mir::Instruction*>(sel->cond())) {
                bool isFloat = false;
                switch (cmp->op()) {
                    case Op::ICmpEq: cc = "eq"; break;
                    case Op::ICmpNe: cc = "ne"; break;
                    case Op::ICmpSlt: cc = "lt"; break;
                    case Op::ICmpSle: cc = "le"; break;
                    case Op::ICmpSgt: cc = "gt"; break;
                    case Op::ICmpSge: cc = "ge"; break;
                    case Op::FCmpOeq: cc = "eq"; isFloat = true; break;
                    case Op::FCmpOne: cc = "ne"; isFloat = true; break;
                    case Op::FCmpOlt: cc = "mi"; isFloat = true; break;
                    case Op::FCmpOle: cc = "ls"; isFloat = true; break;
                    case Op::FCmpOgt: cc = "gt"; isFloat = true; break;
                    case Op::FCmpOge: cc = "ge"; isFloat = true; break;
                    default: break;
                }
                if (mir::opIsCompare(cmp->op())) {
                    if (isFloat) {
                        loadInto(cmp->operand(0), "s12");
                        loadInto(cmp->operand(1), "s13");
                        fprintf(out_, "  fcmp s12, s13\n");
                    } else {
                        loadInto(cmp->operand(0), "w12");
                        loadInto(cmp->operand(1), "w13");
                        fprintf(out_, "  cmp w12, w13\n");
                    }
                    haveFlags = true;
                }
            }
            if (!haveFlags) {
                loadInto(sel->cond(), "w12");
                fprintf(out_, "  cmp w12, #0\n");
            }
            if (i.type()->isF32()) {
                loadInto(sel->trueVal(), "s9");
                loadInto(sel->falseVal(), "s10");
                fprintf(out_, "  fcsel s10, s9, s10, %s\n", cc);
                storeFrom(&i, "s10");
            } else if (i.type()->isPtr()) {
                loadInto(sel->trueVal(), "x9");
                loadInto(sel->falseVal(), "x10");
                fprintf(out_, "  csel x10, x9, x10, %s\n", cc);
                storeFrom(&i, "x10");
            } else {
                loadInto(sel->trueVal(), "w9");
                loadInto(sel->falseVal(), "w10");
                fprintf(out_, "  csel w10, w9, w10, %s\n", cc);
                storeFrom(&i, "w10");
            }
            return;
        }
        // ---- NEON / vector ops ----
        case Op::VLoad: {
            loadInto(i.operand(0), "x9");
            fprintf(out_, "  ld1 {v0.4s}, [x9]\n");
            storeVectorFrom(&i, "q0");
            return;
        }
        case Op::VAdd: case Op::VSub: case Op::VMul:
        case Op::VFAdd: case Op::VFMul: {
            loadVectorInto(i.operand(0), "q0");
            loadVectorInto(i.operand(1), "q1");
            const char* mn = "add";
            switch (i.op()) {
                case Op::VAdd: mn = "add"; break;
                case Op::VSub: mn = "sub"; break;
                case Op::VMul: mn = "mul"; break;
                case Op::VFAdd: mn = "fadd"; break;
                case Op::VFMul: mn = "fmul"; break;
                default: break;
            }
            fprintf(out_, "  %s v2.4s, v0.4s, v1.4s\n", mn);
            storeVectorFrom(&i, "q2");
            return;
        }
        case Op::VStore: {
            loadVectorInto(i.operand(0), "q2");
            loadInto(i.operand(1), "x9");
            fprintf(out_, "  st1 {v2.4s}, [x9]\n");
            return;
        }
        case Op::VDup: case Op::VExtract:
            // Not yet emitted.
            return;
        case Op::Phi: return;  // handled at branch time via resolvePhis
        default: return emitTerm(i);
    }
}

namespace {

mir::Instruction* selectedMulForMAdd(mir::Instruction& add) {
    if (add.op() != mir::Op::Add || !add.type()->isI32()) return nullptr;
    for (unsigned idx = 0; idx < 2; idx++) {
        auto* mul = dynamic_cast<mir::Instruction*>(add.operand(idx));
        if (!mul || mul->op() != mir::Op::Mul || !mul->type()->isI32()) continue;
        if (mul->parent() != add.parent()) continue;
        const auto& users = mul->users();
        if (users.size() != 1 || users[0] != &add) continue;
        return mul;
    }
    return nullptr;
}

bool noSideEffectsBetween(mir::Instruction* first, mir::Instruction* last) {
    if (!first || !last || first->parent() != last->parent()) return false;
    for (auto* cur = first->next(); cur && cur != last; cur = cur->next()) {
        if (mir::opHasSideEffect(cur->op())) return false;
    }
    return true;
}

bool loadCanFoldIntoMAdd(mir::LoadInst* load, mir::Instruction* add) {
    if (!load || !add || !load->type()->isI32()) return false;
    if (load->parent() != add->parent()) return false;
    if (load->users().size() != 1) return false;
    auto* user = dynamic_cast<mir::Instruction*>(load->users()[0]);
    if (!user) return false;
    auto* mul = selectedMulForMAdd(*add);
    if (!mul) return false;
    if (user == add) return noSideEffectsBetween(load, add);
    if (user != mul || user->users().size() != 1 || user->users()[0] != add) return false;
    return noSideEffectsBetween(load, add);
}

const char* invertCond(const char* cc) {
    if (std::strcmp(cc, "eq") == 0) return "ne";
    if (std::strcmp(cc, "ne") == 0) return "eq";
    if (std::strcmp(cc, "lt") == 0) return "ge";
    if (std::strcmp(cc, "le") == 0) return "gt";
    if (std::strcmp(cc, "gt") == 0) return "le";
    if (std::strcmp(cc, "ge") == 0) return "lt";
    if (std::strcmp(cc, "mi") == 0) return "pl";
    if (std::strcmp(cc, "ls") == 0) return "hi";
    return nullptr;
}

} // namespace

bool AsmPrinter::tryEmitMAdd(mir::Instruction& i) {
    auto* mul = selectedMulForMAdd(i);
    if (!mul) return false;
    mir::Value* addend = (i.operand(0) == mul) ? i.operand(1) : i.operand(0);
    auto loadMAddOperand = [&](mir::Value* value, const char* dstW) {
        if (auto* load = dynamic_cast<mir::LoadInst*>(value);
            loadCanFoldIntoMAdd(load, &i)) {
            loadInto(load->pointer(), "x12");
            fprintf(out_, "  ldr %s, [x12]\n", dstW);
            return;
        }
        loadInto(value, dstW);
    };
    loadMAddOperand(mul->operand(0), "w9");
    loadMAddOperand(mul->operand(1), "w10");
    loadMAddOperand(addend, "w11");
    fprintf(out_, "  madd w10, w9, w10, w11\n");
    if (auto* store = dynamic_cast<mir::StoreInst*>(uniqueActualReachableUser(i));
        store && store->parent() == i.parent() && store->value() == &i &&
        noSideEffectsBetween(&i, store)) {
        loadInto(store->pointer(), "x12");
        fprintf(out_, "  str w10, [x12]\n");
        return true;
    }
    storeFrom(&i, "w10");
    return true;
}

bool AsmPrinter::isMulFoldedIntoMAdd(mir::Instruction& i) const {
    if (i.op() != mir::Op::Mul) return false;
    const auto& users = i.users();
    if (users.size() != 1) return false;
    auto* add = dynamic_cast<mir::Instruction*>(users[0]);
    return add && selectedMulForMAdd(*add) == &i;
}

bool AsmPrinter::isLoadFoldedIntoMAdd(mir::Instruction& i) const {
    auto* load = dynamic_cast<mir::LoadInst*>(&i);
    if (!load || load->users().size() != 1) return false;
    auto* user = dynamic_cast<mir::Instruction*>(load->users()[0]);
    if (!user) return false;
    if (user->op() == mir::Op::Add) return loadCanFoldIntoMAdd(load, user);
    if (user->op() != mir::Op::Mul || user->users().size() != 1) return false;
    auto* add = dynamic_cast<mir::Instruction*>(user->users()[0]);
    return loadCanFoldIntoMAdd(load, add);
}

bool AsmPrinter::isStoreFoldedFromMAdd(mir::Instruction& i) const {
    auto* store = dynamic_cast<mir::StoreInst*>(&i);
    if (!store) return false;
    auto* add = dynamic_cast<mir::Instruction*>(store->value());
    if (!add || !selectedMulForMAdd(*add)) return false;
    if (uniqueActualReachableUser(*add) != store) return false;
    return store->parent() == add->parent() && noSideEffectsBetween(add, store);
}

bool AsmPrinter::isFoldedIntoTbz(mir::Instruction& i) const {
    auto checkTbz = [](mir::Instruction* andInst, mir::Instruction* cmp, mir::Instruction* br) -> bool {
        if (!andInst || andInst->op() != mir::Op::And) return false;
        if (!cmp || (cmp->op() != mir::Op::ICmpEq && cmp->op() != mir::Op::ICmpNe)) return false;
        mir::ConstInt* zero = dynamic_cast<mir::ConstInt*>(cmp->operand(1));
        if (!zero || zero->value() != 0) return false;
        mir::ConstInt* mask = dynamic_cast<mir::ConstInt*>(andInst->operand(1));
        if (!mask) return false;
        i32 val = mask->value();
        return val > 0 && (val & (val - 1)) == 0;
    };
    if (i.op() == mir::Op::And) {
        const auto& users = i.users();
        if (users.size() != 1) return false;
        auto* cmp = dynamic_cast<mir::Instruction*>(users[0]);
        if (cmp->users().size() != 1) return false;
        auto* br = dynamic_cast<mir::CondBrInst*>(cmp->users()[0]);
        return br && br->condition() == cmp && checkTbz(&i, cmp, br);
    }
    if (i.op() == mir::Op::ICmpEq || i.op() == mir::Op::ICmpNe) {
        const auto& users = i.users();
        if (users.size() != 1) return false;
        auto* br = dynamic_cast<mir::CondBrInst*>(users[0]);
        auto* andInst = dynamic_cast<mir::Instruction*>(i.operand(0));
        return br && br->condition() == &i && checkTbz(andInst, &i, br);
    }
    return false;
}

mir::Instruction* AsmPrinter::uniqueActualReachableUser(mir::Instruction& i) const {
    if (!curF_) {
        if (i.users().size() != 1) return nullptr;
        return dynamic_cast<mir::Instruction*>(i.users()[0]);
    }
    mir::Instruction* found = nullptr;
    for (auto& bb : curF_->blocks()) {
        if (!reachable_.count(bb.get())) continue;
        for (auto* user = bb->first(); user; user = user->next()) {
            if (user == &i) continue;
            bool uses = false;
            for (unsigned idx = 0; idx < user->numOperands(); ++idx) {
                if (user->operand(idx) == &i) {
                    uses = true;
                    break;
                }
            }
            if (uses) {
                if (found && found != user) return nullptr;
                found = user;
            }
        }
    }
    return found;
}

bool AsmPrinter::hasActualReachableUser(mir::Instruction& i) const {
    if (!curF_) return !i.users().empty();
    for (auto& bb : curF_->blocks()) {
        if (!reachable_.count(bb.get())) continue;
        for (auto* user = bb->first(); user; user = user->next()) {
            if (user == &i) continue;
            for (unsigned idx = 0; idx < user->numOperands(); ++idx) {
                if (user->operand(idx) == &i) return true;
            }
        }
    }
    return false;
}

bool AsmPrinter::shouldSkipDeadResult(mir::Instruction& i) const {
    if (!i.hasResult()) return false;
    if (mir::opHasSideEffect(i.op())) return false;
    return !hasActualReachableUser(i);
}

bool AsmPrinter::blockHasPhis(mir::BasicBlock* bb) const {
    return bb && dynamic_cast<mir::PhiInst*>(bb->first()) != nullptr;
}

void AsmPrinter::emitTerm(mir::Instruction& i) {
    using mir::Op;
    switch (i.op()) {
        case Op::Br: {
            auto* br = static_cast<mir::BrInst*>(&i);
            resolvePhis(i.parent(), br->dest());
            fprintf(out_, "  b %s\n", labelOf(br->dest()).c_str());
            return;
        }
        case Op::CondBr: {
            auto* cb = static_cast<mir::CondBrInst*>(&i);
            if (auto* cmp = dynamic_cast<mir::Instruction*>(cb->condition())) {
                const char* cc = nullptr;
                bool isFloat = false;
                switch (cmp->op()) {
                    case Op::ICmpEq: cc = "eq"; break;
                    case Op::ICmpNe: cc = "ne"; break;
                    case Op::ICmpSlt: cc = "lt"; break;
                    case Op::ICmpSle: cc = "le"; break;
                    case Op::ICmpSgt: cc = "gt"; break;
                    case Op::ICmpSge: cc = "ge"; break;
                    case Op::FCmpOeq: cc = "eq"; isFloat = true; break;
                    case Op::FCmpOne: cc = "ne"; isFloat = true; break;
                    case Op::FCmpOlt: cc = "mi"; isFloat = true; break;
                    case Op::FCmpOle: cc = "ls"; isFloat = true; break;
                    case Op::FCmpOgt: cc = "gt"; isFloat = true; break;
                    case Op::FCmpOge: cc = "ge"; isFloat = true; break;
                    default: break;
                }
                if (cc && cmp->users().size() == 1) {
                    // Try tbz/tbnz: ICmpEq/Ne(And(X,2^k), 0) → tbz/tbnz
                    if (!isFloat && (cmp->op() == Op::ICmpEq || cmp->op() == Op::ICmpNe)) {
                        auto* andInst = dynamic_cast<mir::Instruction*>(cmp->operand(0));
                        auto* zeroVal = dynamic_cast<mir::ConstInt*>(cmp->operand(1));
                        if (andInst && andInst->op() == Op::And && zeroVal && zeroVal->value() == 0) {
                            auto* mask = dynamic_cast<mir::ConstInt*>(andInst->operand(1));
                            if (mask) {
                                i32 val = mask->value();
                                if (val > 0 && (val & (val - 1)) == 0) {
                                    i32 bit = floorLog2(val);
                                    bool isEq = (cmp->op() == Op::ICmpEq);
                                    bool trueHasPhis = blockHasPhis(cb->trueDest());
                                    bool falseHasPhis = blockHasPhis(cb->falseDest());
                                    loadInto(andInst->operand(0), "w9");
                                    if (!trueHasPhis && !falseHasPhis) {
                                        fprintf(out_, "  %s w9, #%d, %s\n",
                                                isEq ? "tbz" : "tbnz", bit, labelOf(cb->trueDest()).c_str());
                                        fprintf(out_, "  b %s\n", labelOf(cb->falseDest()).c_str());
                                        return;
                                    }
                                    if (!trueHasPhis && falseHasPhis) {
                                        fprintf(out_, "  %s w9, #%d, %s\n",
                                                isEq ? "tbz" : "tbnz", bit, labelOf(cb->trueDest()).c_str());
                                        resolvePhis(i.parent(), cb->falseDest());
                                        fprintf(out_, "  b %s\n", labelOf(cb->falseDest()).c_str());
                                        return;
                                    }
                                    if (trueHasPhis && !falseHasPhis) {
                                        fprintf(out_, "  %s w9, #%d, %s\n",
                                                isEq ? "tbnz" : "tbz", bit, labelOf(cb->falseDest()).c_str());
                                        resolvePhis(i.parent(), cb->trueDest());
                                        fprintf(out_, "  b %s\n", labelOf(cb->trueDest()).c_str());
                                        return;
                                    }
                                }
                            }
                        }
                    }
                    if (isFloat) {
                        loadInto(cmp->operand(0), "s9");
                        loadInto(cmp->operand(1), "s10");
                        fprintf(out_, "  fcmp s9, s10\n");
                    } else {
                        loadInto(cmp->operand(0), "w9");
                        loadInto(cmp->operand(1), "w10");
                        fprintf(out_, "  cmp w9, w10\n");
                    }
                    bool trueHasPhis = blockHasPhis(cb->trueDest());
                    bool falseHasPhis = blockHasPhis(cb->falseDest());
                    if (!trueHasPhis && !falseHasPhis) {
                        fprintf(out_, "  b.%s %s\n", cc, labelOf(cb->trueDest()).c_str());
                        fprintf(out_, "  b %s\n", labelOf(cb->falseDest()).c_str());
                        return;
                    }
                    if (!trueHasPhis && falseHasPhis) {
                        fprintf(out_, "  b.%s %s\n", cc, labelOf(cb->trueDest()).c_str());
                        resolvePhis(i.parent(), cb->falseDest());
                        fprintf(out_, "  b %s\n", labelOf(cb->falseDest()).c_str());
                        return;
                    }
                    if (trueHasPhis && !falseHasPhis) {
                        if (const char* inv = invertCond(cc)) {
                            fprintf(out_, "  b.%s %s\n", inv, labelOf(cb->falseDest()).c_str());
                            resolvePhis(i.parent(), cb->trueDest());
                            fprintf(out_, "  b %s\n", labelOf(cb->trueDest()).c_str());
                            return;
                        }
                    }
                    char t[64];
                    std::snprintf(t, sizeof(t), ".Ltt_%s_%d", curF_->name().c_str(), trampCounter_++);
                    fprintf(out_, "  b.%s %s\n", cc, t);
                    resolvePhis(i.parent(), cb->falseDest());
                    fprintf(out_, "  b %s\n", labelOf(cb->falseDest()).c_str());
                    fprintf(out_, "%s:\n", t);
                    resolvePhis(i.parent(), cb->trueDest());
                    fprintf(out_, "  b %s\n", labelOf(cb->trueDest()).c_str());
                    return;
                }
            }
            loadInto(cb->condition(), "w9");
            bool trueHasPhis = blockHasPhis(cb->trueDest());
            bool falseHasPhis = blockHasPhis(cb->falseDest());
            if (!trueHasPhis && !falseHasPhis) {
                fprintf(out_, "  cbnz w9, %s\n", labelOf(cb->trueDest()).c_str());
                fprintf(out_, "  b %s\n", labelOf(cb->falseDest()).c_str());
                return;
            }
            if (!trueHasPhis && falseHasPhis) {
                fprintf(out_, "  cbnz w9, %s\n", labelOf(cb->trueDest()).c_str());
                resolvePhis(i.parent(), cb->falseDest());
                fprintf(out_, "  b %s\n", labelOf(cb->falseDest()).c_str());
                return;
            }
            if (trueHasPhis && !falseHasPhis) {
                fprintf(out_, "  cbz w9, %s\n", labelOf(cb->falseDest()).c_str());
                resolvePhis(i.parent(), cb->trueDest());
                fprintf(out_, "  b %s\n", labelOf(cb->trueDest()).c_str());
                return;
            }
            char f[64]; std::snprintf(f, sizeof(f), ".Lft_%s_%d", curF_->name().c_str(), trampCounter_++);
            fprintf(out_, "  cbz w9, %s\n", f);
            resolvePhis(i.parent(), cb->trueDest());
            fprintf(out_, "  b %s\n", labelOf(cb->trueDest()).c_str());
            fprintf(out_, "%s:\n", f);
            resolvePhis(i.parent(), cb->falseDest());
            fprintf(out_, "  b %s\n", labelOf(cb->falseDest()).c_str());
            return;
        }
        case Op::Ret: {
            auto* r = static_cast<mir::RetInst*>(&i);
            if (r->hasValue()) {
                if (r->value()->type()->isF32()) loadInto(r->value(), "s0");
                else if (r->value()->type()->isPtr()) loadInto(r->value(), "x0");
                else loadInto(r->value(), "w0");
            }
            // Restore callee-saved regs.
            auto emitSR = [&](const std::string& reg, int off, bool isStore, bool isFloat) {
                std::string r = reg;
                if (!isFloat && r[0] == 'w') r[0] = 'x';
                if (isFloat && r[0] == 's') r[0] = 'd';
                if (off >= 0 && off <= 32760) {
                    fprintf(out_, "  %s %s, [sp, #%d]\n", isStore ? "str" : "ldr", r.c_str(), off);
                } else {
                    materializeI32(off, "w12");
                    fprintf(out_, "  add x12, sp, w12, sxtw\n");
                    fprintf(out_, "  %s %s, [x12]\n", isStore ? "str" : "ldr", r.c_str());
                }
            };
            for (auto& r : calleeSavedIntUsed_) emitSR(r, csSlot_[r], false, false);
            for (auto& r : calleeSavedFloatUsed_) emitSR(r, csSlot_[r], false, true);
            int fpSlot = frameSize_ - 16;
            if (fpSlot >= 0 && fpSlot <= 504) fprintf(out_, "  ldp x29, x30, [sp, #%d]\n", fpSlot);
            else {
                materializeI32(fpSlot, "w12");
                fprintf(out_, "  add x11, sp, w12, sxtw\n  ldp x29, x30, [x11]\n");
            }
            if (frameSize_ <= 4095) fprintf(out_, "  add sp, sp, #%d\n", frameSize_);
            else if ((frameSize_ & 0xFFF) == 0 && frameSize_ <= 4095 * 4096) {
                fprintf(out_, "  add sp, sp, #%d\n", frameSize_);
            } else { materializeI32(frameSize_, "w12"); fprintf(out_, "  add sp, sp, w12, sxtw\n"); }
            fprintf(out_, "  ret\n");
            return;
        }
        case Op::Call: {
            auto* c = static_cast<mir::CallInst*>(&i);
            unsigned nI = 0, nF = 0;
            int stackOff = 0;
            for (unsigned k = 0; k < c->numArgs(); k++) {
                auto* a = c->arg(k);
                if (a->type()->isF32()) {
                    if (nF < 8) {
                        char t[8]; std::snprintf(t, sizeof(t), "s%u", nF);
                        loadInto(a, t); nF++;
                    } else {
                        loadInto(a, "s10");
                        fprintf(out_, "  str s10, [sp, #%d]\n", stackOff);
                        stackOff += 8;
                    }
                } else if (a->type()->isPtr()) {
                    if (nI < 8) {
                        char t[8]; std::snprintf(t, sizeof(t), "x%u", nI);
                        loadInto(a, t); nI++;
                    } else {
                        loadInto(a, "x10");
                        fprintf(out_, "  str x10, [sp, #%d]\n", stackOff);
                        stackOff += 8;
                    }
                } else {
                    if (nI < 8) {
                        char t[8]; std::snprintf(t, sizeof(t), "w%u", nI);
                        loadInto(a, t); nI++;
                    } else {
                        loadInto(a, "w10");
                        fprintf(out_, "  str w10, [sp, #%d]\n", stackOff);
                        stackOff += 8;
                    }
                }
            }
            fprintf(out_, "  bl %s\n", c->callee()->name().c_str());
            if (c->hasResult()) {
                if (c->type()->isF32()) storeFrom(&i, "s0");
                else if (c->type()->isPtr()) storeFrom(&i, "x0");
                else storeFrom(&i, "w0");
            }
            return;
        }
        default:
            fprintf(stderr, "asm: unhandled op %s\n", mir::opName(i.op()));
            return;
    }
}

void AsmPrinter::resolvePhis(mir::BasicBlock* predBB, mir::BasicBlock* targetBB) {
    std::vector<std::pair<mir::PhiInst*, mir::Value*>> work;
    std::unordered_set<mir::Value*> phiSet;
    for (auto* i = targetBB->first(); i; i = i->next()) {
        auto* phi = dynamic_cast<mir::PhiInst*>(i);
        if (!phi) break;
        mir::Value* src = nullptr;
        for (unsigned k = 0; k < phi->numIncoming(); k++) {
            if (phi->incomingBlock(k) == predBB) { src = phi->incomingValue(k); break; }
        }
        if (!src) continue;
        work.emplace_back(phi, src);
        phiSet.insert(phi);
    }
    auto normalizedReg = [](mir::PhiInst* phi, const std::string& reg) {
        std::string dst = reg;
        if (phi->type()->isPtr()) {
            if (!dst.empty() && dst[0] == 'w') dst[0] = 'x';
        } else if (!phi->type()->isF32()) {
            if (!dst.empty() && dst[0] == 'x') dst[0] = 'w';
        }
        return dst;
    };
    auto regKey = [](const std::string& reg) {
        if (reg.empty()) return std::string();
        if (reg[0] == 's' || reg[0] == 'd') return std::string("f") + reg.substr(1);
        if (reg[0] == 'w' || reg[0] == 'x') return std::string("g") + reg.substr(1);
        return reg;
    };
    std::unordered_map<mir::PhiInst*, std::string> phiDestKey;
    std::unordered_set<std::string> destKeys;
    std::unordered_map<std::string, unsigned> destKeyCount;
    for (auto [phi, src] : work) {
        (void)src;
        auto rit = reg_.find(phi);
        if (rit == reg_.end()) continue;
        std::string key = regKey(normalizedReg(phi, rit->second));
        phiDestKey[phi] = key;
        destKeys.insert(key);
        destKeyCount[key]++;
    }

    std::unordered_set<mir::PhiInst*> slotFirst;
    for (auto [phi, src] : work) {
        auto rit = reg_.find(phi);
        if (rit == reg_.end()) {
            slotFirst.insert(phi);
            continue;
        }
        if (phiSet.count(src)) {
            slotFirst.insert(phi);
            continue;
        }
        auto srcIt = reg_.find(src);
        if (srcIt != reg_.end()) {
            std::string srcKey = regKey(srcIt->second);
            auto ownIt = phiDestKey.find(phi);
            std::string ownKey = (ownIt == phiDestKey.end()) ? std::string() : ownIt->second;
            if (!srcKey.empty() && destKeys.count(srcKey) &&
                (srcKey != ownKey || destKeyCount[srcKey] > 1)) {
                slotFirst.insert(phi);
                continue;
            }
        }
    }

    auto storePhiSourceToSlot = [&](mir::PhiInst* phi, mir::Value* src) {
        auto sit = slot_.find(phi);
        if (sit == slot_.end()) {
            if (phi->type()->isF32()) { loadInto(src, "s10"); storeFrom(phi, "s10"); }
            else if (phi->type()->isPtr()) { loadInto(src, "x10"); storeFrom(phi, "x10"); }
            else { loadInto(src, "w10"); storeFrom(phi, "w10"); }
            return;
        }
        if (phi->type()->isF32()) { loadInto(src, "s10"); emitStoreSlot("s10", sit->second); }
        else if (phi->type()->isPtr()) { loadInto(src, "x10"); emitStoreSlot("x10", sit->second); }
        else { loadInto(src, "w10"); emitStoreSlot("w10", sit->second); }
    };

    for (auto [phi, src] : work) {
        if (slotFirst.count(phi)) storePhiSourceToSlot(phi, src);
    }

    std::unordered_set<mir::PhiInst*> directDone;
    for (auto [phi, src] : work) {
        if (slotFirst.count(phi)) continue;
        auto rit = reg_.find(phi);
        if (rit == reg_.end()) continue;
        std::string dst = normalizedReg(phi, rit->second);
        loadInto(src, dst.c_str());
        directDone.insert(phi);
    }

    // Always go through slot for phis (avoid swap problem even if reg-allocated).
    // Phis are a special case: assume phi has a slot (slot_ was populated).
    for (auto [phi, src] : work) {
        if (directDone.count(phi)) continue;
        if (!slotFirst.count(phi)) storePhiSourceToSlot(phi, src);
    }
    // Pass 2: if phi has register, reload from slot into reg.
    for (auto [phi, src] : work) {
        if (directDone.count(phi)) continue;
        auto rit = reg_.find(phi);
        if (rit == reg_.end()) continue;
        auto sit = slot_.find(phi);
        if (sit == slot_.end()) continue;
        const std::string& dst = rit->second;
        if (phi->type()->isF32()) emitLoadSlot(dst.c_str(), sit->second);
        else if (phi->type()->isPtr()) {
            std::string d = dst; if (d[0] == 'w') d[0] = 'x';
            emitLoadSlot(d.c_str(), sit->second);
        } else {
            std::string d = dst; if (d[0] == 'x') d[0] = 'w';
            emitLoadSlot(d.c_str(), sit->second);
        }
    }
}

} }
