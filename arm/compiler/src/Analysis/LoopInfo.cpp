#include "Analysis/LoopInfo.h"
#include "Analysis/DomTree.h"
#include "PassManager/AnalysisManager.h"
#include <queue>
#include <algorithm>

namespace sycc { namespace mir {

LoopInfoResult LoopInfoAnalysis::runImpl(Function& f, AnalysisManager& am) {
    LoopInfoResult R;
    auto* dt = am.getFunctionResult<DomTreeAnalysis>(f);
    if (!dt) return R;

    // Detect natural loops via back-edges.
    std::unordered_map<BasicBlock*, Loop*> hdr2loop;
    for (auto& bb : f.blocks()) {
        for (auto* s : bb->successors()) {
            if (dt->dominates(s, bb.get())) {
                Loop* L = hdr2loop[s];
                if (!L) {
                    auto up = std::make_unique<Loop>();
                    up->header = s;
                    up->blocks.insert(s);
                    L = up.get();
                    R.loops.push_back(std::move(up));
                    hdr2loop[s] = L;
                }
                L->latches.push_back(bb.get());
                // BFS predecessors up to header.
                std::queue<BasicBlock*> q; q.push(bb.get());
                while (!q.empty()) {
                    auto* x = q.front(); q.pop();
                    if (!L->blocks.insert(x).second) continue;
                    if (x == s) continue;
                    for (auto* p : x->predecessors()) q.push(p);
                }
            }
        }
    }
    R.headerToLoop = hdr2loop;

    // Establish parent/child via block-set containment.
    // Deepest loop for each BB:
    for (auto& up : R.loops) {
        Loop* L = up.get();
        for (auto* b : L->blocks) {
            Loop* cur = R.blockToLoop[b];
            if (!cur || cur->blocks.size() > L->blocks.size()) R.blockToLoop[b] = L;
        }
    }
    // Parent = smallest loop strictly containing L.
    for (auto& up : R.loops) {
        Loop* L = up.get();
        Loop* best = nullptr;
        for (auto& up2 : R.loops) {
            Loop* O = up2.get();
            if (O == L) continue;
            if (O->blocks.size() <= L->blocks.size()) continue;
            bool contains = true;
            for (auto* b : L->blocks) if (!O->blocks.count(b)) { contains = false; break; }
            if (!contains) continue;
            if (!best || O->blocks.size() < best->blocks.size()) best = O;
        }
        L->parent = best;
        if (best) best->children.push_back(L);
        else R.topLevel.push_back(L);
    }
    // Compute depth.
    std::function<void(Loop*, int)> setDepth = [&](Loop* L, int d) {
        L->depth = d;
        for (auto* c : L->children) setDepth(c, d + 1);
    };
    for (auto* L : R.topLevel) setDepth(L, 0);

    // Preorder (outer-first).
    std::function<void(Loop*)> pre = [&](Loop* L) {
        R.preorder.push_back(L);
        for (auto* c : L->children) pre(c);
    };
    for (auto* L : R.topLevel) pre(L);

    // Preheaders and exits.
    for (auto& up : R.loops) {
        Loop* L = up.get();
        std::vector<BasicBlock*> outside;
        for (auto* p : L->header->predecessors()) {
            if (!L->blocks.count(p)) outside.push_back(p);
        }
        if (outside.size() == 1) {
            auto succs = outside[0]->successors();
            if (succs.size() == 1 && succs[0] == L->header) {
                L->preheader = outside[0];
            }
        }
        for (auto* b : L->blocks) {
            for (auto* s : b->successors()) {
                if (!L->blocks.count(s)) {
                    if (std::find(L->exits.begin(), L->exits.end(), s) == L->exits.end())
                        L->exits.push_back(s);
                }
            }
        }

        // Detect induction variables in header.
        for (auto* i = L->header->first(); i; i = i->next()) {
            auto* phi = dynamic_cast<PhiInst*>(i);
            if (!phi || phi->numIncoming() != 2) break;
            Value* initV = nullptr;
            Value* backV = nullptr;
            BasicBlock* preheaderBB = nullptr;
            for (unsigned k = 0; k < phi->numIncoming(); k++) {
                auto* incB = phi->incomingBlock(k);
                if (L->blocks.count(incB)) backV = phi->incomingValue(k);
                else { initV = phi->incomingValue(k); preheaderBB = incB; }
            }
            if (!initV || !backV) continue;
            auto* add = dynamic_cast<Instruction*>(backV);
            if (!add || add->op() != Op::Add) continue;
            Value* stepV = nullptr;
            if (add->operand(0) == phi) stepV = add->operand(1);
            else if (add->operand(1) == phi) stepV = add->operand(0);
            else continue;

            InductionVariable iv;
            iv.phi  = phi;
            iv.init = initV;
            iv.step = stepV;
            if (auto* ci = dynamic_cast<ConstInt*>(initV)) iv.initConst = ci->value();
            if (auto* cs = dynamic_cast<ConstInt*>(stepV)) {
                iv.stepConst = cs->value();
                iv.stepIsConst = true;
            }
            if (preheaderBB && !L->blocks.count(preheaderBB)) L->preheader = preheaderBB;
            L->indVars.push_back(iv);

            // Try to compute trip count from condition in latch.
            for (auto* latch : L->latches) {
                for (auto* j = latch->last(); j; j = j->prev()) {
                    auto* br = dynamic_cast<CondBrInst*>(j);
                    if (!br) continue;
                    auto* cond = dynamic_cast<Instruction*>(br->condition());
                    if (!cond) break;
                    if (cond->op() != Op::ICmpSlt && cond->op() != Op::ICmpSle) break;
                    // Pattern: icmp slt phi, N  (or icmp sle phi, N)
                    Value* lhs = cond->operand(0);
                    Value* rhs = cond->operand(1);
                    ConstInt* boundCI = nullptr;
                    if (lhs == phi) boundCI = dynamic_cast<ConstInt*>(rhs);
                    else if (rhs == phi) boundCI = dynamic_cast<ConstInt*>(lhs);
                    if (boundCI && iv.stepIsConst && iv.stepConst > 0) {
                        int64_t n = boundCI->value();
                        if (cond->op() == Op::ICmpSlt) {
                            L->tripCount = static_cast<int>(n - iv.initConst);
                            L->tripCountValid = (L->tripCount > 0);
                        } else { // ICmpSle
                            L->tripCount = static_cast<int>(n - iv.initConst + 1);
                            L->tripCountValid = (L->tripCount > 0);
                        }
                    }
                    break;
                }
            }
        }
    }

    return R;
}

} }
