#include "Analysis/DomTree.h"
#include <algorithm>
#include <cstdint>
#include <unordered_set>

namespace sycc { namespace mir {

static void computeRPO(Function& f, DomTreeResult& R) {
    if (!f.entry()) return;
    std::vector<std::pair<BasicBlock*, unsigned>> stack;
    std::unordered_set<BasicBlock*> visited;
    stack.push_back({f.entry(), 0});
    visited.insert(f.entry());
    std::vector<BasicBlock*> po;
    while (!stack.empty()) {
        auto& top = stack.back();
        auto succ = top.first->successors();
        if (top.second < succ.size()) {
            BasicBlock* s = succ[top.second++];
            if (visited.insert(s).second) stack.push_back({s, 0});
        } else {
            po.push_back(top.first);
            stack.pop_back();
        }
    }
    R.rpo.assign(po.rbegin(), po.rend());
    for (int i = 0; i < (int)R.rpo.size(); i++) R.rpoIdx[R.rpo[i]] = i;
}

static BasicBlock* intersect(DomTreeResult& R, BasicBlock* a, BasicBlock* b) {
    while (a != b) {
        while (R.rpoIdx[a] > R.rpoIdx[b]) a = R.idom[a];
        while (R.rpoIdx[b] > R.rpoIdx[a]) b = R.idom[b];
    }
    return a;
}

DomTreeResult DomTreeAnalysis::runImpl(Function& f, AnalysisManager&) {
    DomTreeResult R;
    computeRPO(f, R);
    if (R.rpo.empty()) return R;
    R.idom[R.rpo[0]] = R.rpo[0];
    for (size_t i = 1; i < R.rpo.size(); i++) R.idom[R.rpo[i]] = nullptr;
    bool changed = true;
    while (changed) {
        changed = false;
        for (size_t i = 1; i < R.rpo.size(); i++) {
            BasicBlock* b = R.rpo[i];
            BasicBlock* newIdom = nullptr;
            for (auto* p : b->predecessors()) if (R.idom[p]) { newIdom = p; break; }
            if (!newIdom) continue;
            for (auto* p : b->predecessors()) {
                if (p == newIdom) continue;
                if (R.idom[p]) newIdom = intersect(R, p, newIdom);
            }
            if (R.idom[b] != newIdom) { R.idom[b] = newIdom; changed = true; }
        }
    }
    R.idom[R.rpo[0]] = nullptr;
    for (auto& [bb, ip] : R.idom) {
        if (ip && ip != bb) R.children[ip].push_back(bb);
    }
    // DF
    for (auto& bb : f.blocks()) {
        auto preds = bb->predecessors();
        if (preds.size() < 2) continue;
        auto it = R.idom.find(bb.get());
        if (it == R.idom.end()) continue;
        BasicBlock* b = bb.get();
        for (auto* p : preds) {
            BasicBlock* runner = p;
            while (runner && runner != it->second) {
                auto& df = R.df[runner];
                if (std::find(df.begin(), df.end(), b) == df.end()) df.push_back(b);
                auto rit = R.idom.find(runner);
                runner = (rit == R.idom.end()) ? nullptr : rit->second;
            }
        }
    }
    return R;
}

bool DomTreeResult::dominates(BasicBlock* a, BasicBlock* b) const {
    if (a == b) return true;
    BasicBlock* cur = b;
    while (cur) {
        auto it = idom.find(cur);
        if (it == idom.end()) return false;
        if (it->second == a) return true;
        if (it->second == cur || !it->second) return false;
        cur = it->second;
    }
    return false;
}

PostDomTreeResult PostDomTreeAnalysis::runImpl(Function& f, AnalysisManager&) {
    PostDomTreeResult R;

    std::unordered_set<BasicBlock*> reachable;
    if (f.entry()) {
        std::vector<BasicBlock*> stack = {f.entry()};
        reachable.insert(f.entry());
        while (!stack.empty()) {
            BasicBlock* bb = stack.back();
            stack.pop_back();
            for (auto* succ : bb->successors()) {
                if (reachable.insert(succ).second) stack.push_back(succ);
            }
        }
    }
    if (reachable.empty()) return R;

    std::vector<BasicBlock*> exits;
    for (auto& bb : f.blocks()) {
        if (!reachable.count(bb.get())) continue;
        if (bb->successors().empty()) exits.push_back(bb.get());
    }
    if (exits.empty()) return R;

    BasicBlock* const pseudoRoot = reinterpret_cast<BasicBlock*>(static_cast<uintptr_t>(1));
    std::unordered_map<BasicBlock*, int> rpoIdx;
    std::vector<BasicBlock*> rpo;
    std::unordered_set<BasicBlock*> visited;
    std::vector<std::pair<BasicBlock*, unsigned>> stack;
    stack.push_back({pseudoRoot, 0});
    visited.insert(pseudoRoot);
    std::vector<BasicBlock*> postorder;

    auto succsR = [&](BasicBlock* bb) {
        std::vector<BasicBlock*> succs;
        if (bb == pseudoRoot) {
            succs = exits;
        } else {
            for (auto* pred : bb->predecessors()) {
                if (reachable.count(pred)) succs.push_back(pred);
            }
        }
        return succs;
    };

    while (!stack.empty()) {
        auto& top = stack.back();
        auto succs = succsR(top.first);
        if (top.second < succs.size()) {
            BasicBlock* succ = succs[top.second++];
            if (visited.insert(succ).second) stack.push_back({succ, 0});
        } else {
            postorder.push_back(top.first);
            stack.pop_back();
        }
    }

    rpo.assign(postorder.rbegin(), postorder.rend());
    for (int i = 0; i < static_cast<int>(rpo.size()); ++i) rpoIdx[rpo[i]] = i;

    std::unordered_map<BasicBlock*, BasicBlock*> ipdom;
    ipdom[pseudoRoot] = pseudoRoot;
    for (auto* bb : rpo) {
        if (bb != pseudoRoot) ipdom[bb] = nullptr;
    }

    auto intersect = [&](BasicBlock* a, BasicBlock* b) {
        while (a != b) {
            while (rpoIdx[a] > rpoIdx[b]) a = ipdom[a];
            while (rpoIdx[b] > rpoIdx[a]) b = ipdom[b];
        }
        return a;
    };

    bool changed = true;
    while (changed) {
        changed = false;
        for (size_t i = 1; i < rpo.size(); ++i) {
            BasicBlock* bb = rpo[i];
            std::vector<BasicBlock*> predsR;
            if (bb == pseudoRoot) continue;
            if (std::find(exits.begin(), exits.end(), bb) != exits.end()) {
                predsR.push_back(pseudoRoot);
            } else {
                for (auto* succ : bb->successors()) {
                    if (reachable.count(succ)) predsR.push_back(succ);
                }
            }
            BasicBlock* newIPDom = nullptr;
            for (auto* pred : predsR) {
                if (ipdom[pred]) { newIPDom = pred; break; }
            }
            if (!newIPDom) continue;
            for (auto* pred : predsR) {
                if (pred == newIPDom || !ipdom[pred]) continue;
                newIPDom = intersect(pred, newIPDom);
            }
            if (ipdom[bb] != newIPDom) {
                ipdom[bb] = newIPDom;
                changed = true;
            }
        }
    }

    for (auto& bb : f.blocks()) {
        if (!reachable.count(bb.get())) continue;
        BasicBlock* node = bb.get();
        BasicBlock* ip = ipdom[node];
        R.ipdom[node] = (ip == pseudoRoot) ? nullptr : ip;
    }
    return R;
}

} }
