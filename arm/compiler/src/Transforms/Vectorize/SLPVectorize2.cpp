#include "Transforms/Passes.h"
#include <unordered_set>
#include <vector>

namespace sycc { namespace mir {

namespace {

struct LanePattern {
    GEPInst* gA = nullptr;
    GEPInst* gB = nullptr;
    GEPInst* gC = nullptr;
    LoadInst* ldA = nullptr;
    LoadInst* ldB = nullptr;
    Instruction* op = nullptr;
    StoreInst* st = nullptr;
    Value* indexBase = nullptr;
    int offset = 0;
    Op opKind = Op::Add;
    std::vector<Instruction*> insts;
};

bool splitIndex(Value* idx, Value*& base, int& off) {
    if (auto* c = dynamic_cast<ConstInt*>(idx)) {
        base = nullptr;
        off = c->value();
        return true;
    }
    if (auto* add = dynamic_cast<Instruction*>(idx)) {
        if (add->op() == Op::Add && add->numOperands() == 2) {
            if (auto* c = dynamic_cast<ConstInt*>(add->operand(0))) {
                base = add->operand(1);
                off = c->value();
                return true;
            }
            if (auto* c = dynamic_cast<ConstInt*>(add->operand(1))) {
                base = add->operand(0);
                off = c->value();
                return true;
            }
        }
    }
    base = idx;
    off = 0;
    return true;
}

bool parseLane(StoreInst* st, LanePattern& out) {
    auto* gC = dynamic_cast<GEPInst*>(st->pointer());
    auto* op = dynamic_cast<Instruction*>(st->value());
    if (!gC || !op) return false;
    if (!(op->op() == Op::Add || op->op() == Op::Sub || op->op() == Op::Mul
          || op->op() == Op::FAdd || op->op() == Op::FMul)) return false;
    auto* ldA = dynamic_cast<LoadInst*>(op->operand(0));
    auto* ldB = dynamic_cast<LoadInst*>(op->operand(1));
    if (!ldA || !ldB) return false;
    auto* gA = dynamic_cast<GEPInst*>(ldA->pointer());
    auto* gB = dynamic_cast<GEPInst*>(ldB->pointer());
    if (!gA || !gB) return false;
    if (gA->numIndices() != 1 || gB->numIndices() != 1 || gC->numIndices() != 1) return false;
    if (ldA->users().size() != 1 || ldB->users().size() != 1 || op->users().size() != 1) return false;
    if (gA->users().size() != 1 || gB->users().size() != 1 || gC->users().size() != 1) return false;

    Value* base0 = nullptr;
    Value* base1 = nullptr;
    Value* base2 = nullptr;
    int off0 = 0;
    int off1 = 0;
    int off2 = 0;
    if (!splitIndex(gA->index(0), base0, off0)) return false;
    if (!splitIndex(gB->index(0), base1, off1)) return false;
    if (!splitIndex(gC->index(0), base2, off2)) return false;
    if (base0 != base1 || base0 != base2) return false;
    if (off0 != off1 || off0 != off2) return false;

    out.gA = gA;
    out.gB = gB;
    out.gC = gC;
    out.ldA = ldA;
    out.ldB = ldB;
    out.op = op;
    out.st = st;
    out.indexBase = base0;
    out.offset = off0;
    out.opKind = op->op();
    out.insts = {gA, ldA, gB, ldB, op, gC, st};
    return true;
}

} // namespace

class SLPVectorize2 : public FunctionPassBase {
public:
    const char* name() const override { return "SLPVectorize"; }
    PreservedAnalyses runOnFunction(Function& f, AnalysisManager&) override {
        if (getenv("SYCC_DISABLE_VECTOR")) return PreservedAnalyses::all();
        bool any = false;
        for (auto& bb : f.blocks()) {
            if (tryBlock(f, *bb)) any = true;
        }
        return any ? PreservedAnalyses::none() : PreservedAnalyses::all();
    }
private:
    bool tryBlock(Function& f, BasicBlock& bb) {
        std::vector<StoreInst*> stores;
        for (auto* i = bb.first(); i; i = i->next()) {
            if (auto* st = dynamic_cast<StoreInst*>(i)) stores.push_back(st);
        }
        for (size_t i = 0; i + 3 < stores.size(); i++) {
            LanePattern lanes[4];
            bool ok = true;
            for (int k = 0; k < 4; k++) {
                if (!parseLane(stores[i + k], lanes[k])) { ok = false; break; }
            }
            if (!ok) continue;
            if (lanes[0].opKind != lanes[1].opKind || lanes[0].opKind != lanes[2].opKind
                || lanes[0].opKind != lanes[3].opKind) continue;
            if (lanes[0].gA->base() != lanes[1].gA->base() || lanes[0].gA->base() != lanes[2].gA->base()
                || lanes[0].gA->base() != lanes[3].gA->base()) continue;
            if (lanes[0].gB->base() != lanes[1].gB->base() || lanes[0].gB->base() != lanes[2].gB->base()
                || lanes[0].gB->base() != lanes[3].gB->base()) continue;
            if (lanes[0].gC->base() != lanes[1].gC->base() || lanes[0].gC->base() != lanes[2].gC->base()
                || lanes[0].gC->base() != lanes[3].gC->base()) continue;
            if (lanes[1].offset != lanes[0].offset + 1 || lanes[2].offset != lanes[0].offset + 2
                || lanes[3].offset != lanes[0].offset + 3) continue;

            Op vop = Op::VAdd;
            switch (lanes[0].opKind) {
                case Op::Add: vop = Op::VAdd; break;
                case Op::Sub: vop = Op::VSub; break;
                case Op::Mul: vop = Op::VMul; break;
                case Op::FAdd: vop = Op::VFAdd; break;
                case Op::FMul: vop = Op::VFMul; break;
                default: continue;
            }

            auto* vlA = new GenericInst(Op::VLoad, lanes[0].ldA->type(), lanes[0].gA);
            auto* vlB = new GenericInst(Op::VLoad, lanes[0].ldB->type(), lanes[0].gB);
            auto* vopInst = new GenericInst(vop, lanes[0].op->type(), vlA, vlB);
            auto* vst = new GenericInst(Op::VStore, Type::getVoid(), vopInst);
            vst->appendOperand(lanes[0].gC);
            f.trackInst(vlA);
            f.trackInst(vlB);
            f.trackInst(vopInst);
            f.trackInst(vst);
            bb.insertBefore(lanes[0].st, vlA);
            bb.insertBefore(lanes[0].st, vlB);
            bb.insertBefore(lanes[0].st, vopInst);
            bb.insertBefore(lanes[0].st, vst);

            std::unordered_set<Instruction*> erase;
            for (int k = 0; k < 4; k++) {
                erase.insert(lanes[k].ldA);
                erase.insert(lanes[k].ldB);
                erase.insert(lanes[k].op);
                erase.insert(lanes[k].st);
                if (k != 0) {
                    erase.insert(lanes[k].gA);
                    erase.insert(lanes[k].gB);
                    erase.insert(lanes[k].gC);
                }
            }
            for (auto* inst : erase) {
                if (inst->parent()) inst->parent()->removeInst(inst);
            }
            return true;
        }
        return false;
    }
};
FunctionPassBase* createSLPVectorize2() { return new SLPVectorize2(); }

} }
