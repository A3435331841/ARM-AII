#pragma once

namespace sycc {

using ParallelTaskFn = void (*)(int begin, int end, void* ctx);

void parallelFor(int begin, int end, int grain, ParallelTaskFn fn, void* ctx);

} // namespace sycc

