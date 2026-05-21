#pragma once

#ifdef __cplusplus
extern "C" {
#endif

typedef void (*sycc_parallel_task_fn)(int begin, int end, void* ctx);
typedef void (*sycc_spawn_fn)(int tid, int ntasks);

void sycc_parallel_for(int begin, int end, int grain, sycc_parallel_task_fn fn, void* ctx);

// Compiler-generated parallel loops call this function.
// It distributes the helper function across worker threads.
void _sycc_spawn_parallel(sycc_spawn_fn fn, int ntasks);

#ifdef __cplusplus
}
#endif

