#pragma once

#include "MIR/MIR.h"
#include "PassManager/AnalysisManager.h"
#include <vector>

namespace sycc { namespace mir {

// ==========================================================================
// DependenceAnalysis — GCD and Banerjee-test-based dependence analysis
// between MIR instructions. Produces flow/anti/output classification with
// distance vectors for loop-carried dependences.
// ==========================================================================
class DependenceAnalysis {
public:
    struct DepResult {
        enum Kind { None, Flow, Anti, Output, Unknown };
        Kind kind = None;
        std::vector<int> distance; // distance vector per enclosing loop level
        bool isLoopCarried() const {
            for (int d : distance) if (d != 0) return true;
            return false;
        }
    };

    // Test whether instruction `a` depends on instruction `b`.
    DepResult depend(const Instruction* a, const Instruction* b,
                     const std::vector<Loop*>& enclosingLoops) const;

    // Conservative check (backward compat).
    bool mayDepend(const Instruction* a, const Instruction* b) const {
        if (!a || !b || a == b) return false;
        if (a->op() == Op::Call || b->op() == Op::Call) return true;
        if (a->op() == Op::Store || b->op() == Op::Store) return true;
        return a->op() == b->op() && a->operand(0) == b->operand(0);
    }

private:
    static int64_t gcd(int64_t a, int64_t b);
    static bool gcdTest(const std::vector<int64_t>& coeffs);
};

inline int64_t DependenceAnalysis::gcd(int64_t a, int64_t b) {
    a = std::abs(a); b = std::abs(b);
    while (b) { int64_t t = b; b = a % b; a = t; }
    return a;
}

inline bool DependenceAnalysis::gcdTest(const std::vector<int64_t>& coeffs) {
    if (coeffs.empty()) return false;
    int64_t g = 0;
    for (size_t i = 1; i < coeffs.size(); i++)
        if (coeffs[i] != 0)
            g = (g == 0) ? std::abs(coeffs[i]) : gcd(g, std::abs(coeffs[i]));
    if (g == 0) return coeffs[0] == 0;
    return coeffs[0] % g == 0;
}

class DependenceAnalysisPass : public FunctionAnalysis<DependenceAnalysisPass, DependenceAnalysis> {
public:
    DependenceAnalysis runImpl(Function& f, AnalysisManager& am);
};

} } // namespace sycc::mir
