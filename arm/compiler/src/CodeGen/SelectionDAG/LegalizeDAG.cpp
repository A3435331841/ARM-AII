#include "CodeGen/SelectionDAG/LegalizeDAG.h"

namespace sycc { namespace codegen {

// Type legalization for AArch64.
// Legal types: i32 (0), f32 (1). i64 is handled via i32 pairs.
// Illegal types: i1, i8, i16 → promote to i32.
// All nodes with illegal result types get their types promoted.

static bool isLegalType(int ty) {
    return ty == 0 || ty == 1; // i32 or f32
}

static int promoteType(int ty) {
    // i1, i8, i16, and any unknown integer type → i32
    if (ty >= 0 && ty <= 1) return ty; // already legal
    return 0; // promote to i32
}

bool LegalizeDAG::run(SelectionDAG& dag) const {
    bool changed = false;

    // Phase 1: Type legalization — promote illegal result types.
    for (auto& nodeUP : dag.nodes()) {
        if (!nodeUP) continue;
        SDNode* node = nodeUP.get();

        for (size_t i = 0; i < node->valueTypes.size(); ++i) {
            int ty = node->valueTypes[i];
            if (!isLegalType(ty)) {
                node->valueTypes[i] = promoteType(ty);
                changed = true;
            }
        }
    }

    // Phase 2: Operation legalization — expand unsupported operations.
    for (auto& nodeUP : dag.nodes()) {
        if (!nodeUP) continue;
        SDNode* node = nodeUP.get();

        switch (node->kind) {
        // NEG is not directly supported on AArch64 for integer.
        // NEG X → SUB 0, X
        case SDNodeKind::NEG: {
            if (!node->operands.empty()) {
                int ty = node->valueTypes.empty() ? 0 : node->valueTypes[0];
                auto* zero = dag.getConstant(0, ty);
                node->kind = SDNodeKind::SUB;
                node->operands.insert(node->operands.begin(), SDValue(zero, 0));
                changed = true;
            }
            break;
        }
        // SREM is not directly supported on AArch64.
        // SREM A, B → SUB A, MUL(SDIV(A, B), B)
        // For now, keep it as-is; AArch64ISelPattern handles it via SDIV+MSUB.
        case SDNodeKind::SREM:
            break;

        // ASHR/LSHR with shift amount >= 32 is undefined behavior for i32.
        // Clamp the shift amount to 31.
        case SDNodeKind::SHL:
        case SDNodeKind::ASHR:
        case SDNodeKind::LSHR: {
            if (node->operands.size() >= 2) {
                auto* amtNode = node->operands[1].node;
                if (amtNode && amtNode->kind == SDNodeKind::Constant) {
                    if (amtNode->constInt >= 32) {
                        amtNode->constInt = 31; // clamp
                        changed = true;
                    }
                }
            }
            break;
        }
        default:
            break;
        }
    }

    return changed;
}

} } // namespace sycc::codegen
