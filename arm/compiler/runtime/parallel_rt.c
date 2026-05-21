#include "parallel_rt.h"
#include <pthread.h>
#include <stdlib.h>
#include <string.h>

#define MAX_WORKERS 2

typedef struct {
    int begin;
    int end;
    sycc_parallel_task_fn fn;
    void* ctx;
} sycc_work_item_t;

static pthread_t g_workers[MAX_WORKERS];
static int g_num_workers = 0;
static int g_initialized = 0;

static sycc_work_item_t g_work[MAX_WORKERS];
static pthread_mutex_t g_mutex = PTHREAD_MUTEX_INITIALIZER;
static pthread_cond_t  g_start_cond = PTHREAD_COND_INITIALIZER;
static pthread_cond_t  g_done_cond = PTHREAD_COND_INITIALIZER;
static pthread_barrier_t g_barrier;
static int g_active = 0;
static int g_done_count = 0;

static void* worker_thread(void* arg) {
    int id = *(int*)arg;
    free(arg);

    while (1) {
        pthread_mutex_lock(&g_mutex);
        while (!g_active) pthread_cond_wait(&g_start_cond, &g_mutex);
        pthread_barrier_wait(&g_barrier);
        pthread_mutex_unlock(&g_mutex);

        // Execute assigned work chunk
        if (id < g_num_workers && g_work[id].fn) {
            g_work[id].fn(g_work[id].begin, g_work[id].end, g_work[id].ctx);
        }

        pthread_mutex_lock(&g_mutex);
        g_done_count++;
        if (g_done_count >= g_num_workers) {
            g_active = 0;
            g_done_count = 0;
            pthread_cond_broadcast(&g_done_cond);
        }
        pthread_mutex_unlock(&g_mutex);
    }
    return NULL;
}

static void ensure_workers() {
    if (g_initialized) return;
    g_initialized = 1;

    const char* env = getenv("SYCC_NUM_WORKERS");
    g_num_workers = env ? atoi(env) : 2;
    if (g_num_workers < 1) g_num_workers = 1;
    if (g_num_workers > MAX_WORKERS) g_num_workers = MAX_WORKERS;

    pthread_barrier_init(&g_barrier, NULL, g_num_workers);

    for (int i = 0; i < g_num_workers; i++) {
        int* id = malloc(sizeof(int));
        *id = i;
        pthread_create(&g_workers[i], NULL, worker_thread, id);

        // Pin to CPU 2 or 3 (skip CPU 0-1 for system)
        cpu_set_t cpuset;
        CPU_ZERO(&cpuset);
        CPU_SET(2 + i, &cpuset);
        pthread_setaffinity_np(g_workers[i], sizeof(cpu_set_t), &cpuset);
    }
}

void sycc_parallel_for(int begin, int end, int grain, sycc_parallel_task_fn fn, void* ctx) {
    if (!fn || begin >= end) return;
    if (grain <= 0) grain = end - begin;

    // Threshold: only parallelize if work is large enough
    int total = end - begin;
    if (total < 4096) {
        fn(begin, end, ctx);
        return;
    }

    const char* disable = getenv("SYCC_DISABLE_PARALLEL");
    if (disable && strcmp(disable, "1") == 0) {
        fn(begin, end, ctx);
        return;
    }

    ensure_workers();

    // Distribute work: each worker gets one chunk
    int chunk = total / g_num_workers;
    if (chunk < grain) chunk = grain;

    pthread_mutex_lock(&g_mutex);
    for (int i = 0; i < g_num_workers; i++) {
        int w_begin = begin + i * chunk;
        int w_end = (i == g_num_workers - 1) ? end : w_begin + chunk;
        if (w_begin >= end) {
            w_begin = end;
            w_end = end;
        }
        g_work[i].begin = w_begin;
        g_work[i].end = w_end;
        g_work[i].fn = fn;
        g_work[i].ctx = ctx;
    }
    g_active = 1;
    g_done_count = 0;
    pthread_cond_broadcast(&g_start_cond);
    pthread_mutex_unlock(&g_mutex);

    // Wait for completion
    pthread_mutex_lock(&g_mutex);
    while (g_active)
        pthread_cond_wait(&g_done_cond, &g_mutex);
    pthread_mutex_unlock(&g_mutex);
}

// Compiler entry point: _sycc_spawn_parallel(fn, ntasks)
// Spawns ntasks workers, each calling fn(tid, ntasks).
void _sycc_spawn_parallel(sycc_spawn_fn fn, int ntasks) {
    if (!fn) return;

    const char* disable = getenv("SYCC_DISABLE_PARALLEL");
    if (disable && strcmp(disable, "1") == 0) {
        fn(0, 1);  // Sequential: single task does all work
        return;
    }

    ensure_workers();

    // Use the worker threads to call fn(tid, ntasks) in parallel.
    // Each worker gets a unique tid.
    int actual_workers = (ntasks < g_num_workers) ? ntasks : g_num_workers;

    // For small task counts, just call sequentially
    if (ntasks <= 1) {
        fn(0, 1);
        return;
    }

    pthread_mutex_lock(&g_mutex);
    for (int i = 0; i < actual_workers; i++) {
        g_work[i].begin = i;         // tid
        g_work[i].end = ntasks;       // ntasks (passed as end)
        g_work[i].fn = (sycc_parallel_task_fn)fn;  // Reuse fn slot
        g_work[i].ctx = NULL;
    }
    // Mark unused workers
    for (int i = actual_workers; i < g_num_workers; i++) {
        g_work[i].fn = NULL;
        g_work[i].begin = 0;
        g_work[i].end = 0;
    }
    g_active = 1;
    g_done_count = 0;
    pthread_cond_broadcast(&g_start_cond);
    pthread_mutex_unlock(&g_mutex);

    // Wait for completion
    pthread_mutex_lock(&g_mutex);
    while (g_active)
        pthread_cond_wait(&g_done_cond, &g_mutex);
    pthread_mutex_unlock(&g_mutex);
}
