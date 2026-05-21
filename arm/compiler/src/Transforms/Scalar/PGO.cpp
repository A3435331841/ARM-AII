#include "Transforms/Scalar/PGO.h"
#include "MIR/IRBuilder.h"
#include <cstdio>
#include <cstdlib>
#include <fstream>
#include <string>
#include <unordered_map>

namespace sycc { namespace mir {

// Read profile data from a .prof file.
// Format: one line per block: "function_name block_label count"
static std::unordered_map<std::string, int64_t> readProfileData(const std::string& funcName) {
    std::unordered_map<std::string, int64_t> data;
    const char* profPath = std::getenv("SYCC_PROFILE_FILE");
    if (!profPath) return data;

    std::ifstream ifs(profPath);
    if (!ifs) return data;

    std::string fn, bb;
    int64_t count;
    while (ifs >> fn >> bb >> count) {
        if (fn == funcName)
            data[bb] = count;
    }
    return data;
}

ProfileInfo ProfileInfoAnalysis::runImpl(Function& f, AnalysisManager& am) {
    ProfileInfo pi;
    (void)am;

    auto profData = readProfileData(f.name());
    if (profData.empty()) return pi;

    for (auto& bb : f.blocks()) {
        auto it = profData.find(bb->name());
        if (it != profData.end())
            pi.blockCounts[bb.get()] = it->second;
    }

    // Infer branch weights from block counts.
    for (auto& bb : f.blocks()) {
        auto* term = bb->terminator();
        if (!term) continue;
        if (auto* cbr = dynamic_cast<CondBrInst*>(term)) {
            auto trueIt = pi.blockCounts.find(cbr->trueDest());
            auto falseIt = pi.blockCounts.find(cbr->falseDest());
            if (trueIt != pi.blockCounts.end() && falseIt != pi.blockCounts.end()) {
                pi.branchWeights[term] = {trueIt->second, falseIt->second};
            }
        }
    }

    return pi;
}

PreservedAnalyses PGOCounterInsertion::runOnFunction(Function& f, AnalysisManager& am) {
    // Insert execution counters at the beginning of each basic block.
    // The counters are stored as global variables and incremented on each visit.
    // This is used for offline profiling (compile with counters, run, collect data,
    // recompile with profile data).

    static int counterId = 0;
    bool changed = false;

    for (auto& bb : f.blocks()) {
        // Create a counter global for this block.
        char name[64];
        std::snprintf(name, sizeof(name), "__pgo_%s_%d", f.name().c_str(), counterId++);
        auto* counter = f.parent()->createGlobal(name, Type::getI32(), false);
        counter->setHasNonZeroInit(false);

        // Insert: counter = counter + 1 at the beginning of the block.
        IRBuilder b(bb.get());
        auto* oldVal = b.createLoad(Type::getI32(), counter);
        auto* newVal = b.createAdd(oldVal, ConstInt::get(1));
        b.createStore(newVal, counter);

        changed = true;
    }

    return changed ? PreservedAnalyses::none() : PreservedAnalyses::all();
}

FunctionPassBase* createPGOCounterInsertion() { return new PGOCounterInsertion(); }

} } // namespace sycc::mir
