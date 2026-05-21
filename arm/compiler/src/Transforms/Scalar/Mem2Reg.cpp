#include "Transforms/Passes.h"
#include "Analysis/DomTree.h"
#include <unordered_map>
#include <unordered_set>
#include <functional>
#include <algorithm>

namespace sycc { namespace mir {

class Mem2Reg : public FunctionPassBase {
public:
    const char* name() const override { return "Mem2Reg"; }
    PreservedAnalyses runOnFunction(Function& f, AnalysisManager& am) override {
        std::vector<AllocaInst*> promos;
        if (!f.entry()) return PreservedAnalyses::all();
        for (auto* i = f.entry()->first(); i; i = i->next()) {
            auto* a = dynamic_cast<AllocaInst*>(i);
            if (!a) continue;
            if (isPromotable(a)) promos.push_back(a);
        }
        if (promos.empty()) return PreservedAnalyses::all();
        auto* dt = am.getFunctionResult<DomTreeAnalysis>(f);
        if (!dt) return PreservedAnalyses::all();
        using PhiMap = std::unordered_map<BasicBlock*, std::unordered_map<AllocaInst*, PhiInst*>>;
        PhiMap phiMap;
        for (auto* a : promos) {
            std::unordered_set<BasicBlock*> defBBs;
            for (auto* u : a->users()) {
                auto* inst = dynamic_cast<Instruction*>(u);
                if (inst && inst->op() == Op::Store && inst->parent())
                    defBBs.insert(inst->parent());
            }
            std::vector<BasicBlock*> wl(defBBs.begin(), defBBs.end());
            std::unordered_set<BasicBlock*> hasPhi;
            std::unordered_set<BasicBlock*> onW(defBBs.begin(), defBBs.end());
            while (!wl.empty()) {
                auto* x = wl.back(); wl.pop_back();
                auto it = dt->df.find(x);
                if (it == dt->df.end()) continue;
                for (auto* y : it->second) {
                    if (hasPhi.count(y)) continue;
                    auto* phi = new PhiInst(a->allocatedType());
                    f.trackInst(phi);
                    y->insertBefore(y->first(), phi);
                    phiMap[y][a] = phi;
                    hasPhi.insert(y);
                    if (!defBBs.count(y) && !onW.count(y)) { wl.push_back(y); onW.insert(y); }
                }
            }
        }
        std::unordered_map<AllocaInst*, std::vector<Value*>> stacks;
        for (auto* a : promos) stacks[a];
        auto undefFor = [](AllocaInst* a) -> Value* { return UndefValue::get(a->allocatedType()); };
        std::function<void(BasicBlock*)> rename = [&](BasicBlock* bb) {
            std::unordered_map<AllocaInst*, int> pushed;
            auto it = phiMap.find(bb);
            if (it != phiMap.end()) {
                for (auto [a, phi] : it->second) { stacks[a].push_back(phi); pushed[a]++; }
            }
            for (auto* i = bb->first(); i;) {
                auto* next = i->next();
                if (auto* ld = dynamic_cast<LoadInst*>(i)) {
                    if (auto* a = dynamic_cast<AllocaInst*>(ld->pointer())) {
                        if (std::find(promos.begin(), promos.end(), a) != promos.end()) {
                            Value* cur = stacks[a].empty() ? undefFor(a) : stacks[a].back();
                            ld->replaceAllUsesWith(cur);
                        }
                    }
                } else if (auto* st = dynamic_cast<StoreInst*>(i)) {
                    if (auto* a = dynamic_cast<AllocaInst*>(st->pointer())) {
                        if (std::find(promos.begin(), promos.end(), a) != promos.end()) {
                            stacks[a].push_back(st->value());
                            pushed[a]++;
                        }
                    }
                }
                i = next;
            }
            for (auto* succ : bb->successors()) {
                auto sit = phiMap.find(succ);
                if (sit == phiMap.end()) continue;
                for (auto [a, phi] : sit->second) {
                    Value* cur = stacks[a].empty() ? undefFor(a) : stacks[a].back();
                    phi->addIncoming(cur, bb);
                }
            }
            auto cit = dt->children.find(bb);
            if (cit != dt->children.end()) for (auto* c : cit->second) rename(c);
            for (auto [a, n] : pushed) for (int k = 0; k < n; k++) stacks[a].pop_back();
        };
        rename(f.entry());
        // Remove promoted loads/stores/allocas.
        for (auto& bb : f.blocks()) {
            auto* it = bb->first();
            while (it) {
                auto* next = it->next();
                if (auto* ld = dynamic_cast<LoadInst*>(it)) {
                    if (auto* a = dynamic_cast<AllocaInst*>(ld->pointer()))
                        if (std::find(promos.begin(), promos.end(), a) != promos.end())
                            bb->removeInst(ld);
                } else if (auto* st = dynamic_cast<StoreInst*>(it)) {
                    if (auto* a = dynamic_cast<AllocaInst*>(st->pointer()))
                        if (std::find(promos.begin(), promos.end(), a) != promos.end())
                            bb->removeInst(st);
                }
                it = next;
            }
        }
        for (auto& bb : f.blocks()) {
            auto* it = bb->first();
            while (it) {
                auto* next = it->next();
                if (auto* a = dynamic_cast<AllocaInst*>(it)) {
                    if (std::find(promos.begin(), promos.end(), a) != promos.end()) bb->removeInst(a);
                }
                it = next;
            }
        }
        return PreservedAnalyses::none();
    }
private:
    static bool isPromotable(AllocaInst* a) {
        Type* t = a->allocatedType();
        if (!t->isInt() && !t->isFloat() && !t->isPtr()) return false;
        for (auto* u : a->users()) {
            auto* i = dynamic_cast<Instruction*>(u);
            if (!i) return false;
            if (i->op() == Op::Load) continue;
            if (i->op() == Op::Store) {
                auto* st = static_cast<StoreInst*>(i);
                if (st->value() == a) return false;
                continue;
            }
            return false;
        }
        return true;
    }
};
FunctionPassBase* createMem2Reg() { return new Mem2Reg(); }

} }
