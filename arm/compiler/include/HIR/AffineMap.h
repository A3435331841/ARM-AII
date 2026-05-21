#pragma once

#include "HIR/AffineExpr.h"
#include <vector>

namespace sycc { namespace hir {

// Affine map: maps N-dimensional domain indices to M-dimensional results.
// Each result is an AffineExpr over the domain dimensions and symbols.
// Example: (d0, d1) -> (d0, d1 + 4) is a 2-input, 2-output map.
class AffineMap {
public:
    AffineMap() = default;

    AffineMap(unsigned dimCount, unsigned symCount,
              std::vector<const AffineExpr*> results)
        : dimCount_(dimCount), symCount_(symCount),
          results_(std::move(results)) {}

    unsigned numDims() const { return dimCount_; }
    unsigned numSymbols() const { return symCount_; }
    unsigned numResults() const { return static_cast<unsigned>(results_.size()); }

    const std::vector<const AffineExpr*>& results() const { return results_; }
    const AffineExpr* result(unsigned i) const {
        return i < results_.size() ? results_[i] : nullptr;
    }

    // Compose: `this(map(...))`.
    // this: (d0,...,dM) -> (r0,...,rN), other: (e0,...,eK) -> (t0,...,tM)
    // Returns: (e0,...,eK) -> (r0[t_i/d_i],...,rN[t_i/d_i])
    AffineMap compose(const AffineMap& other) const;

    // Check if this is the identity map: dimCount == numResults &&
    // result[i] == d_i for all i.
    bool isIdentity() const;

    // Check if this is a permutation: numResults == dimCount and
    // each result is exactly a single dimension id (no shift/scale).
    bool isPermutation() const;

    // Check if this is a projection: numResults < dimCount and
    // each result is a single dimension id.
    bool isProjection() const;

    // Add a result expression (simple accessor for builder).
    void addResult(const AffineExpr* expr) { results_.push_back(expr); }

    // Serialize as string.
    std::string toString() const;

private:
    unsigned dimCount_ = 0;
    unsigned symCount_ = 0;
    std::vector<const AffineExpr*> results_;
};

} } // namespace sycc::hir
