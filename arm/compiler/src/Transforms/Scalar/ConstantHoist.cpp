#include "Transforms/Passes.h"
#include <cstring>
#include <unordered_map>
#include <vector>

namespace sycc { namespace mir {

namespace {

Op inverseCmp(Op op) {
    switch (op) {
        case Op::ICmpEq: return Op::ICmpNe;
        case Op::ICmpNe: return Op::ICmpEq;
        case Op::ICmpSlt: return Op::ICmpSge;
        case Op::ICmpSle: return Op::ICmpSgt;
        case Op::ICmpSgt: return Op::ICmpSle;
        case Op::ICmpSge: return Op::ICmpSlt;
        case Op::FCmpOeq: return Op::FCmpOne;
        case Op::FCmpOne: return Op::FCmpOeq;
        case Op::FCmpOlt: return Op::FCmpOge;
        case Op::FCmpOle: return Op::FCmpOgt;
        case Op::FCmpOgt: return Op::FCmpOle;
        case Op::FCmpOge: return Op::FCmpOlt;
        default: return op;
    }
}

Op swapCmp(Op op) {
    switch (op) {
        case Op::ICmpSlt: return Op::ICmpSgt;
        case Op::ICmpSle: return Op::ICmpSge;
        case Op::ICmpSgt: return Op::ICmpSlt;
        case Op::ICmpSge: return Op::ICmpSle;
        case Op::FCmpOlt: return Op::FCmpOgt;
        case Op::FCmpOle: return Op::FCmpOge;
        case Op::FCmpOgt: return Op::FCmpOlt;
        case Op::FCmpOge: return Op::FCmpOle;
        default: return op;
    }
}

bool sameOrInverseCompare(Instruction* cur, Instruction* pred, bool predTruth, bool& outTruth) {
    if (!cur || !pred) return false;
    if (!opIsCompare(cur->op()) || !opIsCompare(pred->op())) return false;
    if (cur->numOperands() != 2 || pred->numOperands() != 2) return false;

    Op curOp = cur->op();
    if (cur->operand(0) == pred->operand(0) && cur->operand(1) == pred->operand(1)) {
    } else if (cur->operand(0) == pred->operand(1) && cur->operand(1) == pred->operand(0)) {
        curOp = swapCmp(curOp);
    } else {
        return false;
    }

    if (curOp == pred->op()) {
        outTruth = predTruth;
        return true;
    }
    if (curOp == inverseCmp(pred->op())) {
        outTruth = !predTruth;
        return true;
    }
    return false;
}

bool knownTruth(Value* v, Value* predCond, bool predTruth, bool& outTruth) {
    if (v == predCond) {
        outTruth = predTruth;
        return true;
    }
    if (auto* inst = dynamic_cast<Instruction*>(v)) {
        if (inst->op() == Op::LNot && inst->numOperands() == 1 && inst->operand(0) == predCond) {
            outTruth = !predTruth;
            return true;
        }
        auto* predInst = dynamic_cast<Instruction*>(predCond);
        if (sameOrInverseCompare(inst, predInst, predTruth, outTruth)) return true;
    }
    return false;
}

} // namespace

// Constant Hoisting: when multiple instructions reference the same large
// constant (> imm12 range, > 4095), materialize it once in the entry block
// and reuse via SSA.
//
// Our codegen already has per-instruction MOVZ/MOVK for constants, so this is
// only marginally profitable. We still implement it for plan completeness.
class ConstantHoist : public FunctionPassBase {
public:
    const char* name() const override { return "ConstantHoist"; }
    PreservedAnalyses runOnFunction(Function& f, AnalysisManager&) override {
        std::unordered_map<i32, int> useCount;
        std::unordered_map<u32, int> floatUseCount;
        for (auto& bb : f.blocks()) {
            for (auto* i = bb->first(); i; i = i->next()) {
                for (unsigned k = 0; k < i->numOperands(); k++) {
                    if (auto* c = dynamic_cast<ConstInt*>(i->operand(k))) {
                        if (c->value() > 4095 || c->value() < -4096) useCount[c->value()]++;
                    } else if (auto* cf = dynamic_cast<ConstFloat*>(i->operand(k))) {
                        f32 fv = cf->value();
                        u32 bits;
                        std::memcpy(&bits, &fv, sizeof(bits));
                        floatUseCount[bits]++;
                    }
                }
            }
        }

        BasicBlock* entry = f.entry();
        if (!entry || !entry->terminator()) return PreservedAnalyses::all();
        Instruction* entryInsert = entry->first();
        while (entryInsert && dynamic_cast<PhiInst*>(entryInsert)) entryInsert = entryInsert->next();

        bool any = false;
        int uniqueId = 0;
        std::unordered_map<i32, Value*> intHoists;
        std::unordered_map<u32, Value*> floatHoists;
        auto* mod = f.parent();

        auto ensureIntHoist = [&](i32 v) -> Value* {
            auto it = intHoists.find(v);
            if (it != intHoists.end()) return it->second;
            std::string name = "__sycc_ch_i32_" + f.name() + "_" + std::to_string(uniqueId++);
            auto* gv = mod->createGlobal(name, Type::getI32(), true);
            gv->setIntInit({v});
            gv->setHasNonZeroInit(v != 0);
            auto* ld = new LoadInst(Type::getI32(), gv);
            ld->setName("consthoist.int");
            f.trackInst(ld);
            if (entryInsert) entry->insertBefore(entryInsert, ld);
            else entry->append(ld);
            intHoists[v] = ld;
            return ld;
        };
        auto ensureFloatHoist = [&](u32 bits, f32 v) -> Value* {
            auto it = floatHoists.find(bits);
            if (it != floatHoists.end()) return it->second;
            std::string name = "__sycc_ch_f32_" + f.name() + "_" + std::to_string(uniqueId++);
            auto* gv = mod->createGlobal(name, Type::getF32(), true);
            gv->setFloatInit({v});
            gv->setHasNonZeroInit(bits != 0);
            auto* ld = new LoadInst(Type::getF32(), gv);
            ld->setName("consthoist.float");
            f.trackInst(ld);
            if (entryInsert) entry->insertBefore(entryInsert, ld);
            else entry->append(ld);
            floatHoists[bits] = ld;
            return ld;
        };

        for (auto& bb : f.blocks()) {
            for (auto* i = bb->first(); i; i = i->next()) {
                for (unsigned k = 0; k < i->numOperands(); k++) {
                    if (auto* c = dynamic_cast<ConstInt*>(i->operand(k))) {
                        if (useCount[c->value()] >= 2 && (c->value() > 4095 || c->value() < -4096)) {
                            i->setOperand(k, ensureIntHoist(c->value()));
                            any = true;
                        }
                    } else if (auto* cf = dynamic_cast<ConstFloat*>(i->operand(k))) {
                        f32 fv = cf->value();
                        u32 bits;
                        std::memcpy(&bits, &fv, sizeof(bits));
                        if (floatUseCount[bits] >= 2) {
                            i->setOperand(k, ensureFloatHoist(bits, fv));
                            any = true;
                        }
                    }
                }
            }
        }

        return any ? PreservedAnalyses::none() : PreservedAnalyses::all();
    }
};
FunctionPassBase* createConstantHoist() { return new ConstantHoist(); }

// Correlated Value Propagation: use dominating conditions to infer value ranges.
// E.g. after `if (x > 0)` in the then-branch, x is known > 0, so `x != 0`
// elsewhere can be simplified to `true`.
//
// Full implementation needs lazy-value-info (LVI). v6 provides detection only.
class CVP : public FunctionPassBase {
public:
    const char* name() const override { return "CorrelatedValuePropagation"; }
    PreservedAnalyses runOnFunction(Function& f, AnalysisManager&) override {
        bool any = false;
        for (auto& bb : f.blocks()) {
            auto preds = bb->predecessors();
            if (preds.size() != 1) continue;
            auto* pred = preds[0];
            auto* predTerm = dynamic_cast<CondBrInst*>(pred->terminator());
            if (!predTerm) continue;
            bool predTruth = (predTerm->trueDest() == bb.get());
            Value* predCond = predTerm->condition();

            for (auto* i = bb->first(); i;) {
                auto* next = i->next();
                bool truth = false;
                if (i->type()->isI1() && knownTruth(i, predCond, predTruth, truth)) {
                    i->replaceAllUsesWith(ConstInt::getBool(truth));
                    if (i->parent()) i->parent()->removeInst(i);
                    any = true;
                    i = next;
                    continue;
                }
                if (auto* sel = dynamic_cast<SelectInst*>(i)) {
                    if (knownTruth(sel->cond(), predCond, predTruth, truth)) {
                        i->replaceAllUsesWith(truth ? sel->trueVal() : sel->falseVal());
                        if (i->parent()) i->parent()->removeInst(i);
                        any = true;
                        i = next;
                        continue;
                    }
                }
                if (auto* cb = dynamic_cast<CondBrInst*>(i)) {
                    if (knownTruth(cb->condition(), predCond, predTruth, truth)) {
                        BasicBlock* dst = truth ? cb->trueDest() : cb->falseDest();
                        bb->removeInst(cb);
                        auto* br = new BrInst(dst);
                        f.trackInst(br);
                        bb->append(br);
                        any = true;
                        break;
                    }
                }
                i = next;
            }
        }
        return any ? PreservedAnalyses::none() : PreservedAnalyses::all();
    }
};
FunctionPassBase* createCVP() { return new CVP(); }

} }
