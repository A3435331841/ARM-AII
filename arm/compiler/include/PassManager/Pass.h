#pragma once
// Pass infrastructure inspired by plan.md §4.
// PreservedAnalyses + CRTP PassInfoMixin + type-erased PassManager/AnalysisManager support.

#include "MIR/MIR.h"
#include <chrono>
#include <memory>
#include <string>
#include <typeinfo>
#include <vector>

namespace sycc { namespace mir {

class AnalysisManager;

// ==========================================================================
// PreservedAnalyses — fine-grained analysis invalidation
// ==========================================================================
class PreservedAnalyses {
public:
    // A pass that changed nothing and preserved all analyses.
    static PreservedAnalyses all() { return PreservedAnalyses(true); }

    // A pass that changed IR and invalidated everything.
    static PreservedAnalyses none() { return PreservedAnalyses(false); }

    // A pass that changed IR but explicitly preserved some analyses.
    template <typename AnalysisT>
    static PreservedAnalyses preserve() {
        PreservedAnalyses pa(false);
        pa.preserved_.push_back(&AnalysisT::ID);
        return pa;
    }

    template <typename AnalysisT>
    bool isPreserved() const {
        if (all_) return true;
        return isPreservedID(&AnalysisT::ID);
    }

    bool isPreservedID(const void* id) const {
        if (all_) return true;
        for (const void* pid : preserved_)
            if (pid == id) return true;
        return false;
    }

    bool isAll() const { return all_; }
    bool isInvalidated() const { return !all_; }

    // Intersection: if either says "nothing preserved", result is nothing preserved.
    void intersect(const PreservedAnalyses& other) {
        if (other.all_) return;          // other preserves all → keep our state
        if (all_) { all_ = false; preserved_ = other.preserved_; return; }
        // Both selective: keep only IDs present in both
        std::vector<const void*> common;
        for (const void* id : preserved_)
            for (const void* oid : other.preserved_)
                if (id == oid) { common.push_back(id); break; }
        preserved_ = std::move(common);
    }

private:
    explicit PreservedAnalyses(bool all) : all_(all) {}
    bool all_ = true;
    std::vector<const void*> preserved_;
};

// ==========================================================================
// PassInfoMixin — CRTP base providing static pass identity
// ==========================================================================
template <typename DerivedT>
struct PassInfoMixin {
    static void* ID() { static char id; return &id; }
    std::string name() const { return typeid(DerivedT).name(); }
};

// ==========================================================================
// Pass base classes (virtual dispatch for type-erased storage in PassManager)
// ==========================================================================
class FunctionPassBase {
public:
    virtual ~FunctionPassBase() = default;
    virtual const char* name() const = 0;
    virtual PreservedAnalyses runOnFunction(Function& f, AnalysisManager& am) = 0;
};

class ModulePassBase {
public:
    virtual ~ModulePassBase() = default;
    virtual const char* name() const = 0;
    virtual PreservedAnalyses runOnModule(Module& m, AnalysisManager& am) = 0;
};

// ==========================================================================
// Loop pass interface — operates on natural loops discovered by LoopInfo
// ==========================================================================
struct Loop;
class LoopPassBase {
public:
    virtual ~LoopPassBase() = default;
    virtual const char* name() const = 0;
    virtual PreservedAnalyses runOnLoop(Loop& L, AnalysisManager& am) = 0;
};

// ==========================================================================
// MachineFunction pass interface — operates on LIR MachineFunctions
// ==========================================================================
namespace lir { class MachineFunction; }
class MachineFunctionPassBase {
public:
    virtual ~MachineFunctionPassBase() = default;
    virtual const char* name() const = 0;
    virtual PreservedAnalyses runOnMachineFunction(lir::MachineFunction& mf, AnalysisManager& am) = 0;
};

// ==========================================================================
// Analysis base classes (unchanged CRTP pattern, add static ID)
// ==========================================================================
class FunctionAnalysisBase {
public:
    virtual ~FunctionAnalysisBase() = default;
    virtual const std::type_info& id() const = 0;
    virtual std::shared_ptr<void> run(Function& f, AnalysisManager& am) = 0;
};

class ModuleAnalysisBase {
public:
    virtual ~ModuleAnalysisBase() = default;
    virtual const std::type_info& id() const = 0;
    virtual std::shared_ptr<void> run(Module& m, AnalysisManager& am) = 0;
};

template <class Derived, class ResultT>
class FunctionAnalysis : public FunctionAnalysisBase {
public:
    using Result = ResultT;
    static const void* ID;  // Per-analysis identity for PreservedAnalyses
    const std::type_info& id() const override { return typeid(Derived); }
    std::shared_ptr<void> run(Function& f, AnalysisManager& am) override {
        return std::static_pointer_cast<void>(
            std::make_shared<ResultT>(static_cast<Derived*>(this)->runImpl(f, am)));
    }
};

template <class Derived, class ResultT>
const void* FunctionAnalysis<Derived, ResultT>::ID = nullptr;

template <class Derived, class ResultT>
class ModuleAnalysis : public ModuleAnalysisBase {
public:
    using Result = ResultT;
    static const void* ID;
    const std::type_info& id() const override { return typeid(Derived); }
    std::shared_ptr<void> run(Module& m, AnalysisManager& am) override {
        return std::static_pointer_cast<void>(
            std::make_shared<ResultT>(static_cast<Derived*>(this)->runImpl(m, am)));
    }
};

template <class Derived, class ResultT>
const void* ModuleAnalysis<Derived, ResultT>::ID = nullptr;

// ==========================================================================
// AnalysisInfoMixin — plan.md §4.1 alternative CRTP base for analyses
// ==========================================================================
template <typename DerivedT, typename IRUnitT>
struct AnalysisInfoMixin {
    static void* ID() { static char id; return &id; }
};

} } // namespace sycc::mir
