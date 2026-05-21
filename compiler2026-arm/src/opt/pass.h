#pragma once
#include <string>
#include <vector>
#include <cstdint>
#include <memory>
#include <unordered_map>
#include <unordered_set>
#include <variant>
#include <functional>

// ============================================================
// 分析系统
// ============================================================

enum class AnalysisKey {
    None = 0,
    CFG = 1 << 0,
    DominatorTree = 1 << 1,
    LoopInfo = 1 << 2,
    UseCount = 1 << 3,
    AliasAnalysis = 1 << 4,
    SCEV = 1 << 5,
    MemorySSA = 1 << 6,
    Dependence = 1 << 7,
    ValueRange = 1 << 8,
    BlockFrequency = 1 << 9,
};

inline AnalysisKey operator|(AnalysisKey a, AnalysisKey b) {
    return static_cast<AnalysisKey>(static_cast<int>(a) | static_cast<int>(b));
}
inline AnalysisKey operator&(AnalysisKey a, AnalysisKey b) {
    return static_cast<AnalysisKey>(static_cast<int>(a) & static_cast<int>(b));
}
inline bool hasFlag(AnalysisKey val, AnalysisKey flag) {
    return (static_cast<int>(val) & static_cast<int>(flag)) != 0;
}

// ============================================================
// Pass 基类
// ============================================================

class AnalysisManager;
namespace hir { struct Function; struct Module; }

class Pass {
public:
    virtual ~Pass() = default;
    virtual std::string name() const = 0;
    virtual AnalysisKey requires() const { return AnalysisKey::None; }
    virtual AnalysisKey invalidates() const { return AnalysisKey::None; }
    virtual bool run(hir::Module& mod, AnalysisManager& am) { (void)mod; (void)am; return false; }
    virtual bool run(hir::Function& func, AnalysisManager& am) { (void)func; (void)am; return false; }
};

// ============================================================
// REGISTER_PASS 宏
// ============================================================

using PassCreator = std::function<std::unique_ptr<Pass>()>;

struct PassRegistry {
    static PassRegistry& instance() {
        static PassRegistry reg;
        return reg;
    }
    void registerPass(const std::string& name, PassCreator creator) {
        creators_[name] = std::move(creator);
    }
    std::unique_ptr<Pass> create(const std::string& name) const {
        auto it = creators_.find(name);
        if (it != creators_.end()) return it->second();
        return nullptr;
    }
    const auto& creators() const { return creators_; }
private:
    std::unordered_map<std::string, PassCreator> creators_;
};

#define REGISTER_PASS(PassClass) \
    static bool _reg_##PassClass = [] { \
        PassRegistry::instance().registerPass( \
            #PassClass, []{ return std::make_unique<PassClass>(); }); \
        return true; \
    }()

// ============================================================
// Pass 管理器
// ============================================================

class PassManager {
public:
    void addPass(std::unique_ptr<Pass> pass);
    void runPipeline(hir::Module& mod);

private:
    std::vector<std::unique_ptr<Pass>> passes_;
};
