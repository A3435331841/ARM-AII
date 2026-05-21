#include "Analysis/ReachingDefinitions.h"
#include <algorithm>
#include <unordered_set>

namespace sycc { namespace mir {

void ReachingDefinitions::computeDataflow(Function& f) {
    if (allDefs_.empty()) return;

    int numDefs = static_cast<int>(allDefs_.size());
    blockInfos_.clear();

    // Build gen/kill per block.
    for (auto& bb : f.blocks()) {
        BlockInfo& bi = blockInfos_[bb.get()];
        std::unordered_set<Value*> killed;
        for (auto* i = bb->first(); i; i = i->next()) {
            if (!i->hasResult()) continue;
            // Find def ID
            for (int id = 0; id < numDefs; id++) {
                if (allDefs_[id] == i) {
                    bi.gen.push_back(id);
                    break;
                }
            }
            // Kill previous defs of the same value (in SSA there's only one)
            Value* v = i;
            for (int id = 0; id < numDefs; id++) {
                if (allDefs_[id] != i && allDefs_[id] == v) {
                    killed.insert(v);
                    bi.kill.push_back(id);
                }
            }
        }
        // In SSA form, each value has exactly one def, so gen/kill is trivial.
        // The dataflow is primarily needed for non-SSA (LIR) level.
    }

    // Dataflow iteration: in[B] = ∪ out[P], out[B] = gen[B] ∪ (in[B] - kill[B])
    bool changed = true;
    while (changed) {
        changed = false;
        for (auto& bb : f.blocks()) {
            BlockInfo& bi = blockInfos_[bb.get()];
            std::vector<int> oldIn = bi.in, oldOut = bi.out;

            // in = union of predecessors' out
            bi.in.clear();
            for (auto& pred : bb->predecessors()) {
                auto it = blockInfos_.find(pred);
                if (it != blockInfos_.end()) {
                    for (int id : it->second.out)
                        if (std::find(bi.in.begin(), bi.in.end(), id) == bi.in.end())
                            bi.in.push_back(id);
                }
            }

            // out = gen ∪ (in - kill)
            bi.out = bi.gen;
            for (int id : bi.in)
                if (std::find(bi.kill.begin(), bi.kill.end(), id) == bi.kill.end() &&
                    std::find(bi.out.begin(), bi.out.end(), id) == bi.out.end())
                    bi.out.push_back(id);

            if (oldIn != bi.in || oldOut != bi.out) changed = true;
        }
    }
}

ReachingDefinitions ReachingDefinitionsAnalysis::runImpl(Function& f, AnalysisManager&) {
    ReachingDefinitions result;
    for (auto& arg : f.args())
        result.record(arg.get(), nullptr);
    for (auto& block : f.blocks())
        for (auto* inst = block->first(); inst; inst = inst->next())
            if (inst->hasResult()) result.record(inst, inst);
    result.computeDataflow(f);
    return result;
}

} } // namespace sycc::mir
