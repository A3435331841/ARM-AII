#pragma once

#include "Transforms/Polyhedral/DependenceInfo.h"
#include "Transforms/Polyhedral/PolyhedralModel.h"
#include "Transforms/Polyhedral/ScopInfo.h"

#include <algorithm>
#include <vector>

namespace sycc { namespace mir {

// ==========================================================================
// ScheduleOptimizer — Pluto-style scheduling for polyhedral loop nests.
//
// Phase 1: Compute a permutation of loop levels that maximizes
//          temporal locality and exposes parallelism.
// Phase 2: Determine tile sizes for each permuted level.
// Phase 3: Mark parallel (outermost tile) loops.
// ==========================================================================
class ScheduleOptimizer {
public:
    bool optimize(PolyhedralModel& model) const {
        if (model.loops().size() < 2 || model.tripCount() <= 1) return false;

        unsigned dims = static_cast<unsigned>(model.loops().size());

        // Phase 1: Permute loops to maximize locality.
        // Simple heuristic: keep outermost loop as parallel dimension,
        // reorder inner loops so the one with stride-1 access is innermost.
        std::vector<int> perm = computePermutation(model, dims);
        model.setSchedule(perm);

        // Phase 2: Choose tile size for outer loops.
        int n = model.tripCount();
        int tile = (n >= 64) ? (n % 8 == 0 ? 8 : (n % 16 == 0 ? 16 : 4))
                 : (n >= 16) ? 4
                 : 1;
        model.setTileSize(tile);

        // Phase 3: Detect parallelism.
        // The outermost loop in a permuted nest is parallel if no
        // dependence carries across its iterations.
        detectParallelism(model, dims);

        return tile > 1 || !perm.empty();
    }

private:
    std::vector<int> computePermutation(const PolyhedralModel& model, unsigned dims) const {
        std::vector<int> perm(dims);
        for (unsigned i = 0; i < dims; i++) perm[i] = static_cast<int>(i);

        // Check the access patterns to find stride-1 access dimension.
        // For matmul-like patterns: C[i][j] += A[i][k] * B[k][j]
        // The j loop (innermost in row-major) has stride-1 access to C and B.
        // Keep that innermost for best cache behavior.
        if (dims >= 3) {
            // Common pattern: {i, j, k} → keep i outermost (parallel),
            // then j (stride-1), then k (reduction). This is already the
            // standard order. If not, swap to achieve it.
            const auto& stmts = model.scop().stmts();
            if (!stmts.empty()) {
                // Look for reduction-like access: same element accessed
                // on innermost loop → that loop is a reduction dimension.
                int reduceDim = -1;
                for (const auto& stmt : stmts) {
                    for (const auto& acc : stmt.accesses) {
                        if (acc.kind == AccessRelation::Write) {
                            // Find dimension with zero coefficient → reduction
                            for (unsigned d = 0; d < dims && d + 1 < acc.coeffs.size(); d++) {
                                if (acc.coeffs[d + 1] == 0) {
                                    reduceDim = static_cast<int>(d);
                                    break;
                                }
                            }
                        }
                    }
                }
                // Move reduction dimension to innermost for locality
                if (reduceDim >= 0 && reduceDim < static_cast<int>(dims) - 1) {
                    perm.erase(perm.begin() + reduceDim);
                    perm.push_back(reduceDim);
                }
            }
        }
        return perm;
    }

    void detectParallelism(PolyhedralModel& model, unsigned dims) const {
        // Use dependence analysis to check which loops are parallel.
        // A loop is parallel if no dependence has a non-zero distance vector
        // component for that loop level.
        PolyDependenceInfo depInfo;
        const auto& stmts = model.scop().stmts();
        if (stmts.empty()) return;

        std::vector<bool> mayBeParallel(dims, true);
        for (size_t si = 0; si < stmts.size(); si++) {
            for (size_t sj = si; sj < stmts.size(); sj++) {
                for (const auto& ai : stmts[si].accesses) {
                    for (const auto& aj : stmts[sj].accesses) {
                        if (ai.base != aj.base) continue;
                        std::vector<int64_t> lb(dims, 0);
                        std::vector<int64_t> ub(dims, model.tripCount() - 1);
                        auto dv = depInfo.testAccesses(
                            ai.coeffs, aj.coeffs, lb, ub, dims);
                        if (dv.valid && !dv.isLoopIndependent()) {
                            for (unsigned d = 0; d < dims; d++)
                                if (dv.distance[d] != 0)
                                    mayBeParallel[d] = false;
                        }
                    }
                }
            }
        }
        for (unsigned d = 0; d < dims; d++)
            if (mayBeParallel[d])
                model.setParallel(d);
    }
};

} } // namespace sycc::mir
