#pragma once

#include "HIR/AffineMap.h"
#include "Transforms/Polyhedral/ScopInfo.h"
#include "MIR/MIR.h"
#include <vector>

namespace sycc { namespace mir {

// ==========================================================================
// IntegerSet — a set of affine constraints defining an iteration domain.
//   Used to represent: { [i,j,k] : 0 <= i < N and 0 <= j < M and 0 <= k < K }
// ==========================================================================
struct IntegerSet {
    std::vector<AffineConstraint> constraints;
    unsigned dimCount = 0;   // number of iteration dimensions
    unsigned symCount = 0;   // number of symbolic constants (e.g., N, M)

    bool isEmpty() const { return constraints.empty(); }
};

// ==========================================================================
// PolyhedralModel — complete polyhedral representation of a loop nest.
//   Holds SCoP info, integer sets for iteration domains, affine maps for
//   access functions, and scheduling decisions.
// ==========================================================================
class PolyhedralModel {
public:
    void addLoop(Loop* loop) { loops_.push_back(loop); }
    const std::vector<Loop*>& loops() const { return loops_; }

    void setScop(ScopInfo scop) { scop_ = std::move(scop); }
    const ScopInfo& scop() const { return scop_; }

    void setTripCount(int tripCount) { tripCount_ = tripCount; }
    int tripCount() const { return tripCount_; }

    void setTileSize(int tileSize) { tileSize_ = tileSize; }
    int tileSize() const { return tileSize_; }

    // New: IntegerSet for iteration domain
    void setDomain(IntegerSet dom) { domain_ = std::move(dom); }
    const IntegerSet& domain() const { return domain_; }

    // New: AffineMaps for memory access functions (one per array reference)
    void addAccessMap(hir::AffineMap map) { accessMaps_.push_back(std::move(map)); }
    const std::vector<hir::AffineMap>& accessMaps() const { return accessMaps_; }

    // New: schedule — permutation of loop levels
    void setSchedule(const std::vector<int>& perm) { schedule_ = perm; }
    const std::vector<int>& schedule() const { return schedule_; }

    // New: parallelism flags per loop level
    void setParallel(unsigned level) {
        if (level >= parallel_.size()) parallel_.resize(level + 1, false);
        parallel_[level] = true;
    }
    bool isParallel(unsigned level) const {
        return level < parallel_.size() && parallel_[level];
    }

private:
    ScopInfo scop_;
    std::vector<Loop*> loops_;
    int tripCount_ = 0;
    int tileSize_ = 1;
    IntegerSet domain_;
    std::vector<hir::AffineMap> accessMaps_;
    std::vector<int> schedule_;
    std::vector<bool> parallel_;
};

} } // namespace sycc::mir
