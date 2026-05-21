#include "Transforms/Passes.h"
#include "Analysis/DomTree.h"
#include <unordered_map>
#include <vector>
#include <cstdint>

namespace sycc { namespace mir {

class GVN : public FunctionPassBase {
public:
    const char* name() const override { return "GVN"; }
    PreservedAnalyses runOnFunction(Function& f, AnalysisManager& am) override {
        auto* dt = am.getFunctionResult<DomTreeAnalysis>(f);
        if (!dt) return PreservedAnalyses::all();
        std::unordered_map<u64, std::vector<Instruction*>> tbl;
        bool changed = visit(f, f.entry(), *dt, tbl);
        return changed ? PreservedAnalyses::none() : PreservedAnalyses::all();
    }
private:
    static bool isHashable(Op o) { return opIsPureArith(o) || opIsCompare(o) || o == Op::GEP; }
    static bool isCommutative(Op o) {
        switch (o) {
            case Op::Add: case Op::Mul: case Op::FAdd: case Op::FMul:
            case Op::And: case Op::Or: case Op::Xor:
            case Op::ICmpEq: case Op::ICmpNe: case Op::FCmpOeq: case Op::FCmpOne:
                return true;
            default: return false;
        }
    }
    static u64 mix(u64 a, u64 b) { a ^= b + 0x9e3779b97f4a7c15ull + (a<<6) + (a>>2); return a; }
    static u64 keyOf(Instruction* i) {
        u64 h = (u64)i->op();
        if (isCommutative(i->op()) && i->numOperands() == 2) {
            u64 a = (u64)i->operand(0), b = (u64)i->operand(1);
            if (a > b) std::swap(a, b);
            h = mix(h, a); h = mix(h, b);
        } else {
            for (unsigned k = 0; k < i->numOperands(); k++) h = mix(h, (u64)i->operand(k));
        }
        return h;
    }
    static bool sameInst(Instruction* a, Instruction* b) {
        if (a->op() != b->op() || a->numOperands() != b->numOperands() || a->type() != b->type())
            return false;
        if (isCommutative(a->op()) && a->numOperands() == 2) {
            return (a->operand(0) == b->operand(0) && a->operand(1) == b->operand(1))
                || (a->operand(0) == b->operand(1) && a->operand(1) == b->operand(0));
        }
        for (unsigned k = 0; k < a->numOperands(); k++)
            if (a->operand(k) != b->operand(k)) return false;
        return true;
    }
    bool visit(Function& f, BasicBlock* bb, DomTreeResult& dt,
               std::unordered_map<u64, std::vector<Instruction*>>& tbl) {
        if (!bb) return false;
        bool changed = false;
        std::vector<std::pair<u64, Instruction*>> roll;
        for (auto* i = bb->first(); i;) {
            auto* next = i->next();
            if (isHashable(i->op())) {
                u64 k = keyOf(i);
                auto it = tbl.find(k);
                if (it != tbl.end()) {
                    Instruction* match = nullptr;
                    for (auto* cand : it->second) {
                        if (cand->parent() && dt.dominates(cand->parent(), bb) && sameInst(cand, i)) {
                            match = cand; break;
                        }
                    }
                    if (match) {
                        i->replaceAllUsesWith(match);
                        if (i->parent()) i->parent()->removeInst(i);
                        changed = true;
                        i = next; continue;
                    }
                }
                tbl[k].push_back(i);
                roll.emplace_back(k, i);
            }
            i = next;
        }
        auto cit = dt.children.find(bb);
        if (cit != dt.children.end()) for (auto* c : cit->second) if (visit(f, c, dt, tbl)) changed = true;
        for (auto it = roll.rbegin(); it != roll.rend(); ++it) {
            auto& vec = tbl[it->first];
            for (auto jt = vec.rbegin(); jt != vec.rend(); ++jt) {
                if (*jt == it->second) { vec.erase(std::next(jt).base()); break; }
            }
        }
        return changed;
    }
};
FunctionPassBase* createGVN() { return new GVN(); }

} }
