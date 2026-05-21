#include "Parallel/ParallelRuntime.h"
#include "Parallel/ThreadPool.h"

#include <cstdlib>

namespace sycc {

static ThreadPool* g_pool = nullptr;
static std::mutex g_poolMutex;

static ThreadPool& getPool() {
    if (!g_pool) {
        const char* env = std::getenv("SYCC_NUM_WORKERS");
        unsigned n = env ? static_cast<unsigned>(std::atoi(env)) : 2;
        if (n < 1) n = 1;
        if (n > 4) n = 4;
        g_pool = new ThreadPool(n);
    }
    return *g_pool;
}

void parallelFor(int begin, int end, int grain, ParallelTaskFn fn, void* ctx) {
    if (!fn || begin >= end) return;
    if (grain <= 0) grain = end - begin;

    int total = end - begin;
    // Small tasks: run sequentially
    if (total < 4096) {
        fn(begin, end, ctx);
        return;
    }

    const char* disable = std::getenv("SYCC_DISABLE_PARALLEL");
    if (disable && disable[0] == '1') {
        fn(begin, end, ctx);
        return;
    }

    ThreadPool& pool = getPool();
    unsigned nw = pool.workers();
    int chunk = total / static_cast<int>(nw);
    if (chunk < grain) chunk = grain;

    for (unsigned i = 0; i < nw; i++) {
        int wBegin = begin + static_cast<int>(i) * chunk;
        int wEnd = (i == nw - 1) ? end : wBegin + chunk;
        if (wBegin >= end) break;
        pool.submit([=]() { fn(wBegin, wEnd, ctx); });
    }
    pool.waitAll();
}

} // namespace sycc
