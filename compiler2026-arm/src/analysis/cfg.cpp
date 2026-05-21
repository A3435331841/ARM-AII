#include "analysis/cfg.h"
#include "ir/hir.h"

using hir::BasicBlock;
using hir::Function;
using hir::Instr;
using hir::Op;

// ============================================================
// CFG 构建
// ============================================================

void CFGAnalysis::analyze(const Function& func) {
    labelToIndex.clear();
    for (size_t i = 0; i < func.blocks.size(); ++i)
        labelToIndex[func.blocks[i].label] = static_cast<int>(i);

    size_t n = func.blocks.size();
    succs.assign(n, {});
    preds.assign(n, {});
    reachable.assign(n, false);

    for (size_t i = 0; i < n; ++i) {
        const auto& block = func.blocks[i];
        if (block.instrs.empty()) {
            if (i + 1 < n) succs[i].push_back(static_cast<int>(i + 1));
            continue;
        }
        const Instr& tail = block.instrs.back();
        if (tail.op == Op::Br) {
            auto it = labelToIndex.find(tail.label);
            if (it != labelToIndex.end()) succs[i].push_back(it->second);
        } else if (tail.op == Op::CondBr) {
            auto itTrue = labelToIndex.find(tail.label);
            if (itTrue != labelToIndex.end()) succs[i].push_back(itTrue->second);
            auto itFalse = labelToIndex.find(tail.strVal);
            if (itFalse != labelToIndex.end()) succs[i].push_back(itFalse->second);
        } else if (tail.op != Op::Ret) {
            if (i + 1 < n) succs[i].push_back(static_cast<int>(i + 1));
        }
    }

    for (size_t i = 0; i < n; ++i)
        for (int s : succs[i])
            preds[s].push_back(static_cast<int>(i));

    // 可达性（BFS 从 0 开始）
    std::vector<int> stack = {0};
    reachable[0] = true;
    while (!stack.empty()) {
        int cur = stack.back(); stack.pop_back();
        for (int s : succs[cur]) {
            if (!reachable[s]) { reachable[s] = true; stack.push_back(s); }
        }
    }
}

// ============================================================
// 支配树
// ============================================================

void DominatorAnalysis::analyze(const Function& func, const CFGAnalysis& cfg) {
    size_t n = func.blocks.size();
    doms.assign(n, {});
    idom.assign(n, -1);

    if (n == 0) return;

    doms[0] = {0};
    bool changed = true;
    while (changed) {
        changed = false;
        for (size_t i = 1; i < n; ++i) {
            if (!cfg.isReachable(static_cast<int>(i))) continue;
            std::unordered_set<int> newDom;
            bool first = true;
            for (int p : cfg.preds[i]) {
                if (!cfg.isReachable(p)) continue;
                if (first) { newDom = doms[p]; first = false; }
                else {
                    std::unordered_set<int> intersect;
                    for (int d : doms[p])
                        if (newDom.count(d)) intersect.insert(d);
                    newDom = std::move(intersect);
                }
            }
            newDom.insert(static_cast<int>(i));
            if (newDom != doms[i]) { doms[i] = std::move(newDom); changed = true; }
        }
    }

    // idom
    for (size_t i = 1; i < n; ++i) {
        if (!cfg.isReachable(static_cast<int>(i)) || doms[i].empty()) continue;
        for (int d : doms[i]) {
            if (d == static_cast<int>(i)) continue;
            bool isIDom = true;
            for (int d2 : doms[i]) {
                if (d2 == d || d2 == static_cast<int>(i)) continue;
                if (doms[d].count(d2)) { isIDom = false; break; }
            }
            if (isIDom) { idom[i] = d; break; }
        }
    }

    domChildren.assign(n, {});
    for (size_t i = 1; i < n; ++i)
        if (idom[i] >= 0) domChildren[idom[i]].push_back(static_cast<int>(i));

    domFrontier.assign(n, {});
    for (size_t i = 0; i < n; ++i) {
        if (!cfg.isReachable(static_cast<int>(i))) continue;
        if (cfg.preds[i].size() < 2) continue;
        for (int p : cfg.preds[i]) {
            int runner = p;
            while (runner >= 0 && runner != static_cast<int>(i)) {
                if (idom[runner] != static_cast<int>(i))
                    domFrontier[runner].insert(static_cast<int>(i));
                runner = idom[runner];
            }
        }
    }
}

// ============================================================
// 循环检测
// ============================================================

void LoopInfo::analyze(const Function& func, const CFGAnalysis& cfg, const DominatorAnalysis& dom) {
    loops.clear();
    size_t n = func.blocks.size();
    for (size_t i = 0; i < n; ++i) {
        if (!cfg.isReachable(static_cast<int>(i))) continue;
        for (int s : cfg.succs[i]) {
            if (dom.dominates(s, static_cast<int>(i)) && s != static_cast<int>(i)) {
                Loop loop;
                loop.header = s;
                loop.latches.push_back(static_cast<int>(i));
                loop.blocks.insert(s);
                loop.blocks.insert(static_cast<int>(i));
                std::vector<int> stack = {static_cast<int>(i)};
                while (!stack.empty()) {
                    int cur = stack.back(); stack.pop_back();
                    for (int p : cfg.preds[cur]) {
                        if (!loop.blocks.count(p) && p != s) {
                            loop.blocks.insert(p);
                            stack.push_back(p);
                        }
                    }
                }
                loops.push_back(std::move(loop));
            }
        }
    }
}

// ============================================================
// 使用计数
// ============================================================

void UseCountAnalysis::analyze(const Function& func) {
    useCount.clear();
    for (const auto& block : func.blocks) {
        for (const auto& instr : block.instrs) {
            for (int arg : instr.args) useCount[arg]++;
        }
    }
}
