#pragma once

#include "MIR/MIR.h"
#include "PassManager/AnalysisManager.h"
#include <unordered_map>
#include <vector>

namespace sycc { namespace mir {

class CallGraph {
public:
    void build(Module& module) {
        edges_.clear();
        for (auto& func : module.functions()) {
            std::vector<Function*> callees;
            for (auto& block : func->blocks()) {
                for (auto* inst = block->first(); inst; inst = inst->next()) {
                    if (auto* call = dynamic_cast<CallInst*>(inst)) {
                        callees.push_back(call->callee());
                    }
                }
            }
            edges_[func.get()] = std::move(callees);
        }
    }

    const std::vector<Function*>& callees(Function* function) const {
        static const std::vector<Function*> kEmpty;
        auto it = edges_.find(function);
        return it == edges_.end() ? kEmpty : it->second;
    }

private:
    std::unordered_map<Function*, std::vector<Function*>> edges_;
};

class CallGraphAnalysis : public ModuleAnalysis<CallGraphAnalysis, CallGraph> {
public:
    CallGraph runImpl(Module& m, AnalysisManager& am);
};

} } // namespace sycc::mir
