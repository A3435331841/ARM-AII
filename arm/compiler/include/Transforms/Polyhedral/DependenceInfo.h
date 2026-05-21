#pragma once

#include "Analysis/LoopInfo.h"
#include "MIR/MIR.h"
#include <algorithm>
#include <cstdlib>
#include <vector>

namespace sycc { namespace mir {

// ==========================================================================
// DependenceVector — result of a dependence test.
//   distance[d] = iteration difference along loop dimension d.
//   direction: + forward, - backward, 0 loop-independent.
// ==========================================================================
struct DependenceVector {
    enum Kind { Flow, Anti, Output, Unknown };
    Kind kind = Unknown;
    std::vector<int> distance;
    bool valid = false;
    bool isLoopIndependent() const {
        for (int d : distance) if (d != 0) return false;
        return true;
    }
};

// ==========================================================================
// PolyDependenceInfo — dependence analysis for polyhedral loop nests.
// Implements GCD test (exact for single-equation) and Banerjee test
// (bounds-based approximation for multi-dimensional).
// ==========================================================================
class PolyDependenceInfo {
public:
    DependenceVector testAccesses(const std::vector<int64_t>& srcCoeffs,
                                  const std::vector<int64_t>& dstCoeffs,
                                  const std::vector<int64_t>& lowerBounds,
                                  const std::vector<int64_t>& upperBounds,
                                  unsigned dims) const;

    bool hasLoopCarriedDependence(const Loop&) const { return false; }

    static bool gcdTest(const std::vector<int64_t>& coeffs);
    static bool banerjeeTest(const std::vector<int64_t>& src,
                             const std::vector<int64_t>& dst,
                             const std::vector<int64_t>& lower,
                             const std::vector<int64_t>& upper);

private:
    static int64_t gcd(int64_t a, int64_t b) {
        a = std::abs(a); b = std::abs(b);
        while (b) { int64_t t = b; b = a % b; a = t; }
        return a;
    }
};

inline DependenceVector PolyDependenceInfo::testAccesses(
    const std::vector<int64_t>& srcCoeffs,
    const std::vector<int64_t>& dstCoeffs,
    const std::vector<int64_t>& lowerBounds,
    const std::vector<int64_t>& upperBounds,
    unsigned dims) const {
    DependenceVector dv;
    if (srcCoeffs.size() < dims + 1 || dstCoeffs.size() < dims + 1) return dv;

    std::vector<int64_t> diff(dims + 1);
    for (unsigned i = 0; i <= dims; i++)
        diff[i] = dstCoeffs[i] - srcCoeffs[i];

    // GCD test for feasibility
    if (gcdTest(diff)) {
        dv.valid = true;
        dv.distance.resize(dims, 0);
        for (unsigned d = 0; d < dims; d++)
            if (diff[d + 1] != 0)
                dv.distance[d] = static_cast<int>(-diff[0] / diff[d + 1]);
        dv.kind = DependenceVector::Flow;
    }
    return dv;
}

inline bool PolyDependenceInfo::gcdTest(const std::vector<int64_t>& coeffs) {
    if (coeffs.empty()) return false;
    int64_t g = 0;
    for (size_t i = 1; i < coeffs.size(); i++)
        if (coeffs[i] != 0)
            g = (g == 0) ? std::abs(coeffs[i]) : gcd(g, std::abs(coeffs[i]));
    if (g == 0) return coeffs[0] == 0;
    return coeffs[0] % g == 0;
}

inline bool PolyDependenceInfo::banerjeeTest(
    const std::vector<int64_t>& src, const std::vector<int64_t>& dst,
    const std::vector<int64_t>& lower, const std::vector<int64_t>& upper) {
    if (src.size() != dst.size()) return false;
    size_t n = std::min({src.size(), dst.size(), lower.size(), upper.size()});
    if (n < 2) return false;
    int64_t lo = src[0] - dst[0];
    int64_t hi = lo;
    for (size_t i = 1; i < n; i++) {
        int64_t c = src[i] - dst[i];
        if (c > 0) { lo += c * lower[i - 1]; hi += c * upper[i - 1]; }
        else       { lo += c * upper[i - 1]; hi += c * lower[i - 1]; }
    }
    return lo <= 0 && 0 <= hi;
}

} } // namespace sycc::mir
