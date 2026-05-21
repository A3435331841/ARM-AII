#include "LIR/PhiElim.h"
#include "MIR/MIR.h"
#include <unordered_map>
#include <vector>

namespace sycc { namespace lir {

using namespace sycc::mir;

void phiElim(LModule& m, Module& mm) {
    // Build reverse map: MIR BasicBlock* → LBlock*.
    std::unordered_map<BasicBlock*, LBlock*> bbToL;
    for (auto& lf : m.funcs)
        for (auto& lb : lf->blocks)
            bbToL[lb->srcBB] = lb.get();

    for (auto& lf : m.funcs) {
        if (!lf->srcF) continue;
        Function& f = *lf->srcF;

        // Collect phi copies needed: (pred LBlock, dst vreg, src vreg)
        struct PhiCopy { LBlock* predLB; LReg dst; LReg src; };
        std::vector<PhiCopy> allCopies;

        for (auto& bb : f.blocks()) {
            auto* lb = bbToL[bb.get()];
            if (!lb) continue;

            for (auto* i = bb->first(); i; i = i->next()) {
                auto* phi = dynamic_cast<PhiInst*>(i);
                if (!phi) break;

                auto phiIt = lf->valueReg.find(phi);
                if (phiIt == lf->valueReg.end()) continue;
                LReg dst = phiIt->second;

                for (unsigned k = 0; k < phi->numIncoming(); k++) {
                    Value* inV = phi->incomingValue(k);
                    BasicBlock* pb = phi->incomingBlock(k);
                    auto pIt = bbToL.find(pb);
                    if (pIt == bbToL.end()) continue;
                    LBlock* pLB = pIt->second;

                    // Get source register.
                    LReg src;
                    auto inIt = lf->valueReg.find(inV);
                    if (inIt != lf->valueReg.end()) {
                        src = inIt->second;
                    } else {
                        // Materialize constant in predecessor.
                        auto* ci = dynamic_cast<ConstInt*>(inV);
                        if (!ci) continue;
                        LRegClass cls = (dst.cls == LRegClass::GPR64 || dst.cls == LRegClass::GPR32)
                                            ? LRegClass::GPR32 : LRegClass::FPR32;
                        src = lf->makeVReg(cls);
                        lf->valueReg[inV] = src;

                        LInst li;
                        li.op = LOp::PSEUDO_COPY;
                        li.defs.push_back(src);
                        LOperand immOp;
                        immOp.kind = LOperand::Imm;
                        immOp.imm = ci->value();
                        li.uses.push_back(immOp);
                        // Insert before terminator.
                        size_t p = pLB->insts.size();
                        while (p > 0) {
                            auto op = pLB->insts[p - 1].op;
                            if (op == LOp::B || op == LOp::CBNZ || op == LOp::CBZ ||
                                op == LOp::BCOND || op == LOp::RET)
                                p--;
                            else
                                break;
                        }
                        pLB->insts.insert(pLB->insts.begin() + p, std::move(li));
                    }

                    allCopies.push_back({pLB, dst, src});
                }
            }
        }

        // Insert all copies at the end of predecessors (before terminators).
        for (auto& c : allCopies) {
            size_t pos = c.predLB->insts.size();
            while (pos > 0) {
                auto op = c.predLB->insts[pos - 1].op;
                if (op == LOp::B || op == LOp::CBNZ || op == LOp::CBZ ||
                    op == LOp::BCOND || op == LOp::RET)
                    pos--;
                else
                    break;
            }
            LInst copy;
            copy.op = LOp::PSEUDO_COPY;
            copy.defs = {c.dst};
            LOperand o;
            o.kind = LOperand::Reg;
            o.reg = c.src;
            copy.uses.push_back(o);
            c.predLB->insts.insert(c.predLB->insts.begin() + pos, std::move(copy));
        }
    }
}

} } // namespace sycc::lir
