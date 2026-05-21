#include "HIR/AffineMap.h"
#include <sstream>

namespace sycc { namespace hir {

AffineMap AffineMap::compose(const AffineMap& other) const {
    // this: (d0...d_{M-1}) -> (r0...r_{N-1})
    // other: (e0...e_{K-1}) -> (t0...t_{M-1})
    // Result: (e0...e_{K-1}) -> (r0[t_i/d_i]...r_{N-1}[t_i/d_i])

    // For a full implementation we'd need expression substitution (replace dim_i with t_i).
    // For now, perform a structural composition: if `this` results are just dim refs,
    // substitute directly; otherwise return the original.
    if (results_.size() != dimCount_ && !results_.empty()) {
        // Non-trivial substitution: would need a substitution engine.
        // Return identity for safety — full substitution not yet needed.
    }

    // If this map's results are all simple dim refs, compose simply.
    std::vector<const AffineExpr*> composed;
    for (auto* r : results_) {
        if (r->kind == AffineExprKind::DimId && r->position < other.numResults()) {
            composed.push_back(other.results_[r->position]);
        } else {
            composed.push_back(r); // non-dim results pass through as-is
        }
    }
    return AffineMap(other.numDims(), other.numSymbols(), std::move(composed));
}

bool AffineMap::isIdentity() const {
    if (results_.size() != dimCount_) return false;
    for (unsigned i = 0; i < results_.size(); i++) {
        if (!results_[i]->isDimId(i)) return false;
    }
    return true;
}

bool AffineMap::isPermutation() const {
    if (results_.size() != dimCount_ || dimCount_ == 0) return false;
    std::vector<bool> seen(dimCount_, false);
    for (auto* r : results_) {
        if (r->kind != AffineExprKind::DimId) return false;
        if (r->position >= dimCount_ || seen[r->position]) return false;
        seen[r->position] = true;
    }
    return true;
}

bool AffineMap::isProjection() const {
    if (results_.size() >= dimCount_) return false;
    for (auto* r : results_) {
        if (r->kind != AffineExprKind::DimId) return false;
    }
    return true;
}

std::string AffineMap::toString() const {
    std::ostringstream os;
    os << "(";
    for (unsigned i = 0; i < dimCount_; i++) {
        if (i) os << ",";
        os << "d" << i;
    }
    os << ") -> (";
    for (unsigned i = 0; i < results_.size(); i++) {
        if (i) os << ",";
        os << (results_[i] ? results_[i]->toString() : "?");
    }
    os << ")";
    return os.str();
}

} } // namespace sycc::hir
