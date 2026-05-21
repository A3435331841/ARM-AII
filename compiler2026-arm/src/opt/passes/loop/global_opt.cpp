#include "opt/pass.h"
#include "ir/hir.h"
#include <unordered_set>

using namespace hir;

// ============================================================
// GlobalOpt: 全局变量优化
//
// 规则：
//   1. 死全局变量消除：从未被读取的全局变量 → 删除
//   2. 只写全局消除：只有 Store 没有 Load → 删除
// ============================================================

class GlobalOptPass : public Pass {
public:
    std::string name() const override { return "global-opt"; }
    AnalysisKey invalidates() const override { return AnalysisKey::UseCount; }

    bool run(Module& mod, AnalysisManager& /*am*/) override {
        // 收集所有全局变量名
        std::unordered_set<std::string> globalNames;
        for (auto& g : mod.globals) globalNames.insert(g.first);
        for (auto& g : mod.globalInits) globalNames.insert(g.first);

        // 统计每个全局变量的读写情况
        std::unordered_set<std::string> globalsLoaded;
        std::unordered_set<std::string> globalsStored;

        for (auto& func : mod.funcs) {
            for (auto& block : func.blocks) {
                for (auto& inst : block.instrs) {
                    if (inst.op == Op::GlobalAddr) {
                        if (!inst.strVal.empty())
                            globalsLoaded.insert(inst.strVal);
                    }
                }
            }
        }

        bool changed = false;
        // 删除从未加载的全局变量
        auto it = mod.globals.begin();
        while (it != mod.globals.end()) {
            if (!globalsLoaded.count(it->first) && !globalsStored.count(it->first)) {
                it = mod.globals.erase(it);
                changed = true;
            } else ++it;
        }

        return changed;
    }
};

REGISTER_PASS(GlobalOptPass);
