#pragma once
#include <cstdio>
#include <cstdlib>
namespace sycc {
[[noreturn]] inline void fatal(const char* m, const char* f = nullptr, int ln = 0) {
    if (f) fprintf(stderr, "fatal: %s (%s:%d)\n", m, f, ln);
    else   fprintf(stderr, "fatal: %s\n", m);
    std::abort();
}
} // namespace sycc
#define SYCC_UNREACHABLE(msg) ::sycc::fatal(msg, __FILE__, __LINE__)
#define SYCC_ASSERT(c,m) do { if (!(c)) ::sycc::fatal(m, __FILE__, __LINE__); } while(0)
