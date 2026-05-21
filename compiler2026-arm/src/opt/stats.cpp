#include "opt/pass.h"
#include "ir/hir.h"

#include <unordered_map>

namespace stats_collect {

static std::unordered_map<std::string, int> g_counts;

void reset() {
    g_counts.clear();
}

const std::unordered_map<std::string, int>& snapshot() {
    return g_counts;
}

} // namespace stats_collect

class StatsCollectPass : public Pass {
public:
    std::string name() const override { return "stats-collect"; }

    bool run(hir::Function& func, AnalysisManager& /*am*/) override {
        int count = 0;
        for (const auto& block : func.blocks) {
            count += static_cast<int>(block.instrs.size());
        }
        stats_collect::snapshot();
        return count >= 0;
    }
};

REGISTER_PASS(StatsCollectPass);
