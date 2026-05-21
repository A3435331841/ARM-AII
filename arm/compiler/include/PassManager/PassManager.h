#pragma once

#include "PassManager/AnalysisManager.h"
#include "PassManager/PassInstrumentation.h"
#include <chrono>
#include <memory>
#include <vector>

namespace sycc { namespace mir {

// ==========================================================================
// Type-erased pass storage (plan.md §4.3).
// ==========================================================================
namespace detail {

class FunctionPassConcept {
public:
    virtual ~FunctionPassConcept() = default;
    virtual PreservedAnalyses run(Function& f, AnalysisManager& am) = 0;
    virtual const char* name() const = 0;
};

class ModulePassConcept {
public:
    virtual ~ModulePassConcept() = default;
    virtual PreservedAnalyses run(Module& m, AnalysisManager& am) = 0;
    virtual const char* name() const = 0;
};

// Concrete wrapper for FunctionPassBase* (owned via unique_ptr).
class FunctionPassPtrModel : public FunctionPassConcept {
    std::unique_ptr<FunctionPassBase> pass_;
public:
    explicit FunctionPassPtrModel(std::unique_ptr<FunctionPassBase> p) : pass_(std::move(p)) {}
    PreservedAnalyses run(Function& f, AnalysisManager& am) override {
        return pass_->runOnFunction(f, am);
    }
    const char* name() const override { return pass_->name(); }
};

// Concrete wrapper for ModulePassBase* (owned via unique_ptr).
class ModulePassPtrModel : public ModulePassConcept {
    std::unique_ptr<ModulePassBase> pass_;
public:
    explicit ModulePassPtrModel(std::unique_ptr<ModulePassBase> p) : pass_(std::move(p)) {}
    PreservedAnalyses run(Module& m, AnalysisManager& am) override {
        return pass_->runOnModule(m, am);
    }
    const char* name() const override { return pass_->name(); }
};

} // namespace detail

// ==========================================================================
// PassManager — orchestrates a pipeline of passes over a Module.
// ==========================================================================
class PassManager {
public:
    PassManager() = default;

    // --- Add passes ---
    // Accept raw pointer; PassManager takes ownership.
    void addFunctionPass(FunctionPassBase* p) {
        steps_.emplace_back(Step{
            std::make_unique<detail::FunctionPassPtrModel>(std::unique_ptr<FunctionPassBase>(p)),
            nullptr,
            nullptr
        });
    }

    void addModulePass(ModulePassBase* p) {
        steps_.emplace_back(Step{
            nullptr,
            std::make_unique<detail::ModulePassPtrModel>(std::unique_ptr<ModulePassBase>(p)),
            nullptr
        });
    }

    // Module-to-function adaptor: runs a function PassManager on each function.
    void addFunctionPM(std::unique_ptr<PassManager> fpm) {
        steps_.emplace_back(Step{nullptr, nullptr, std::move(fpm)});
    }

    // --- Run ---
    PreservedAnalyses run(Module& m) {
        PreservedAnalyses pa = PreservedAnalyses::all();

        for (auto& s : steps_) {
            if (s.adaptorFpm) {
                for (auto& f : m.functions()) {
                    if (f->isDeclaration()) continue;
                    PreservedAnalyses fpa = s.adaptorFpm->runOnFunction(*f);
                    pa.intersect(fpa);
                }
                continue;
            }

            if (s.fp) {
                inst_.beforePass(s.fp->name());
                auto t0 = std::chrono::steady_clock::now();

                PreservedAnalyses stepPA = PreservedAnalyses::all();
                for (auto& f : m.functions()) {
                    if (f->isDeclaration()) continue;
                    PreservedAnalyses r = s.fp->run(*f, am_);
                    if (r.isInvalidated()) am_.invalidateFunction(*f);
                    else                    am_.invalidate(r);
                    stepPA.intersect(r);
                }

                auto t1 = std::chrono::steady_clock::now();
                inst_.afterPass(s.fp->name(),
                    std::chrono::duration_cast<std::chrono::microseconds>(t1 - t0).count());
                pa.intersect(stepPA);
            } else if (s.mp) {
                inst_.beforePass(s.mp->name());
                auto t0 = std::chrono::steady_clock::now();

                PreservedAnalyses r = s.mp->run(m, am_);
                if (r.isInvalidated()) am_.invalidateAll();
                else                   am_.invalidate(r);

                auto t1 = std::chrono::steady_clock::now();
                inst_.afterPass(s.mp->name(),
                    std::chrono::duration_cast<std::chrono::microseconds>(t1 - t0).count());
                pa.intersect(r);
            }
        }

        return pa;
    }

    // Run function passes on a single function (used by adaptors).
    PreservedAnalyses runOnFunction(Function& f) {
        PreservedAnalyses pa = PreservedAnalyses::all();
        for (auto& s : steps_) {
            if (s.fp) {
                PreservedAnalyses r = s.fp->run(f, am_);
                if (r.isInvalidated()) am_.invalidateFunction(f);
                else                   am_.invalidate(r);
                pa.intersect(r);
            }
        }
        return pa;
    }

    // --- Accessors ---
    AnalysisManager& analysisManager() { return am_; }
    const AnalysisManager& analysisManager() const { return am_; }
    PassInstrumentation& instrumentation() { return inst_; }

private:
    struct Step {
        std::unique_ptr<detail::FunctionPassConcept> fp;
        std::unique_ptr<detail::ModulePassConcept> mp;
        std::unique_ptr<PassManager> adaptorFpm;  // non-null → module-to-function adaptor
    };

    std::vector<Step> steps_;
    AnalysisManager am_;
    PassInstrumentation inst_;
};

// ==========================================================================
// Convenience adaptor: creates a PassManager that runs a function PassManager
// on each function (ModuleToFunctionPassAdaptor from plan.md §4.3).
// ==========================================================================
inline std::unique_ptr<PassManager> createModuleToFunctionPassAdaptor(PassManager&& fpm) {
    auto mpm = std::make_unique<PassManager>();
    mpm->addFunctionPM(std::make_unique<PassManager>(std::move(fpm)));
    return mpm;
}

} } // namespace sycc::mir
