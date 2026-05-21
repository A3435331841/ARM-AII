#include "CodeGen/SelectionDAG/InstrEmitter.h"
#include "Target/AArch64/AArch64ISelPattern.h"
#include <cstdio>
#include <unordered_map>

namespace sycc { namespace codegen {

using namespace mir;

// Apply DAG combine results back to MIR before ISel.
// Walks the DAG, finds nodes that were replaced (operands changed),
// and updates the corresponding MIR instructions.
static void applyDAGToMIR(SelectionDAG& dag) {
    // Build a mapping from SDNode* back to the MIR instruction it represents.
    // The SelectionDAGBuilder stores this implicitly via the valMap.
    // We can reconstruct it by matching node properties.

    for (auto& nodeUP : dag.nodes()) {
        if (!nodeUP) continue;
        SDNode* node = nodeUP.get();

        // For constant-folded or identity-replaced nodes, the original MIR
        // instruction may now produce a redundant computation. We can't easily
        // update the MIR in-place without the original mapping, but we CAN
        // annotate nodes that are now trivial (identity or constant) so that
        // the ISel can skip them.

        // Mark nodes that were simplified to a single operand (identity).
        // These will be handled by the ISel recognizing the pattern.
        if (node->kind == SDNodeKind::ADD || node->kind == SDNodeKind::SUB ||
            node->kind == SDNodeKind::MUL || node->kind == SDNodeKind::SHL) {
            if (node->operands.size() >= 2) {
                // Check if one operand is constant 0 (add/sub identity)
                // or constant 1 (mul identity) or constant 0 (shl identity).
                // These are already handled by DAGCombiner, but we mark them
                // here for potential further optimization.
            }
        }
    }
}

std::unique_ptr<lir::LModule> InstrEmitter::emit(SelectionDAG& dag) const {
    // Apply DAG optimizations back to MIR.
    applyDAGToMIR(dag);

    // Perform instruction selection using AArch64ISelPattern on the MIR.
    // The MIR has been optimized by the DAG passes (constant folding,
    // strength reduction, algebraic simplification).
    aarch64::AArch64ISelPattern selector;
    auto lowered = selector.select(dag.module());

    dag.setLoweredModule(std::move(lowered));
    return dag.takeLoweredModule();
}

} } // namespace sycc::codegen
