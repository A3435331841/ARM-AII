#include "codegen.h"
#include <cstdint>
#include <cstring>
#include <sstream>
#include <unordered_map>
#include <unordered_set>
#include <vector>
#include <limits>
#include <cmath>
using namespace hir;

namespace codegen {

using S = std::stringstream;
static constexpr const char* kAddrRecPtrSlotTag = "__addrrec_ptrslot";
static std::string wr(int r) { return "w"+std::to_string(r); }
static std::string xr(int r) { return "x"+std::to_string(r); }

static int alignTo(int value, int align) { return (value + align - 1) & ~(align - 1); }

static std::string labelFor(const std::string& func, const std::string& label) {
    return ".L" + func + "_" + label;
}

static void movImm64(S& o, int reg, int64_t imm) {
    o << "\tmovz " << xr(reg) << ", #" << (imm & 0xffff) << "\n";
    for (int shift = 16; shift < 64; shift += 16) {
        int64_t part = (imm >> shift) & 0xffff;
        if (part != 0)
            o << "\tmovk " << xr(reg) << ", #" << part << ", lsl #" << shift << "\n";
    }
}

static void movImm32(S& o, int reg, int32_t imm) {
    uint32_t value = static_cast<uint32_t>(imm);
    o << "\tmovz " << wr(reg) << ", #" << (value & 0xffff) << "\n";
    uint32_t high = (value >> 16) & 0xffff;
    if (high != 0)
        o << "\tmovk " << wr(reg) << ", #" << high << ", lsl #16\n";
}

static int32_t floatBits(float value) {
    int32_t bits = 0;
    std::memcpy(&bits, &value, sizeof(bits));
    return bits;
}

static bool fitsAddSubImm(int32_t value) {
    return value >= 0 && value <= 4095;
}

static bool fitsCmpImm(int32_t value) {
    return value >= 0 && value <= 4095;
}

static bool fitsUnsignedScaledImm12(int32_t byteOffset, int scale) {
    return scale > 0 && byteOffset >= 0 && byteOffset % scale == 0 &&
           byteOffset / scale <= 4095;
}

static bool positivePowerOfTwo32(uint32_t value, int& shift) {
    if (value == 0 || (value & (value - 1)) != 0) return false;
    shift = 0;
    while ((uint32_t(1) << shift) != value) ++shift;
    return shift < 31;
}

static bool powerOfTwoDivisor(int32_t divisor, int& shift, int32_t& absDiv, bool& negative) {
    if (divisor == 0 || divisor == INT32_MIN) return false;
    negative = divisor < 0;
    absDiv = negative ? -divisor : divisor;
    if ((absDiv & (absDiv - 1)) != 0) return false;
    shift = 0;
    while ((int32_t(1) << shift) != absDiv) ++shift;
    return true;
}

enum class HotConstDivKind {
    ArithmeticShift,
    HighHalfAddDividend,
};

struct HotConstDivInfo {
    int32_t divisor = 0;
    uint32_t magic = 0;
    int shift = 0;
    HotConstDivKind kind = HotConstDivKind::ArithmeticShift;
};

static HotConstDivInfo computeConstDivisorInfo(int32_t absDivisor) {
    constexpr int N = 32;
    constexpr int precision = N - 1;

    int l = static_cast<int>(std::ceil(std::log2(static_cast<double>(absDivisor))));
    int shPost = l;
    uint64_t mLow = (uint64_t(1) << (N + l)) / static_cast<uint32_t>(absDivisor);
    uint64_t mHigh =
        ((uint64_t(1) << (N + l)) + (uint64_t(1) << (N + l - precision))) /
        static_cast<uint32_t>(absDivisor);
    while (mLow / 2 < mHigh / 2 && shPost > 0) {
        mLow /= 2;
        mHigh /= 2;
        --shPost;
    }

    HotConstDivInfo info;
    info.divisor = absDivisor;
    info.magic = static_cast<uint32_t>(mHigh);
    info.kind = (mHigh < (uint64_t(1) << 31))
        ? HotConstDivKind::ArithmeticShift
        : HotConstDivKind::HighHalfAddDividend;
    info.shift = info.kind == HotConstDivKind::ArithmeticShift ? 32 + shPost : shPost;
    return info;
}

static bool lookupHotConstDivisor(int32_t divisor, HotConstDivInfo& info, bool& negative) {
    if (divisor == 0 || divisor == INT32_MIN) return false;
    negative = divisor < 0;
    int32_t absDiv = negative ? -divisor : divisor;
    switch (absDiv) {
    case 97:
        info = {97, 0x151d07ebU, 35, HotConstDivKind::ArithmeticShift};
        return true;
    case 65535:
        info = {65535, 0x80008001U, 15, HotConstDivKind::HighHalfAddDividend};
        return true;
    case 998244353:
        info = {998244353, 0x1135c811U, 58, HotConstDivKind::ArithmeticShift};
        return true;
    case 19260817:
        info = {19260817, 0x37bf5a37U, 54, HotConstDivKind::ArithmeticShift};
        return true;
    default:
        return false;
    }
}

static bool getConstDivisorInfo(int32_t divisor, HotConstDivInfo& info, bool& negative) {
    if (divisor == 0 || divisor == INT32_MIN) return false;
    if (lookupHotConstDivisor(divisor, info, negative)) return true;
    negative = divisor < 0;
    int32_t absDiv = negative ? -divisor : divisor;
    if (absDiv <= 1) return false;
    info = computeConstDivisorInfo(absDiv);
    return true;
}

static bool isIntConstMaterialization(const Instr& instr) {
    return (instr.op == Op::Add || instr.op == Op::Copy) && instr.args.empty() && instr.dest > 0;
}

static void emitHotConstDivQuotient(S& o, const HotConstDivInfo& info, bool negativeDivisor) {
    movImm32(o, 9, static_cast<int32_t>(info.magic));
    o << "\tsmull x9,w8,w9\n";
    if (info.kind == HotConstDivKind::ArithmeticShift) {
        o << "\tasr x9,x9,#" << info.shift << "\n";
        o << "\tsub w8,w9,w8,asr #31\n";
    } else {
        o << "\tlsr x9,x9,#32\n";
        o << "\tadd w9,w8,w9\n";
        o << "\tasr w9,w9,#" << info.shift << "\n";
        o << "\tsub w8,w9,w8,asr #31\n";
    }
    if (negativeDivisor)
        o << "\tneg w8,w8\n";
}

static std::unordered_set<int> collectImmediateOnlyIntConsts(
    const BasicBlock& block,
    const std::unordered_map<int, int>& functionUseCount,
    bool optimizeMode
) {
    std::unordered_set<int> skipped;
    if (!optimizeMode) return skipped;

    std::unordered_map<int, int32_t> seenConsts;
    std::unordered_map<int, int> useCount;
    std::unordered_map<int, int> immediateUseCount;

    for (const auto& instr : block.instrs) {
        for (int arg : instr.args) useCount[arg]++;

        if (instr.args.size() == 2) {
            auto li = seenConsts.find(instr.args[0]);
            auto ri = seenConsts.find(instr.args[1]);

            if (instr.op == Op::Add) {
                if (ri != seenConsts.end() && fitsAddSubImm(ri->second)) {
                    immediateUseCount[instr.args[1]]++;
                } else if (li != seenConsts.end() && fitsAddSubImm(li->second)) {
                    immediateUseCount[instr.args[0]]++;
                }
            } else if (instr.op == Op::Sub) {
                if (ri != seenConsts.end() && fitsAddSubImm(ri->second))
                    immediateUseCount[instr.args[1]]++;
            } else if ((instr.op == Op::IEq || instr.op == Op::INe ||
                        instr.op == Op::ILt || instr.op == Op::ILe ||
                        instr.op == Op::IGt || instr.op == Op::IGe) &&
                       ri != seenConsts.end() && fitsCmpImm(ri->second)) {
                immediateUseCount[instr.args[1]]++;
            } else if (instr.op == Op::SDiv || instr.op == Op::SRem) {
                int shift = 0;
                int32_t absDiv = 0;
                bool negative = false;
                if (ri != seenConsts.end() && powerOfTwoDivisor(ri->second, shift, absDiv, negative))
                    immediateUseCount[instr.args[1]]++;
            }
        }

        if (instr.dest > 0) seenConsts.erase(instr.dest);
        if (isIntConstMaterialization(instr))
            seenConsts[instr.dest] = instr.imm;
    }

    for (const auto& [reg, count] : immediateUseCount) {
        auto it = useCount.find(reg);
        if (it != useCount.end() && it->second == count)
            skipped.insert(reg);
    }
    for (const auto& [reg, _] : seenConsts) {
        auto it = functionUseCount.find(reg);
        if (it == functionUseCount.end() || it->second == 0)
            skipped.insert(reg);
    }
    return skipped;
}

static std::unordered_map<int, int> collectUseCount(const BasicBlock& block) {
    std::unordered_map<int, int> useCount;
    for (const auto& instr : block.instrs) {
        for (int arg : instr.args) useCount[arg]++;
    }
    return useCount;
}

static std::unordered_map<int, int> collectUseCount(const Function& func) {
    std::unordered_map<int, int> useCount;
    for (const auto& block : func.blocks) {
        for (const auto& instr : block.instrs) {
            for (int arg : instr.args) useCount[arg]++;
        }
    }
    return useCount;
}

static std::unordered_set<int> collectScalarAllocaAddrs(const Function& func) {
    std::unordered_set<int> scalarAddrs;
    for (const auto& block : func.blocks) {
        for (const auto& instr : block.instrs) {
            if (instr.op == Op::Alloca && instr.dest > 0)
                scalarAddrs.insert(instr.dest);
        }
    }
    for (const auto& block : func.blocks) {
        for (const auto& instr : block.instrs) {
            if (instr.op == Op::GEP && !instr.args.empty()) {
                scalarAddrs.erase(instr.args[0]);
            } else if ((instr.op == Op::MemZero || instr.op == Op::MemSet || instr.op == Op::MemCopy) &&
                       !instr.args.empty()) {
                scalarAddrs.erase(instr.args[0]);
                if (instr.op == Op::MemCopy && instr.args.size() >= 2)
                    scalarAddrs.erase(instr.args[1]);
            } else if (instr.op == Op::Load && !instr.args.empty() && instr.type.isArray()) {
                scalarAddrs.erase(instr.args[0]);
            }
        }
    }
    return scalarAddrs;
}

static const char* invertIntCond(Op op) {
    switch (op) {
    case Op::IEq: return "ne";
    case Op::INe: return "eq";
    case Op::ILt: return "ge";
    case Op::ILe: return "gt";
    case Op::IGt: return "le";
    case Op::IGe: return "lt";
    default: return nullptr;
    }
}

static bool matchRemTwoCompareZero(
    const Instr& cmp,
    const Instr& rem,
    const std::unordered_map<int, int32_t>& directIntConsts,
    bool& branchOnOne
) {
    if ((cmp.op != Op::IEq && cmp.op != Op::INe) ||
        cmp.args.size() != 2 ||
        rem.op != Op::SRem ||
        rem.args.size() != 2) {
        return false;
    }

    bool remOnLeft = cmp.args[0] == rem.dest;
    bool remOnRight = cmp.args[1] == rem.dest;
    if (remOnLeft == remOnRight) return false;

    auto constForReg = [&](int reg, int32_t& value) -> bool {
        auto it = directIntConsts.find(reg);
        if (it == directIntConsts.end()) return false;
        value = it->second;
        return true;
    };

    int32_t remConst = 0;
    int32_t cmpConst = 0;
    if (!constForReg(rem.args[1], remConst) || remConst != 2) return false;
    int other = remOnLeft ? cmp.args[1] : cmp.args[0];
    if (!constForReg(other, cmpConst) || cmpConst != 0) return false;

    bool compareTrueOnOne = (cmp.op == Op::IEq) ? (cmpConst == 1) : (cmpConst == 0);
    branchOnOne = !compareTrueOnOne;
    return true;
}

static bool matchRemTwoCompareZeroChain(
    const Instr& rem,
    const Instr& cmp,
    const Instr& branch,
    const std::unordered_map<int, int32_t>& directIntConsts,
    const std::unordered_map<int, int>& useCount,
    bool& branchOnOne
) {
    return rem.dest > 0 &&
           cmp.dest > 0 &&
           branch.op == Op::CondBr &&
           branch.args.size() == 1 &&
           branch.args[0] == cmp.dest &&
           useCount.count(rem.dest) && useCount.at(rem.dest) == 1 &&
           useCount.count(cmp.dest) && useCount.at(cmp.dest) == 1 &&
           matchRemTwoCompareZero(cmp, rem, directIntConsts, branchOnOne);
}

static bool producesScalarInReg(const Instr& instr) {
    if (instr.type.isArray()) return false;
    switch (instr.op) {
    case Op::Add: case Op::Sub: case Op::Mul: case Op::SDiv: case Op::SRem:
    case Op::SMul64RemConst: case Op::ShiftRemAdd:
    case Op::And: case Op::Or: case Op::Xor: case Op::Not:
    case Op::FAdd: case Op::FSub: case Op::FMul: case Op::FDiv:
    case Op::Copy:
    case Op::Select:
    case Op::IEq: case Op::INe: case Op::ILt: case Op::ILe: case Op::IGt: case Op::IGe:
    case Op::FEq: case Op::FNe: case Op::FLt: case Op::FLe: case Op::FGt: case Op::FGe:
    case Op::Load: case Op::SIToFP: case Op::FPToSI:
        return true;
    default:
        return false;
    }
}

static bool supportsLoadArg0Forward(const Instr& consumer, const common::Type& loadedType) {
    if (loadedType.isArray()) return false;
    bool isFloat = loadedType.prim == common::PrimType::Float;
    switch (consumer.op) {
    case Op::Add: case Op::Sub: case Op::Mul: case Op::SDiv: case Op::SRem:
    case Op::SMul64RemConst: case Op::ShiftRemAdd:
    case Op::And: case Op::Or: case Op::Xor: case Op::Not:
    case Op::IEq: case Op::INe: case Op::ILt: case Op::ILe: case Op::IGt: case Op::IGe:
    case Op::SIToFP: case Op::CondBr:
        return !isFloat;
    case Op::FAdd: case Op::FSub: case Op::FMul: case Op::FDiv:
    case Op::FEq: case Op::FNe: case Op::FLt: case Op::FLe: case Op::FGt: case Op::FGe:
    case Op::FPToSI:
        return isFloat;
    default:
        return false;
    }
}

struct IntMulAccumulateFusion {
    bool enabled = false;
    bool isSub = false;
    int thirdReg = -1;
    int thirdOff = -1;
    int fusedDestOff = -1;
};

static std::unordered_set<int> collectPointerLikeRegs(const Function& func) {
    std::unordered_set<int> pointerRegs;
    for (size_t i = 0; i < func.paramRegs.size(); ++i) {
        if (i < func.paramTypes.size() && func.paramTypes[i].isArray())
            pointerRegs.insert(func.paramRegs[i]);
    }

    bool changed = true;
    while (changed) {
        changed = false;
        for (const auto& block : func.blocks) {
            for (const auto& instr : block.instrs) {
                if (instr.dest <= 0) continue;
                bool isPointerLike = false;
                switch (instr.op) {
                case Op::Alloca:
                case Op::GlobalAddr:
                case Op::GEP:
                    isPointerLike = true;
                    break;
                case Op::Load:
                    isPointerLike = instr.type.isArray();
                    break;
                case Op::Copy:
                    isPointerLike = instr.args.size() == 1 && pointerRegs.count(instr.args[0]) != 0;
                    break;
                default:
                    break;
                }
                if (isPointerLike)
                    changed = pointerRegs.insert(instr.dest).second || changed;
            }
        }
    }
    return pointerRegs;
}

static void frameAddr(S& o, int dst, int off) {
    if (off >= 0 && off <= 4095) {
        o << "\tsub " << xr(dst) << ", x29, #" << off << "\n";
    } else {
        movImm64(o, dst, off);
        o << "\tsub " << xr(dst) << ", x29, " << xr(dst) << "\n";
    }
}

static void adjustSp(S& o, const char* op, int amount) {
    if (amount <= 0) return;
    if (amount <= 4095) {
        o << "\t" << op << " sp, sp, #" << amount << "\n";
    } else {
        movImm64(o, 16, amount);
        o << "\t" << op << " sp, sp, x16\n";
    }
}

static void load(S& o, int dst, int off) {
    frameAddr(o, 17, off);
    o << "\tldr " << xr(dst) << ", [x17]\n";
}
static void store(S& o, int src, int off) {
    frameAddr(o, 17, off);
    o << "\tstr " << xr(src) << ", [x17]\n";
}

static void loadW(S& o, int dst, int off) {
    frameAddr(o, 17, off);
    o << "\tldr " << wr(dst) << ", [x17]\n";
}
static void storeW(S& o, int src, int off) {
    frameAddr(o, 17, off);
    o << "\tstr " << wr(src) << ", [x17]\n";
}

static void loadF(S& o, int dst, int off) {
    frameAddr(o, 17, off);
    o << "\tldr s" << dst << ", [x17]\n";
}
static void storeF(S& o, int src, int off) {
    frameAddr(o, 17, off);
    o << "\tstr s" << src << ", [x17]\n";
}

static void lowerPhiNodesForCodegen(Function& func) {
    std::unordered_map<std::string, int> labelToIndex;
    for (size_t i = 0; i < func.blocks.size(); ++i) {
        labelToIndex[func.blocks[i].label] = static_cast<int>(i);
    }

    for (auto& block : func.blocks) {
        std::vector<Instr> kept;
        kept.reserve(block.instrs.size());
        for (auto& instr : block.instrs) {
            if (instr.op != Op::Phi) {
                kept.push_back(std::move(instr));
                continue;
            }

            for (size_t incoming = 0; incoming < instr.args.size(); ++incoming) {
                auto it = labelToIndex.find(instr.phi_labels[incoming]);
                if (it == labelToIndex.end()) continue;
                auto& predInstrs = func.blocks[it->second].instrs;
                size_t insertPos = predInstrs.size();
                if (!predInstrs.empty()) {
                    Op tail = predInstrs.back().op;
                    if (tail == Op::Br || tail == Op::CondBr || tail == Op::Ret)
                        insertPos = predInstrs.size() - 1;
                }
                Instr copy;
                copy.op = Op::Copy;
                copy.dest = instr.dest;
                copy.args = {instr.args[incoming]};
                copy.type = instr.type;
                predInstrs.insert(predInstrs.begin() + insertPos, std::move(copy));
            }
        }
        block.instrs = std::move(kept);
    }
}

static void simplifyCopyChainsForCodegen(Function& func) {
    for (auto& block : func.blocks) {
        std::unordered_map<int, int> replacements;
        for (auto& instr : block.instrs) {
            for (auto& arg : instr.args) {
                int cur = arg;
                std::unordered_set<int> seen;
                while (true) {
                    if (!seen.insert(cur).second) break;
                    auto it = replacements.find(cur);
                    if (it == replacements.end()) break;
                    cur = it->second;
                }
                arg = cur;
            }
            if (instr.op == Op::Copy && instr.args.size() == 1 && instr.dest > 0) {
                for (auto it = replacements.begin(); it != replacements.end();) {
                    if (it->first == instr.dest || it->second == instr.dest)
                        it = replacements.erase(it);
                    else
                        ++it;
                }
                replacements[instr.dest] = instr.args[0];
            } else if (instr.dest > 0) {
                for (auto it = replacements.begin(); it != replacements.end();) {
                    if (it->first == instr.dest || it->second == instr.dest)
                        it = replacements.erase(it);
                    else
                        ++it;
                }
            }
        }
    }

    std::unordered_map<int, int> useCount;
    for (const auto& block : func.blocks) {
        for (const auto& instr : block.instrs) {
            for (int arg : instr.args) useCount[arg]++;
        }
    }

    for (auto& block : func.blocks) {
        std::vector<Instr> kept;
        kept.reserve(block.instrs.size());
        for (auto& instr : block.instrs) {
            if (instr.op == Op::Copy && instr.args.size() == 1) {
                if (instr.dest == instr.args[0]) continue;
                auto it = useCount.find(instr.dest);
                if (it == useCount.end() || it->second == 0) continue;
            }
            kept.push_back(std::move(instr));
        }
        block.instrs = std::move(kept);
    }
}

std::string CodeGen::generate(Module& mod) {
    S o;
    o << "\t.arch armv8-a\n\n";
    std::unordered_set<std::string> initializedGlobals;
    for (auto& [name, vals] : mod.globalInits) {
        initializedGlobals.insert(name);
        o << "\t.data\n";
        o << "\t.global " << name << "\n";
        o << "\t.align 2\n";
        o << name << ":\n";
        for (int32_t v : vals)
            o << "\t.word " << v << "\n";
    }
    for (auto& [name, type] : mod.globals) {
        if (!initializedGlobals.count(name))
            o << "\t.comm " << name << ", " << (type.flatSize()*4) << ", 8\n";
    }
    o << "\t.text\n";
    o << "\t.global getint,getch,getfloat,getarray,getfarray\n";
    o << "\t.global putint,putch,putfloat,putarray,putfarray,putf\n";
    o << "\t.global starttime,stoptime\n";

    for (auto& f : mod.funcs) {
        lowerPhiNodesForCodegen(f);
        simplifyCopyChainsForCodegen(f);
        auto pointerRegs = collectPointerLikeRegs(f);
        vrOff.clear(); allocaOff.clear(); nextOff = 8; // locals live below x29; saved x29/x30 live at x29/x29+8
        std::vector<std::pair<int, int>> allocas;
        struct ParamLoc {
            bool isFloat = false;
            bool onStack = false;
            int index = 0;
            common::Type type;
        };
        std::unordered_map<int, ParamLoc> paramLoc;
        int paramGp = 0, paramFp = 0, paramStack = 0;
        for (size_t pi = 0; pi < f.paramRegs.size(); ++pi) {
            bool isFloat = f.paramTypes[pi].prim == common::PrimType::Float && !f.paramTypes[pi].isArray();
            ParamLoc loc;
            loc.isFloat = isFloat;
            loc.type = f.paramTypes[pi];
            if (isFloat) {
                if (paramFp < 8) loc.index = paramFp++;
                else { loc.onStack = true; loc.index = paramStack++; }
            } else {
                if (paramGp < 8) loc.index = paramGp++;
                else { loc.onStack = true; loc.index = paramStack++; }
            }
            paramLoc[f.paramRegs[pi]] = loc;
        }
        auto reserve = [&](int vr) { if (vr > 0) off(vr); };
        for (auto& pr : f.paramRegs) reserve(pr);
        for (auto& bb : f.blocks) {
            for (auto& i : bb.instrs) {
                reserve(i.dest);
                for (int arg : i.args) reserve(arg);
                if (i.op == Op::Alloca)
                    allocas.push_back({i.dest, alignTo(std::max(1, i.imm), 8)});
            }
        }
        int dataOff = alignTo(nextOff, 8);
        for (auto& [vr, size] : allocas) {
            dataOff += size;
            allocaOff[vr] = dataOff;
        }

        int frame = alignTo(dataOff, 16);
        o << "\n\t.global " << f.name << "\n\t.type " << f.name << ", %function\n";
        o << f.name << ":\n\tstp x29,x30,[sp,#-16]!\n\tmov x29,sp\n";
        adjustSp(o, "sub", frame);

        std::unordered_map<int, int32_t> intConsts;
        auto functionUseCount = collectUseCount(f);
        auto scalarAllocaAddrs = collectScalarAllocaAddrs(f);
        std::unordered_map<int, const Instr*> regDefs;
        std::unordered_map<int, int32_t> directIntConsts;
        for (const auto& block : f.blocks) {
            for (const auto& instr : block.instrs) {
                if (instr.dest <= 0) continue;
                regDefs[instr.dest] = &instr;
                if (isIntConstMaterialization(instr)) {
                    directIntConsts[instr.dest] = instr.imm;
                }
            }
        }
        for (auto& bb : f.blocks) {
            auto skippedIntConsts = collectImmediateOnlyIntConsts(bb, functionUseCount, optimizeMode);
            auto useCount = collectUseCount(bb);
            bool haveCachedScalarInt = false;
            int cachedScalarIntAddr = -1;
            bool haveCachedScalarFloat = false;
            int cachedScalarFloatAddr = -1;
            bool haveCachedVRegInt0 = false;
            int cachedVRegIntOff0 = -1;
            bool haveCachedVRegInt1 = false;
            int cachedVRegIntOff1 = -1;
            bool haveCachedVRegFloat0 = false;
            int cachedVRegFloatOff0 = -1;
            bool haveCachedVRegFloat1 = false;
            int cachedVRegFloatOff1 = -1;
            auto invalidateScalarForwarding = [&]() {
                haveCachedScalarInt = false;
                cachedScalarIntAddr = -1;
                haveCachedScalarFloat = false;
                cachedScalarFloatAddr = -1;
            };
            auto invalidateVRegForwarding = [&]() {
                haveCachedVRegInt0 = false;
                cachedVRegIntOff0 = -1;
                haveCachedVRegInt1 = false;
                cachedVRegIntOff1 = -1;
                haveCachedVRegFloat0 = false;
                cachedVRegFloatOff0 = -1;
                haveCachedVRegFloat1 = false;
                cachedVRegFloatOff1 = -1;
            };
            auto cacheVRegIntFromW8 = [&](int off) {
                if (haveCachedVRegInt0 && cachedVRegIntOff0 == off) {
                    o << "\tmov w14,w8\n";
                    return;
                }
                if (haveCachedVRegInt0) {
                    o << "\tmov w15,w14\n";
                    haveCachedVRegInt1 = true;
                    cachedVRegIntOff1 = cachedVRegIntOff0;
                }
                o << "\tmov w14,w8\n";
                haveCachedVRegInt0 = true;
                cachedVRegIntOff0 = off;
            };
            auto cacheVRegFloatFromS8 = [&](int off) {
                if (haveCachedVRegFloat0 && cachedVRegFloatOff0 == off) {
                    o << "\tfmov s14,s8\n";
                    return;
                }
                if (haveCachedVRegFloat0) {
                    o << "\tfmov s15,s14\n";
                    haveCachedVRegFloat1 = true;
                    cachedVRegFloatOff1 = cachedVRegFloatOff0;
                }
                o << "\tfmov s14,s8\n";
                haveCachedVRegFloat0 = true;
                cachedVRegFloatOff0 = off;
            };
            auto loadVRegW = [&](int dst, int off) {
                if (haveCachedVRegInt0 && cachedVRegIntOff0 == off) {
                    o << "\tmov " << wr(dst) << ",w14\n";
                } else if (haveCachedVRegInt1 && cachedVRegIntOff1 == off) {
                    o << "\tmov " << wr(dst) << ",w15\n";
                } else {
                    loadW(o, dst, off);
                }
            };
            auto loadIntValue = [&](int dst, int reg, int off) {
                auto it = intConsts.find(reg);
                if (it != intConsts.end()) {
                    movImm32(o, dst, it->second);
                    return;
                }
                loadVRegW(dst, off);
            };
            auto loadVRegF = [&](int dst, int off) {
                if (haveCachedVRegFloat0 && cachedVRegFloatOff0 == off) {
                    o << "\tfmov s" << dst << ",s14\n";
                } else if (haveCachedVRegFloat1 && cachedVRegFloatOff1 == off) {
                    o << "\tfmov s" << dst << ",s15\n";
                } else {
                    loadF(o, dst, off);
                }
            };
            if (!bb.label.empty()) o << labelFor(f.name, bb.label) << ":\n";
            for (size_t idx = 0; idx < bb.instrs.size(); ++idx) {
                auto& i = bb.instrs[idx];
                const Instr* nextInstr = idx + 1 < bb.instrs.size() ? &bb.instrs[idx + 1] : nullptr;
                const Instr* instrAfterNext = idx + 2 < bb.instrs.size() ? &bb.instrs[idx + 2] : nullptr;
                const Instr* thirdInstrAfter = idx + 3 < bb.instrs.size() ? &bb.instrs[idx + 3] : nullptr;
                int A = off(i.dest);  // allocate dest slot
                int O0 = i.args.size()>0 ? off(i.args[0]) : -1;
                int O1 = i.args.size()>1 ? off(i.args[1]) : -1;
                if (i.dest > 0)
                    intConsts.erase(i.dest);

                // Integer arithmetic (load values as 32-bit)
                auto store1 = [&]() { storeW(o, 8, A); cacheVRegIntFromW8(A); };
                auto store1f = [&]() { storeF(o, 8, A); cacheVRegFloatFromS8(A); };
                bool fuseCompareBranch = false;
                bool fuseRemTwoCompareBranch = false;
                bool remTwoBranchOnOne = false;
                if (optimizeMode && nextInstr && i.dest > 0 &&
                    (i.op == Op::IEq || i.op == Op::INe || i.op == Op::ILt ||
                     i.op == Op::ILe || i.op == Op::IGt || i.op == Op::IGe) &&
                    nextInstr->op == Op::CondBr && nextInstr->args.size() == 1 &&
                    nextInstr->args[0] == i.dest && useCount[i.dest] == 1) {
                    fuseCompareBranch = true;
                    const Instr* lhsDef = nullptr;
                    const Instr* rhsDef = nullptr;
                    if (i.args.size() == 2) {
                        auto lhsIt = regDefs.find(i.args[0]);
                        auto rhsIt = regDefs.find(i.args[1]);
                        if (lhsIt != regDefs.end()) lhsDef = lhsIt->second;
                        if (rhsIt != regDefs.end()) rhsDef = rhsIt->second;
                    }
                    if (lhsDef && matchRemTwoCompareZero(i, *lhsDef, directIntConsts, remTwoBranchOnOne)) {
                        fuseRemTwoCompareBranch = true;
                    } else if (rhsDef && matchRemTwoCompareZero(i, *rhsDef, directIntConsts, remTwoBranchOnOne)) {
                        fuseRemTwoCompareBranch = true;
                    }
                }
                bool fuseValueStore = false;
                if (optimizeMode && nextInstr && i.dest > 0 && producesScalarInReg(i) &&
                    nextInstr->op == Op::Store && nextInstr->args.size() == 2 &&
                    nextInstr->args[1] == i.dest && useCount[i.dest] == 1) {
                    fuseValueStore = true;
                }
                bool fuseValueRet = false;
                if (optimizeMode && nextInstr && i.dest > 0 && producesScalarInReg(i) &&
                    nextInstr->op == Op::Ret && nextInstr->args.size() == 1 &&
                    nextInstr->args[0] == i.dest && useCount[i.dest] == 1) {
                    fuseValueRet = true;
                }
                bool fuseLoadArg0Consumer = false;
                if (optimizeMode && i.op == Op::Load && nextInstr && i.dest > 0 &&
                    nextInstr->args.size() >= 1 && nextInstr->args[0] == i.dest &&
                    useCount[i.dest] == 1 && supportsLoadArg0Forward(*nextInstr, i.type)) {
                    fuseLoadArg0Consumer = true;
                }
                bool fuseGepStore = false;
                int fusedGepStoreValueReg = -1;
                int fusedGepStoreValueOff = -1;
                if (optimizeMode && i.op == Op::GEP && i.dest > 0 && i.args.size() == 2 &&
                    nextInstr && nextInstr->op == Op::Store && nextInstr->args.size() == 2 &&
                    nextInstr->args[0] == i.dest && useCount[i.dest] == 1 &&
                    !nextInstr->type.isArray() && nextInstr->type.prim != common::PrimType::Float) {
                    fuseGepStore = true;
                    fusedGepStoreValueReg = nextInstr->args[1];
                    fusedGepStoreValueOff = off(nextInstr->args[1]);
                }
                bool fuseGepLoad = false;
                int fusedGepLoadDestOff = -1;
                if (optimizeMode && i.op == Op::GEP && i.dest > 0 && i.args.size() == 2 &&
                    nextInstr && nextInstr->op == Op::Load && nextInstr->args.size() == 1 &&
                    nextInstr->args[0] == i.dest && nextInstr->dest > 0 && useCount[i.dest] == 1 &&
                    !nextInstr->type.isArray() && nextInstr->type.prim != common::PrimType::Float) {
                    fuseGepLoad = true;
                    fusedGepLoadDestOff = off(nextInstr->dest);
                }
                IntMulAccumulateFusion fuseIntMulAccumulate;
                if (optimizeMode && nextInstr && i.dest > 0 && i.op == Op::Mul &&
                    !i.type.isArray() && i.type.prim != common::PrimType::Float &&
                    i.args.size() == 2 && useCount[i.dest] == 1 &&
                    nextInstr->dest > 0 && !nextInstr->type.isArray() &&
                    nextInstr->type.prim != common::PrimType::Float &&
                    nextInstr->args.size() == 2) {
                    if (nextInstr->op == Op::Add) {
                        if (nextInstr->args[0] == i.dest) {
                            fuseIntMulAccumulate.enabled = true;
                            fuseIntMulAccumulate.thirdReg = nextInstr->args[1];
                        } else if (nextInstr->args[1] == i.dest) {
                            fuseIntMulAccumulate.enabled = true;
                            fuseIntMulAccumulate.thirdReg = nextInstr->args[0];
                        }
                    } else if (nextInstr->op == Op::Sub && nextInstr->args[1] == i.dest) {
                        fuseIntMulAccumulate.enabled = true;
                        fuseIntMulAccumulate.isSub = true;
                        fuseIntMulAccumulate.thirdReg = nextInstr->args[0];
                    }
                    if (fuseIntMulAccumulate.enabled) {
                        fuseIntMulAccumulate.thirdOff = off(fuseIntMulAccumulate.thirdReg);
                        fuseIntMulAccumulate.fusedDestOff = off(nextInstr->dest);
                    }
                }
                bool consumeFusedLoadArg0Int = false;
                bool consumeFusedLoadArg0Float = false;
                if (optimizeMode && idx > 0) {
                    const Instr& prevInstr = bb.instrs[idx - 1];
                    if (prevInstr.op == Op::Load && prevInstr.dest > 0 &&
                        i.args.size() >= 1 && i.args[0] == prevInstr.dest &&
                        useCount[prevInstr.dest] == 1 &&
                        supportsLoadArg0Forward(i, prevInstr.type)) {
                        if (prevInstr.type.prim == common::PrimType::Float)
                            consumeFusedLoadArg0Float = true;
                        else if (!prevInstr.type.isArray())
                            consumeFusedLoadArg0Int = true;
                    }
                }
                auto emitRawIntCmp = [&]() {
                    if (optimizeMode && i.args.size() == 2) {
                        auto ri = intConsts.find(i.args[1]);
                        if (ri != intConsts.end() && fitsCmpImm(ri->second)) {
                            if (!consumeFusedLoadArg0Int) loadIntValue(8, i.args[0], O0);
                            o << "\tcmp w8,#" << ri->second << "\n";
                            return;
                        }
                    }
                    if (!consumeFusedLoadArg0Int) loadIntValue(8, i.args[0], O0);
                    loadIntValue(9, i.args[1], O1);
                    o << "\tcmp w8,w9\n";
                };
                auto emitIntCmp = [&](const char* cond) {
                    if (optimizeMode && i.args.size() == 2) {
                        auto ri = intConsts.find(i.args[1]);
                        if (ri != intConsts.end() && fitsCmpImm(ri->second)) {
                            if (!consumeFusedLoadArg0Int) loadIntValue(8, i.args[0], O0);
                            o << "\tcmp w8,#" << ri->second << "\n\tcset w8," << cond << "\n";
                            store1();
                            return;
                        }
                    }
                    if (!consumeFusedLoadArg0Int) loadIntValue(8, i.args[0], O0);
                    loadIntValue(9, i.args[1], O1);
                    o << "\tcmp w8,w9\n\tcset w8," << cond << "\n";
                    store1();
                };
                auto load2 = [&]() {
                    if (!consumeFusedLoadArg0Int) loadIntValue(8, i.args[0], O0);
                    loadIntValue(9, i.args[1], O1);
                };
                auto load2f = [&]() {
                    if (!consumeFusedLoadArg0Float) loadVRegF(8, O0);
                    loadVRegF(9, O1);
                };
                auto maybeStore1 = [&]() { if (!(fuseValueStore || fuseValueRet || fuseLoadArg0Consumer)) store1(); };
                auto maybeStore1f = [&]() { if (!(fuseValueStore || fuseValueRet || fuseLoadArg0Consumer)) store1f(); };
                if (optimizeMode && i.op == Op::SRem && nextInstr && instrAfterNext) {
                    bool chainBranchOnOne = false;
                    const Instr* cmpInstr = nextInstr;
                    const Instr* branchInstr = instrAfterNext;
                    size_t skipCount = 2;
                    if (isIntConstMaterialization(*nextInstr) &&
                        useCount.count(nextInstr->dest) && useCount.at(nextInstr->dest) == 1 &&
                        thirdInstrAfter) {
                        cmpInstr = instrAfterNext;
                        branchInstr = thirdInstrAfter;
                        skipCount = 3;
                    }
                    if (matchRemTwoCompareZeroChain(
                            i, *cmpInstr, *branchInstr, directIntConsts, useCount, chainBranchOnOne)) {
                        if (!consumeFusedLoadArg0Int) loadIntValue(8, i.args[0], O0);
                        o << "\t" << (chainBranchOnOne ? "tbnz" : "tbz")
                          << " w8,#0," << labelFor(f.name, branchInstr->strVal) << "\n";
                        o << "\tb " << labelFor(f.name, branchInstr->label) << "\n";
                        idx += skipCount;
                        continue;
                    }
                }
                auto emitShiftedSelf = [&](int dst, int src, int shift) {
                    if (shift == 0) {
                        if (dst != src) o << "\tmov " << wr(dst) << "," << wr(src) << "\n";
                    } else {
                        o << "\tlsl " << wr(dst) << "," << wr(src) << ",#" << shift << "\n";
                    }
                };
                auto emitConstMul = [&](int valueReg, int valueOff, int32_t factor) -> bool {
                    if (factor == 0) {
                        movImm32(o, 8, 0);
                        maybeStore1();
                        return true;
                    }
                    if (factor == 1) {
                        if (!(consumeFusedLoadArg0Int && !i.args.empty() && valueReg == i.args[0]))
                            loadIntValue(8, valueReg, valueOff);
                        maybeStore1();
                        return true;
                    }
                    if (factor == -1) {
                        if (!(consumeFusedLoadArg0Int && !i.args.empty() && valueReg == i.args[0]))
                            loadIntValue(8, valueReg, valueOff);
                        o << "\tneg w8,w8\n";
                        maybeStore1();
                        return true;
                    }

                    bool negativeFactor = factor < 0;
                    if (factor == std::numeric_limits<int32_t>::min()) return false;
                    uint32_t absFactor = static_cast<uint32_t>(negativeFactor ? -factor : factor);
                    int shift = 0;
                    if (!(consumeFusedLoadArg0Int && !i.args.empty() && valueReg == i.args[0]))
                        loadIntValue(8, valueReg, valueOff);
                    if (positivePowerOfTwo32(absFactor, shift)) {
                        o << "\tlsl w8,w8,#" << shift << "\n";
                        if (negativeFactor) o << "\tneg w8,w8\n";
                        maybeStore1();
                        return true;
                    }

                    if (__builtin_popcount(absFactor) == 2) {
                        int lowShift = __builtin_ctz(absFactor);
                        int highShift = __builtin_ctz(absFactor & ~(uint32_t(1) << lowShift));
                        emitShiftedSelf(9, 8, highShift);
                        emitShiftedSelf(8, 8, lowShift);
                        o << "\tadd w8,w8,w9\n";
                        if (negativeFactor) o << "\tneg w8,w8\n";
                        maybeStore1();
                        return true;
                    }

                    for (int lowShift = 0; lowShift < 31; ++lowShift) {
                        uint32_t candidate = absFactor + (uint32_t(1) << lowShift);
                        int highShift = 0;
                        if (!positivePowerOfTwo32(candidate, highShift)) continue;
                        emitShiftedSelf(9, 8, lowShift);
                        emitShiftedSelf(8, 8, highShift);
                        o << "\tsub w8,w8,w9\n";
                        if (negativeFactor) o << "\tneg w8,w8\n";
                        maybeStore1();
                        return true;
                    }

                    return false;
                };

                switch (i.op) {
                case Op::Copy:
                    if (i.args.empty()) {
                        if (i.dest > 0) intConsts[i.dest] = i.imm;
                        auto useIt = functionUseCount.find(i.dest);
                        if (useIt == functionUseCount.end() || useIt->second == 0) break;
                        movImm32(o, 8, i.imm);
                        maybeStore1();
                    } else if (pointerRegs.count(i.dest) != 0) {
                        load(o, 8, O0);
                        store(o, 8, A);
                    } else if (i.type.prim == common::PrimType::Float) {
                        if (!consumeFusedLoadArg0Float) loadVRegF(8, O0);
                        maybeStore1f();
                    } else {
                        if (!consumeFusedLoadArg0Int) loadIntValue(8, i.args[0], O0);
                        maybeStore1();
                    }
                    break;
                case Op::Select:
                    if (i.args.size() == 3) {
                        if (i.type.prim == common::PrimType::Float) {
                            loadIntValue(11, i.args[0], O0);
                            loadF(o, 9, off(i.args[1]));
                            loadF(o, 10, off(i.args[2]));
                            o << "\tcmp w11,#0\n";
                            o << "\tfcsel s8,s9,s10,ne\n";
                            maybeStore1f();
                        } else {
                            loadIntValue(11, i.args[0], O0);
                            loadIntValue(9, i.args[1], off(i.args[1]));
                            loadIntValue(10, i.args[2], off(i.args[2]));
                            o << "\tcmp w11,#0\n";
                            o << "\tcsel w8,w9,w10,ne\n";
                            maybeStore1();
                        }
                    }
                    break;
                case Op::Add:
                    if (i.args.empty()) {
                        if (i.dest > 0) intConsts[i.dest] = i.imm;
                        auto useIt = functionUseCount.find(i.dest);
                        if (skippedIntConsts.count(i.dest) || useIt == functionUseCount.end() || useIt->second == 0) break;
                        movImm32(o, 8, i.imm);
                        maybeStore1();
                    }
                    else if (optimizeMode && i.args.size() == 2) {
                        auto li = intConsts.find(i.args[0]);
                        auto ri = intConsts.find(i.args[1]);
                        if (ri != intConsts.end() && fitsAddSubImm(ri->second)) {
                            if (!consumeFusedLoadArg0Int) loadIntValue(8, i.args[0], O0);
                            o << "\tadd w8,w8,#" << ri->second << "\n";
                            maybeStore1();
                        } else if (li != intConsts.end() && fitsAddSubImm(li->second)) {
                            loadIntValue(8, i.args[1], O1);
                            o << "\tadd w8,w8,#" << li->second << "\n";
                            maybeStore1();
                        } else {
                            load2();
                            o << "\tadd w8,w8,w9\n";
                            maybeStore1();
                        }
                    } else {
                        load2();
                        o << "\tadd w8,w8,w9\n";
                        maybeStore1();
                    }
                    break;
                case Op::Sub:
                    if (i.args.size()==1) { if (!consumeFusedLoadArg0Int) loadIntValue(8, i.args[0], O0); o << "\tneg w8,w8\n"; maybeStore1(); }
                    else if (optimizeMode && i.args.size() == 2) {
                        auto ri = intConsts.find(i.args[1]);
                        if (ri != intConsts.end() && fitsAddSubImm(ri->second)) {
                            if (!consumeFusedLoadArg0Int) loadIntValue(8, i.args[0], O0);
                            o << "\tsub w8,w8,#" << ri->second << "\n";
                            maybeStore1();
                        } else {
                            load2();
                            o << "\tsub w8,w8,w9\n";
                            maybeStore1();
                        }
                    } else {
                        load2();
                        o << "\tsub w8,w8,w9\n";
                        maybeStore1();
                    }
                    break;
                case Op::And:
                    load2();
                    o << "\tand w8,w8,w9\n";
                    maybeStore1();
                    break;
                case Op::Or:
                    load2();
                    o << "\torr w8,w8,w9\n";
                    maybeStore1();
                    break;
                case Op::Xor:
                    load2();
                    o << "\teor w8,w8,w9\n";
                    maybeStore1();
                    break;
                case Op::Not:
                    if (!consumeFusedLoadArg0Int) loadIntValue(8, i.args[0], O0);
                    o << "\tmvn w8,w8\n";
                    maybeStore1();
                    break;
                case Op::Mul:
                    if (fuseIntMulAccumulate.enabled) {
                        load2();
                        loadIntValue(10, fuseIntMulAccumulate.thirdReg, fuseIntMulAccumulate.thirdOff);
                        if (fuseIntMulAccumulate.isSub)
                            o << "\tmsub w8,w8,w9,w10\n";
                        else
                            o << "\tmadd w8,w8,w9,w10\n";
                        storeW(o, 8, fuseIntMulAccumulate.fusedDestOff);
                        cacheVRegIntFromW8(fuseIntMulAccumulate.fusedDestOff);
                        ++idx;
                    } else {
                        bool emittedConstMul = false;
                        if (optimizeMode && i.args.size() == 2) {
                            auto li = intConsts.find(i.args[0]);
                            auto ri = intConsts.find(i.args[1]);
                            if (ri != intConsts.end()) {
                                emittedConstMul = emitConstMul(i.args[0], O0, ri->second);
                            } else if (li != intConsts.end()) {
                                emittedConstMul = emitConstMul(i.args[1], O1, li->second);
                            }
                        }
                        if (!emittedConstMul) {
                            load2();
                            o << "\tmul w8,w8,w9\n";
                            maybeStore1();
                        }
                    }
                    break;
                case Op::SMul64RemConst:
                    if (!consumeFusedLoadArg0Int) loadIntValue(8, i.args[0], O0);
                    loadIntValue(9, i.args[1], O1);
                    o << "\tsmull x8,w8,w9\n";
                    movImm64(o, 9, i.imm);
                    o << "\tsdiv x10,x8,x9\n";
                    o << "\tmsub x8,x10,x9,x8\n";
                    maybeStore1();
                    break;
                case Op::ShiftRemAdd: {
                    if (!consumeFusedLoadArg0Int) loadIntValue(8, i.args[0], O0);
                    int shift = i.imm;
                    o << "\tlsl w8,w8,#" << shift << "\n";
                    maybeStore1();
                    break;
                }
                case Op::SDiv: {
                    auto cit = i.args.size() > 1 ? intConsts.find(i.args[1]) : intConsts.end();
                    int shift = 0;
                    int32_t absDiv = 0;
                    bool negative = false;
                    if (optimizeMode && cit != intConsts.end() && powerOfTwoDivisor(cit->second, shift, absDiv, negative)) {
                        if (!consumeFusedLoadArg0Int) loadIntValue(8, i.args[0], O0);
                        if (shift != 0) {
                            o << "\tcmp w8,#0\n";
                            movImm32(o, 10, absDiv - 1);
                            o << "\tadd w10,w8,w10\n";
                            o << "\tcsel w8,w10,w8,lt\n";
                            o << "\tasr w8,w8,#" << shift << "\n";
                        }
                        if (negative) o << "\tneg w8,w8\n";
                        maybeStore1();
                    } else if (optimizeMode && cit != intConsts.end()) {
                        HotConstDivInfo info;
                        if (!getConstDivisorInfo(cit->second, info, negative)) {
                            load2(); o << "\tsdiv w8,w8,w9\n"; maybeStore1();
                            break;
                        }
                        if (!consumeFusedLoadArg0Int) loadIntValue(8, i.args[0], O0);
                        emitHotConstDivQuotient(o, info, negative);
                        maybeStore1();
                    } else {
                        load2(); o << "\tsdiv w8,w8,w9\n"; maybeStore1();
                    }
                    break;
                }
                case Op::SRem: {
                    auto cit = i.args.size() > 1 ? intConsts.find(i.args[1]) : intConsts.end();
                    int shift = 0;
                    int32_t absDiv = 0;
                    bool negative = false;
                    if (optimizeMode && cit != intConsts.end() && powerOfTwoDivisor(cit->second, shift, absDiv, negative)) {
                        if (shift == 0) {
                            movImm32(o, 8, 0);
                        } else {
                            if (!consumeFusedLoadArg0Int) loadIntValue(8, i.args[0], O0);
                            o << "\tmov w11,w8\n";
                            o << "\tcmp w8,#0\n";
                            movImm32(o, 10, absDiv - 1);
                            o << "\tadd w10,w8,w10\n";
                            o << "\tcsel w10,w10,w8,lt\n";
                            o << "\tasr w10,w10,#" << shift << "\n";
                            o << "\tlsl w10,w10,#" << shift << "\n";
                            o << "\tsub w8,w11,w10\n";
                        }
                        maybeStore1();
                    } else if (optimizeMode && cit != intConsts.end()) {
                        HotConstDivInfo info;
                        if (!getConstDivisorInfo(cit->second, info, negative)) {
                            load2(); o << "\tsdiv w10,w8,w9\n\tmsub w8,w10,w9,w8\n"; maybeStore1();
                            break;
                        }
                        if (!consumeFusedLoadArg0Int) loadIntValue(8, i.args[0], O0);
                        o << "\tmov w11,w8\n";
                        emitHotConstDivQuotient(o, info, false);
                        movImm32(o, 10, info.divisor);
                        o << "\tmsub w8,w8,w10,w11\n";
                        maybeStore1();
                    } else {
                        load2(); o << "\tsdiv w10,w8,w9\n\tmsub w8,w10,w9,w8\n"; maybeStore1();
                    }
                    break;
                }

                case Op::FAdd:
                    if (i.args.empty()) { movImm32(o, 8, floatBits(i.fImm)); o << "\tfmov s8,w8\n"; maybeStore1f(); }
                    else { load2f(); o << "\tfadd s8,s8,s9\n"; maybeStore1f(); } break;
                case Op::FSub:
                    if (i.args.size()==1) { if (!consumeFusedLoadArg0Float) loadVRegF(8,O0); o << "\tfneg s8,s8\n"; maybeStore1f(); }
                    else { load2f(); o << "\tfsub s8,s8,s9\n"; maybeStore1f(); } break;
                case Op::FMul: load2f(); o << "\tfmul s8,s8,s9\n"; maybeStore1f(); break;
                case Op::FDiv: load2f(); o << "\tfdiv s8,s8,s9\n"; maybeStore1f(); break;

                case Op::IEq:
                    if (fuseRemTwoCompareBranch) {
                        int valueReg = -1;
                        auto lhsIt = regDefs.find(i.args[0]);
                        auto rhsIt = regDefs.find(i.args[1]);
                        if (lhsIt != regDefs.end() && lhsIt->second->op == Op::SRem)
                            valueReg = lhsIt->second->args[0];
                        else if (rhsIt != regDefs.end() && rhsIt->second->op == Op::SRem)
                            valueReg = rhsIt->second->args[0];
                        loadIntValue(8, valueReg, off(valueReg));
                    } else if (fuseCompareBranch) emitRawIntCmp();
                    else emitIntCmp("eq");
                    break;
                case Op::INe:
                    if (fuseRemTwoCompareBranch) {
                        int valueReg = -1;
                        auto lhsIt = regDefs.find(i.args[0]);
                        auto rhsIt = regDefs.find(i.args[1]);
                        if (lhsIt != regDefs.end() && lhsIt->second->op == Op::SRem)
                            valueReg = lhsIt->second->args[0];
                        else if (rhsIt != regDefs.end() && rhsIt->second->op == Op::SRem)
                            valueReg = rhsIt->second->args[0];
                        loadIntValue(8, valueReg, off(valueReg));
                    } else if (fuseCompareBranch) emitRawIntCmp();
                    else emitIntCmp("ne");
                    break;
                case Op::ILt: if (fuseCompareBranch) emitRawIntCmp(); else emitIntCmp("lt"); break;
                case Op::ILe: if (fuseCompareBranch) emitRawIntCmp(); else emitIntCmp("le"); break;
                case Op::IGt: if (fuseCompareBranch) emitRawIntCmp(); else emitIntCmp("gt"); break;
                case Op::IGe: if (fuseCompareBranch) emitRawIntCmp(); else emitIntCmp("ge"); break;
                case Op::FEq: load2f(); o << "\tfcmp s8,s9\n\tcset w8,eq\n"; store1(); break;
                case Op::FNe: load2f(); o << "\tfcmp s8,s9\n\tcset w8,ne\n"; store1(); break;
                case Op::FLt: load2f(); o << "\tfcmp s8,s9\n\tcset w8,mi\n"; store1(); break;
                case Op::FLe: load2f(); o << "\tfcmp s8,s9\n\tcset w8,ls\n"; store1(); break;
                case Op::FGt: load2f(); o << "\tfcmp s8,s9\n\tcset w8,gt\n"; store1(); break;
                case Op::FGe: load2f(); o << "\tfcmp s8,s9\n\tcset w8,ge\n"; store1(); break;

                case Op::Br: o << "\tb " << labelFor(f.name, i.label) << "\n"; break;
                case Op::CondBr:
                    if (optimizeMode && idx > 0) {
                        auto& prev = bb.instrs[idx - 1];
                        bool branchOnOne = false;
                        if (prev.dest > 0 && i.args.size() == 1 && i.args[0] == prev.dest &&
                            useCount[prev.dest] == 1 &&
                            prev.args.size() == 2) {
                            const Instr* lhsDef = nullptr;
                            const Instr* rhsDef = nullptr;
                            auto lhsIt = regDefs.find(prev.args[0]);
                            auto rhsIt = regDefs.find(prev.args[1]);
                            if (lhsIt != regDefs.end()) lhsDef = lhsIt->second;
                            if (rhsIt != regDefs.end()) rhsDef = rhsIt->second;
                            if ((lhsDef && matchRemTwoCompareZero(prev, *lhsDef, directIntConsts, branchOnOne)) ||
                                (rhsDef && matchRemTwoCompareZero(prev, *rhsDef, directIntConsts, branchOnOne))) {
                                o << "\t" << (branchOnOne ? "tbnz" : "tbz")
                                  << " w8,#0," << labelFor(f.name, i.strVal) << "\n";
                                o << "\tb " << labelFor(f.name, i.label) << "\n";
                                break;
                            }
                        }
                        const char* inv = invertIntCond(prev.op);
                        if (inv && prev.dest > 0 && i.args.size() == 1 &&
                            i.args[0] == prev.dest && useCount[prev.dest] == 1) {
                            o << "\tb." << inv << " " << labelFor(f.name, i.strVal) << "\n";
                            o << "\tb " << labelFor(f.name, i.label) << "\n";
                            break;
                        }
                    }
                    if (i.type.prim == common::PrimType::Float) {
                        if (!consumeFusedLoadArg0Float) loadVRegF(8, O0);
                        o << "\tfcmp s8,#0.0\n\tb.eq " << labelFor(f.name, i.strVal) << "\n\tb " << labelFor(f.name, i.label) << "\n";
                    } else {
                        if (!consumeFusedLoadArg0Int) loadIntValue(8, i.args[0], O0);
                        o << "\tcmp w8,#0\n\tb.eq " << labelFor(f.name, i.strVal) << "\n\tb " << labelFor(f.name, i.label) << "\n";
                    }
                    break;
                case Op::Ret:
                    if (!i.args.empty()) {
                        bool consumeFusedRet = false;
                        const Instr* prevInstr = idx > 0 ? &bb.instrs[idx - 1] : nullptr;
                        if (optimizeMode && prevInstr && prevInstr->dest > 0 &&
                            producesScalarInReg(*prevInstr) && i.args.size() == 1 &&
                            i.args[0] == prevInstr->dest && useCount[prevInstr->dest] == 1) {
                            consumeFusedRet = true;
                        }
                        if (consumeFusedRet) {
                            if (f.retType.prim == common::PrimType::Float) {
                                o << "\tfmov s0,s8\n";
                            } else {
                                o << "\tmov w0,w8\n";
                            }
                        } else
                        if (f.retType.prim == common::PrimType::Float) loadF(o, 0, O0);
                        else loadW(o, 0, O0);
                    }
                    o << "\tb ." << f.name << "_exit\n"; break;

                case Op::SysYCall: case Op::Call:
                    {
                    int gpNeeded = 0, fpNeeded = 0, extraArgs = 0;
                    for (size_t j=0; j<i.args.size(); ++j) {
                        bool isFloatArg = i.argTypes[j].prim == common::PrimType::Float && !i.argTypes[j].isArray();
                        if (isFloatArg) {
                            if (fpNeeded < 8) fpNeeded++;
                            else extraArgs++;
                        } else {
                            if (gpNeeded < 8) gpNeeded++;
                            else extraArgs++;
                        }
                    }
                    int extraBytes = alignTo(extraArgs * 8, 16);
                    adjustSp(o, "sub", extraBytes);
                    int gp = 0, fp = 0, stack = 0;
                    for (size_t j=0; j<i.args.size(); j++) {
                        bool isFloatArg = i.argTypes[j].prim == common::PrimType::Float && !i.argTypes[j].isArray();
                        if (isFloatArg) {
                            if (fp < 8) loadF(o, fp++, off(i.args[j]));
                            else {
                                loadF(o, 16, off(i.args[j]));
                                o << "\tstr s16, [sp, #" << (stack++ * 8) << "]\n";
                            }
                        } else if (!i.argTypes[j].isArray() && gp < 8) {
                            loadW(o, gp++, off(i.args[j]));
                        } else if (gp < 8) {
                            load(o, gp++, off(i.args[j]));
                        } else {
                            load(o, 16, off(i.args[j]));
                            o << "\tstr x16, [sp, #" << (stack++ * 8) << "]\n";
                        }
                    }
                    o << "\tbl " << i.funcName << "\n";
                    adjustSp(o, "add", extraBytes);
                    invalidateScalarForwarding();
                    invalidateVRegForwarding();
                    if (i.dest > 0) {
                        if (i.type.prim == common::PrimType::Float) storeF(o, 0, A);
                        else storeW(o, 0, A);
                    }
                    break;
                    }

                case Op::GlobalAddr:
                    o << "\tadrp x8, " << i.strVal << "\n\tadd x8,x8,:lo12:" << i.strVal << "\n";
                    store(o, 8, A); break;

                case Op::Load: {
                    bool forwardScalarLoad = optimizeMode && !i.type.isArray() &&
                                             scalarAllocaAddrs.count(i.args[0]) != 0;
                    if (i.funcName == kAddrRecPtrSlotTag || i.type.isArray()) {
                        load(o, 9, O0); // load 64-bit address pointer
                        o << "\tldr x8, [x9]\n"; store(o, 8, A);
                    } else if (i.type.prim == common::PrimType::Float) {
                        if (forwardScalarLoad && haveCachedScalarFloat && cachedScalarFloatAddr == i.args[0]) {
                            o << "\tfmov s8,s12\n";
                        } else {
                            load(o, 9, O0);
                            o << "\tldr s8, [x9]\n";
                            if (forwardScalarLoad) {
                                o << "\tfmov s12,s8\n";
                                haveCachedScalarFloat = true;
                                cachedScalarFloatAddr = i.args[0];
                            }
                        }
                        maybeStore1f();
                    } else {
                        if (forwardScalarLoad && haveCachedScalarInt && cachedScalarIntAddr == i.args[0]) {
                            o << "\tmov w8,w12\n";
                        } else {
                            load(o, 9, O0);
                            o << "\tldr w8, [x9]\n";
                            if (forwardScalarLoad) {
                                o << "\tmov w12,w8\n";
                                haveCachedScalarInt = true;
                                cachedScalarIntAddr = i.args[0];
                            }
                        }
                        maybeStore1();
                    }
                    break;
                }
                case Op::Store: {
                    bool consumeFusedValue = false;
                    const Instr* prevInstr = idx > 0 ? &bb.instrs[idx - 1] : nullptr;
                    if (optimizeMode && prevInstr && prevInstr->dest > 0 &&
                        producesScalarInReg(*prevInstr) && i.args.size() == 2 &&
                        i.args[1] == prevInstr->dest && useCount[prevInstr->dest] == 1) {
                        consumeFusedValue = true;
                    }
                    load(o, 9, O0); // addr
                    if (i.funcName == kAddrRecPtrSlotTag) {
                        if (!consumeFusedValue) load(o, 8, O1);
                        o << "\tstr x8, [x9]\n";
                        invalidateScalarForwarding();
                    } else if (i.type.prim == common::PrimType::Float) {
                        if (!consumeFusedValue) loadF(o, 8, O1);
                        o << "\tstr s8, [x9]\n";
                        if (optimizeMode && scalarAllocaAddrs.count(i.args[0]) != 0) {
                            if (!haveCachedScalarFloat || cachedScalarFloatAddr == i.args[0]) {
                                o << "\tfmov s12,s8\n";
                                haveCachedScalarFloat = true;
                                cachedScalarFloatAddr = i.args[0];
                            }
                        } else {
                            invalidateScalarForwarding();
                        }
                    } else {
                        if (!consumeFusedValue) loadIntValue(8, i.args[1], O1);
                        auto valueConst = intConsts.find(i.args[1]);
                        if (!consumeFusedValue && valueConst != intConsts.end() && valueConst->second == 0)
                            o << "\tstr wzr, [x9]\n";
                        else
                            o << "\tstr w8, [x9]\n";
                        if (optimizeMode && scalarAllocaAddrs.count(i.args[0]) != 0) {
                            if (!haveCachedScalarInt || cachedScalarIntAddr == i.args[0]) {
                                o << "\tmov w12,w8\n";
                                haveCachedScalarInt = true;
                                cachedScalarIntAddr = i.args[0];
                            }
                        } else {
                            invalidateScalarForwarding();
                        }
                    }
                    break;
                }
                case Op::MemZero:
                    if (i.args.size() >= 2) {
                        load(o, 0, O0);
                        o << "\tmov w1, #0\n";
                        loadIntValue(2, i.args[1], O1);
                        o << "\tbl memset\n";
                        invalidateScalarForwarding();
                    } else if (i.imm > 0) {
                        load(o, 0, O0);
                        o << "\tmov w1, #0\n";
                        movImm64(o, 2, i.imm);
                        o << "\tbl memset\n";
                        invalidateScalarForwarding();
                    }
                    break;
                case Op::MemSet:
                    if (i.args.size() >= 3) {
                        int O2 = off(i.args[2]);
                        load(o, 0, O0);
                        loadIntValue(1, i.args[2], O2);
                        loadIntValue(2, i.args[1], O1);
                        o << "\tbl memset\n";
                        invalidateScalarForwarding();
                    }
                    break;
                case Op::MemCopy:
                    if (i.args.size() >= 3) {
                        int O2 = off(i.args[2]);
                        load(o, 0, O0);
                        load(o, 1, O1);
                        loadIntValue(2, i.args[2], O2);
                        o << "\tbl memcpy\n";
                        invalidateScalarForwarding();
                    } else if (i.args.size() >= 2 && i.imm > 0) {
                        load(o, 0, O0);
                        load(o, 1, O1);
                        movImm64(o, 2, i.imm);
                        o << "\tbl memcpy\n";
                        invalidateScalarForwarding();
                    }
                    break;
                case Op::GEP: {
                    load(o, 9, O0); // base addr (64-bit)
                    int32_t constIndex = 0;
                    bool hasConstIndex = false;
                    if (optimizeMode && i.args.size() == 2) {
                        auto indexConstIt = intConsts.find(i.args[1]);
                        if (indexConstIt != intConsts.end()) {
                            constIndex = indexConstIt->second;
                            hasConstIndex = true;
                        } else {
                            auto directIndexConstIt = directIntConsts.find(i.args[1]);
                            if (directIndexConstIt != directIntConsts.end()) {
                                constIndex = directIndexConstIt->second;
                                hasConstIndex = true;
                            }
                        }
                    }
                    int32_t byteOffset = 0;
                    bool constIndexCanScale = hasConstIndex &&
                                               constIndex <= std::numeric_limits<int32_t>::max() / 4 &&
                                               constIndex >= std::numeric_limits<int32_t>::min() / 4;
                    bool useMemoryImmediateOffset = false;
                    bool useAddressImmediateOffset = false;
                    if (constIndexCanScale) {
                        byteOffset = constIndex * 4;
                        useMemoryImmediateOffset = fitsUnsignedScaledImm12(byteOffset, 4);
                        useAddressImmediateOffset = fitsAddSubImm(byteOffset);
                    }
                    bool needsIndexReg = (fuseGepStore || fuseGepLoad)
                                             ? !useMemoryImmediateOffset
                                             : !useAddressImmediateOffset;
                    if (needsIndexReg) loadW(o, 10, O1); // index (32-bit)
                    if (fuseGepStore) {
                        auto valueConst = intConsts.find(fusedGepStoreValueReg);
                        if (valueConst != intConsts.end() && valueConst->second == 0) {
                            if (useMemoryImmediateOffset)
                                o << "\tstr wzr, [x9,#" << byteOffset << "]\n";
                            else
                                o << "\tstr wzr, [x9,w10,uxtw #2]\n";
                        } else {
                            loadIntValue(8, fusedGepStoreValueReg, fusedGepStoreValueOff);
                            if (useMemoryImmediateOffset)
                                o << "\tstr w8, [x9,#" << byteOffset << "]\n";
                            else
                                o << "\tstr w8, [x9,w10,uxtw #2]\n";
                        }
                        invalidateScalarForwarding();
                        ++idx;
                    } else if (fuseGepLoad) {
                        if (useMemoryImmediateOffset)
                            o << "\tldr w8, [x9,#" << byteOffset << "]\n";
                        else
                            o << "\tldr w8, [x9,w10,uxtw #2]\n";
                        storeW(o, 8, fusedGepLoadDestOff);
                        cacheVRegIntFromW8(fusedGepLoadDestOff);
                        ++idx;
                    } else {
                        if (useAddressImmediateOffset)
                            o << "\tadd x8, x9, #" << byteOffset << "\n";
                        else
                            o << "\tadd x8, x9, w10, uxtw #2\n";
                        store(o, 8, A);
                    }
                    break;
                }
                case Op::Alloca: {
                    frameAddr(o, 8, allocaOff[i.dest]);
                    store(o, 8, A);
                    auto pit = paramLoc.find(i.dest);
                    if (pit != paramLoc.end()) {
                        auto loc = pit->second;
                        if (!loc.onStack) {
                            if (loc.isFloat)
                                o << "\tstr s" << loc.index << ", [x8]\n";
                            else if (loc.type.isArray())
                                o << "\tstr x" << loc.index << ", [x8]\n";
                            else
                                o << "\tstr w" << loc.index << ", [x8]\n";
                        } else {
                            int stackArgOff = 16 + loc.index * 8;
                            if (loc.isFloat) {
                                o << "\tldr s16, [x29, #" << stackArgOff << "]\n";
                                o << "\tstr s16, [x8]\n";
                            } else if (loc.type.isArray()) {
                                o << "\tldr x16, [x29, #" << stackArgOff << "]\n";
                                o << "\tstr x16, [x8]\n";
                            } else {
                                o << "\tldr w16, [x29, #" << stackArgOff << "]\n";
                                o << "\tstr w16, [x8]\n";
                            }
                        }
                    }
                    break;
                }
                case Op::SIToFP: if (!consumeFusedLoadArg0Int) loadVRegW(8,O0); o << "\tscvtf s8,w8\n"; maybeStore1f(); break;
                case Op::FPToSI: if (!consumeFusedLoadArg0Float) loadVRegF(8,O0); o << "\tfcvtzs w8,s8\n"; maybeStore1(); break;
                default: break;
                }
            }
        }
        o << "." << f.name << "_exit:\n\tmov sp,x29\n\tldp x29,x30,[sp],#16\n\tret\n";
    }
    o << "\t.ident \"SysY2022 Compiler\"\n\t.section .note.GNU-stack,\"\",@progbits\n";
    return o.str();
}

} // namespace codegen
