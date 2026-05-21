#pragma once

#include <string>
#include <vector>
#include <cstdlib>

namespace sycc {

// ==========================================================================
// ParallelLoopEmit — compiler-side parallel loop IR generation.
// Decides whether a loop should be parallelized and emits the appropriate
// runtime calls (sycc_parallel_for) with chunked iteration spaces.
// ==========================================================================
class ParallelLoopEmit {
public:
    bool enabled() const;
    int workerCount() const;              // number of worker threads
    int minTripCount() const;             // minimum trip count for parallelization
    bool shouldParallelizeTripCount(int tripCount) const;

    // Compute chunk boundaries for worker `wid` of `numWorkers` total.
    struct Chunk {
        int begin;
        int end;
    };
    static std::vector<Chunk> computeChunks(int total, int numWorkers, int grain);

    // Runtime function name for the parallel spawn wrapper.
    static const char* runtimeSpawnName() { return "sycc_parallel_for"; }
};

inline bool ParallelLoopEmit::enabled() const {
    const char* enable = std::getenv("SYCC_ENABLE_PARALLEL");
    if (!(enable && enable[0] == '1')) return false;

    const char* disable = std::getenv("SYCC_DISABLE_PARALLEL");
    return !(disable && disable[0] == '1');
}

inline int ParallelLoopEmit::workerCount() const {
    const char* env = std::getenv("SYCC_NUM_WORKERS");
    return env ? std::atoi(env) : 2;
}

inline int ParallelLoopEmit::minTripCount() const { return 4096; }

inline bool ParallelLoopEmit::shouldParallelizeTripCount(int tripCount) const {
    return enabled() && tripCount >= minTripCount();
}

inline std::vector<ParallelLoopEmit::Chunk>
ParallelLoopEmit::computeChunks(int total, int numWorkers, int grain) {
    std::vector<Chunk> chunks;
    if (total <= 0 || numWorkers <= 0) return chunks;
    if (grain <= 0) grain = total / numWorkers;
    for (int i = 0; i < numWorkers; i++) {
        int begin = i * (total / numWorkers);
        int end = (i == numWorkers - 1) ? total : begin + total / numWorkers;
        if (begin >= total) break;
        chunks.push_back({begin, end});
    }
    return chunks;
}

} // namespace sycc
