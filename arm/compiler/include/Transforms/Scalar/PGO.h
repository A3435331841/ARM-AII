#pragma once

#include "Transforms/Passes.h"
#include "MIR/MIR.h"
#include "PassManager/AnalysisManager.h"

namespace sycc { namespace mir {

// ==========================================================================
// ProfileInfo — basic block execution counts and branch weights.
// Used by PGO-guided optimizations (branch probability, block placement).
// ==========================================================================
struct ProfileInfo {
    // Execution count per basic block (populated from profile data).
    std::unordered_map<BasicBlock*, int64_t> blockCounts;

    // Branch weight for each conditional branch (true/false probability).
    struct BranchWeight {
        int64_t trueWeight = 1;
        int64_t falseWeight = 1;
    };
    std::unordered_map<Instruction*, BranchWeight> branchWeights;

    // Get the relative frequency of a block (0.0 to 1.0).
    double getBlockFreq(BasicBlock* bb) const {
        auto it = blockCounts.find(bb);
        if (it == blockCounts.end()) return 0.0;
        int64_t maxCount = 1;
        for (auto& [_, c] : blockCounts)
            if (c > maxCount) maxCount = c;
        return static_cast<double>(it->second) / maxCount;
    }

    // Get branch probability for a conditional branch.
    double getTrueProbability(Instruction* br) const {
        auto it = branchWeights.find(br);
        if (it == branchWeights.end()) return 0.5;
        double total = it->second.trueWeight + it->second.falseWeight;
        return it->second.trueWeight / total;
    }

    bool empty() const { return blockCounts.empty() && branchWeights.empty(); }
};

// Analysis that reads profile data from a .prof file (if available).
class ProfileInfoAnalysis : public FunctionAnalysis<ProfileInfoAnalysis, ProfileInfo> {
public:
    ProfileInfo runImpl(Function& f, AnalysisManager& am);
};

// Pass that inserts execution counters into the IR for profiling.
class PGOCounterInsertion : public FunctionPassBase {
public:
    const char* name() const override { return "PGOCounterInsert"; }
    PreservedAnalyses runOnFunction(Function& f, AnalysisManager& am) override;
};

FunctionPassBase* createPGOCounterInsertion();

} } // namespace sycc::mir
