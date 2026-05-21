#include "Transforms/Passes.h"
#include <unordered_map>
#include <unordered_set>
#include <queue>

namespace sycc { namespace mir {

// Sparse Conditional Constant Propagation (Wegman & Zadeck).
//
// Lattice per SSA value:
//   Undef < Const(c) < Bottom (NotConst)
// Fixpoint iteration using two worklists: CFG-edge worklist for reachability,
// SSA-value worklist for lattice value updates.
class SCCP2 : public FunctionPassBase {
public:
    const char* name() const override { return "SCCP"; }
    PreservedAnalyses runOnFunction(Function& f, AnalysisManager&) override {
        if (!f.entry()) return PreservedAnalyses::all();
        // Value lattice
        enum class LK : u8 { Undef, Const, Bottom };
        struct LV { LK k = LK::Undef; i32 i = 0; f32 ff = 0.0f; bool isFloat = false; };
        std::unordered_map<Value*, LV> lv;
        // Reachability
        std::unordered_set<BasicBlock*> blockReach;
        std::unordered_set<u64> edgeReach;  // (pred ptr ^ succ ptr)
        auto edgeKey = [](BasicBlock* a, BasicBlock* b) {
            return (u64)(uintptr_t)a ^ ((u64)(uintptr_t)b << 1);
        };
        std::queue<std::pair<BasicBlock*, BasicBlock*>> cfgWL;
        std::queue<Value*> ssaWL;

        auto getLV = [&](Value* v) -> LV& { return lv[v]; };
        auto meetConst = [](LV a, LV b) {
            LV r;
            if (a.k == LK::Undef) return b;
            if (b.k == LK::Undef) return a;
            if (a.k == LK::Bottom || b.k == LK::Bottom) { r.k = LK::Bottom; return r; }
            // Both Const
            if (a.isFloat != b.isFloat) { r.k = LK::Bottom; return r; }
            if (a.isFloat) {
                if (a.ff != b.ff) { r.k = LK::Bottom; return r; }
                r.k = LK::Const; r.isFloat = true; r.ff = a.ff;
            } else {
                if (a.i != b.i) { r.k = LK::Bottom; return r; }
                r.k = LK::Const; r.i = a.i;
            }
            return r;
        };
        auto fromConst = [](Value* v) {
            LV r;
            if (auto* c = dynamic_cast<ConstInt*>(v)) { r.k = LK::Const; r.i = c->value(); }
            else if (auto* c = dynamic_cast<ConstFloat*>(v)) { r.k = LK::Const; r.isFloat = true; r.ff = c->value(); }
            else r.k = LK::Bottom;
            return r;
        };
        auto setLV = [&](Value* v, LV nv) {
            LV cur = getLV(v);
            // Monotone: only move Undef -> Const -> Bottom
            LV merged = cur;
            if (cur.k == LK::Undef) merged = nv;
            else if (cur.k == LK::Const && nv.k == LK::Bottom) merged = nv;
            else if (cur.k == LK::Const && nv.k == LK::Const) {
                if (cur.isFloat != nv.isFloat) merged = {LK::Bottom, 0, 0.0f, false};
                else if (cur.isFloat ? (cur.ff != nv.ff) : (cur.i != nv.i)) merged = {LK::Bottom, 0, 0.0f, false};
            }
            if (merged.k != cur.k || (merged.k == LK::Const &&
                    ((merged.isFloat ? merged.ff != cur.ff : merged.i != cur.i)))) {
                lv[v] = merged;
                ssaWL.push(v);
            }
        };

        // Visit one instruction, updating the lattice for its result.
        auto visitInst = [&](Instruction* i) {
            auto L = fromConst(i);  // default: treat constants as self
            if (!i->hasResult()) return;
            switch (i->op()) {
                case Op::Phi: {
                    auto* phi = static_cast<PhiInst*>(i);
                    LV acc; acc.k = LK::Undef;
                    for (unsigned k = 0; k < phi->numIncoming(); k++) {
                        BasicBlock* pred = phi->incomingBlock(k);
                        if (!edgeReach.count(edgeKey(pred, phi->parent()))) continue;
                        Value* v = phi->incomingValue(k);
                        LV pv = dynamic_cast<ConstInt*>(v) || dynamic_cast<ConstFloat*>(v)
                                ? fromConst(v) : getLV(v);
                        acc = meetConst(acc, pv);
                        if (acc.k == LK::Bottom) break;
                    }
                    setLV(i, acc);
                    return;
                }
                case Op::Add: case Op::Sub: case Op::Mul:
                case Op::FAdd: case Op::FSub: case Op::FMul: {
                    LV a = dynamic_cast<ConstInt*>(i->operand(0)) || dynamic_cast<ConstFloat*>(i->operand(0))
                           ? fromConst(i->operand(0)) : getLV(i->operand(0));
                    LV b = dynamic_cast<ConstInt*>(i->operand(1)) || dynamic_cast<ConstFloat*>(i->operand(1))
                           ? fromConst(i->operand(1)) : getLV(i->operand(1));
                    if (a.k == LK::Const && b.k == LK::Const && a.isFloat == b.isFloat) {
                        LV r; r.k = LK::Const; r.isFloat = a.isFloat;
                        if (a.isFloat) {
                            switch (i->op()) {
                                case Op::FAdd: r.ff = a.ff + b.ff; break;
                                case Op::FSub: r.ff = a.ff - b.ff; break;
                                case Op::FMul: r.ff = a.ff * b.ff; break;
                                default: r.k = LK::Bottom; break;
                            }
                        } else {
                            switch (i->op()) {
                                case Op::Add: r.i = a.i + b.i; break;
                                case Op::Sub: r.i = a.i - b.i; break;
                                case Op::Mul: r.i = (i32)((i64)a.i * b.i); break;
                                default: r.k = LK::Bottom; break;
                            }
                        }
                        setLV(i, r);
                    } else if (a.k == LK::Bottom || b.k == LK::Bottom) {
                        setLV(i, {LK::Bottom, 0, 0.0f, false});
                    }
                    return;
                }
                default:
                    // Conservative: any other op → Bottom.
                    setLV(i, {LK::Bottom, 0, 0.0f, false});
                    return;
            }
        };

        auto visitBlock = [&](BasicBlock* bb) {
            for (auto* i = bb->first(); i; i = i->next()) visitInst(i);
        };

        // Seed: entry reachable; each arg → Bottom (unknown runtime value).
        blockReach.insert(f.entry());
        cfgWL.push({nullptr, f.entry()});
        edgeReach.insert(edgeKey(nullptr, f.entry()));
        for (auto& a : f.args()) lv[a.get()].k = LK::Bottom;

        // Fixpoint.
        while (!cfgWL.empty() || !ssaWL.empty()) {
            while (!cfgWL.empty()) {
                auto [p, b] = cfgWL.front(); cfgWL.pop();
                visitBlock(b);
                // Propagate via terminator:
                auto* t = b->terminator();
                if (!t) continue;
                if (t->op() == Op::Br) {
                    auto* br = static_cast<BrInst*>(t);
                    auto k = edgeKey(b, br->dest());
                    if (edgeReach.insert(k).second) {
                        if (blockReach.insert(br->dest()).second) cfgWL.push({b, br->dest()});
                        else { /* re-visit phis */ for (auto* i = br->dest()->first(); i; i = i->next()) visitInst(i); }
                    }
                } else if (t->op() == Op::CondBr) {
                    auto* cb = static_cast<CondBrInst*>(t);
                    LV cv = getLV(cb->condition());
                    bool tTaken = true, fTaken = true;
                    if (cv.k == LK::Const) { tTaken = cv.i != 0; fTaken = !tTaken; }
                    if (tTaken) {
                        auto k = edgeKey(b, cb->trueDest());
                        if (edgeReach.insert(k).second) {
                            if (blockReach.insert(cb->trueDest()).second) cfgWL.push({b, cb->trueDest()});
                            else for (auto* i = cb->trueDest()->first(); i; i = i->next()) visitInst(i);
                        }
                    }
                    if (fTaken) {
                        auto k = edgeKey(b, cb->falseDest());
                        if (edgeReach.insert(k).second) {
                            if (blockReach.insert(cb->falseDest()).second) cfgWL.push({b, cb->falseDest()});
                            else for (auto* i = cb->falseDest()->first(); i; i = i->next()) visitInst(i);
                        }
                    }
                }
            }
            while (!ssaWL.empty()) {
                Value* v = ssaWL.front(); ssaWL.pop();
                // Visit all users that are instructions.
                for (auto* u : v->users()) {
                    auto* inst = dynamic_cast<Instruction*>(u);
                    if (!inst || !inst->parent()) continue;
                    if (!blockReach.count(inst->parent())) continue;
                    visitInst(inst);
                }
            }
        }

        // Apply: for each value with lattice == Const, replace uses with constant.
        bool changed = false;
        for (auto& [v, l] : lv) {
            if (l.k != LK::Const) continue;
            auto* inst = dynamic_cast<Instruction*>(v);
            if (!inst) continue;
            if (inst->op() == Op::Phi) continue;  // skip phis to avoid disturbing CFG
            if (!inst->hasResult()) continue;
            Value* c = l.isFloat ? (Value*)ConstFloat::get(l.ff) : (Value*)ConstInt::get(l.i);
            inst->replaceAllUsesWith(c);
            if (inst->parent() && !opHasSideEffect(inst->op())) {
                inst->parent()->removeInst(inst);
            }
            changed = true;
        }
        return changed ? PreservedAnalyses::none() : PreservedAnalyses::all();
    }
};
FunctionPassBase* createSCCP2() { return new SCCP2(); }

} }
