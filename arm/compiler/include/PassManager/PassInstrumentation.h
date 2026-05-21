#pragma once

#include <cstdio>
#include <functional>
#include <string>

namespace sycc { namespace mir {

class Function;
class Module;

// ==========================================================================
// PassInstrumentation — collects timing, IR printing, and pass-run callbacks.
// Wired into PassManager::run().
// ==========================================================================
class PassInstrumentation {
public:
    using IRPrintFn = void(*)(void* ir, FILE* out);

    void beforePass(const std::string& name) {
        lastPass_ = name;
        if (enabled_) std::fprintf(stderr, "[pass] running: %s\n", name.c_str());
        if (printBefore_ && printFn_) printFn_(irUnit_, printOut_);
    }

    void afterPass(const std::string& name, long usec) {
        lastTiming_ = usec;
        if (enabled_)
            std::fprintf(stderr, "[pass] %s: %ld us\n", name.c_str(), usec);
        if (printAfter_ && printFn_) printFn_(irUnit_, printOut_);
    }

    const std::string& lastPass() const { return lastPass_; }
    long lastTiming() const { return lastTiming_; }

    void setEnabled(bool e) { enabled_ = e; }
    void setPrintBefore(bool b) { printBefore_ = b; }
    void setPrintAfter(bool b) { printAfter_ = b; }
    void setPrintFn(IRPrintFn fn, void* ir, FILE* out) {
        printFn_ = fn; irUnit_ = ir; printOut_ = out;
    }

private:
    std::string lastPass_;
    long lastTiming_ = 0;
    bool enabled_ = false;
    bool printBefore_ = false;
    bool printAfter_ = false;
    IRPrintFn printFn_ = nullptr;
    void* irUnit_ = nullptr;
    FILE* printOut_ = nullptr;
};

} } // namespace sycc::mir
