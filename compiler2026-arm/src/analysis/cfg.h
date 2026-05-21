#pragma once
#include "analysis/analysis_manager.h"
#include "ir/hir.h"
#include <vector>
#include <unordered_map>
#include <unordered_set>

// ============================================================
// CFG 分析
// ============================================================

struct CFGAnalysis : public AnalysisResult {
    std::unordered_map<std::string, int> labelToIndex;
    std::vector<std::vector<int>> succs;
    std::vector<std::vector<int>> preds;
    std::vector<bool> reachable;

    static AnalysisKey key() { return AnalysisKey::CFG; }
    void analyze(const hir::Function& func);
    bool isReachable(int idx) const { return idx >= 0 && static_cast<size_t>(idx) < reachable.size() && reachable[idx]; }
};

// ============================================================
// 支配树分析
// ============================================================

struct DominatorAnalysis : public AnalysisResult {
    std::vector<std::unordered_set<int>> doms;      // doms[i] = 支配 i 的所有块
    std::vector<int> idom;                           // idom[i] = i 的直接支配者
    std::vector<std::vector<int>> domChildren;       // 支配树子节点
    std::vector<std::unordered_set<int>> domFrontier;       // 支配边界

    static AnalysisKey key() { return AnalysisKey::DominatorTree; }
    void analyze(const hir::Function& func, const CFGAnalysis& cfg);
    bool dominates(int a, int b) const {
        return a == b || (b >= 0 && static_cast<size_t>(b) < doms.size() && doms[b].count(a));
    }
};

// ============================================================
// 循环检测
// ============================================================

struct LoopInfo : public AnalysisResult {
    struct Loop {
        int header = -1;
        std::vector<int> latches;
        std::unordered_set<int> blocks;
    };
    std::vector<Loop> loops;

    static AnalysisKey key() { return AnalysisKey::LoopInfo; }
    void analyze(const hir::Function& func, const CFGAnalysis& cfg, const DominatorAnalysis& dom);
};

// ============================================================
// 使用计数
// ============================================================

struct UseCountAnalysis : public AnalysisResult {
    std::unordered_map<int, int> useCount;

    static AnalysisKey key() { return AnalysisKey::UseCount; }
    void analyze(const hir::Function& func);
    int count(int reg) const {
        auto it = useCount.find(reg);
        return it != useCount.end() ? it->second : 0;
    }
};
