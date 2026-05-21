#include "CodeGen/SelectionDAG/DAGCombiner.h"
#include <unordered_set>

namespace sycc { namespace codegen {

static bool isConstant(SDNode* n, int64_t* out = nullptr) {
    if (n && n->kind == SDNodeKind::Constant) {
        if (out) *out = n->constInt;
        return true;
    }
    if (n && n->kind == SDNodeKind::UNDEF) {
        if (out) *out = 0;
        return true;
    }
    return false;
}

bool DAGCombiner::run(SelectionDAG& dag) const {
    bool changed = false;
    std::unordered_set<size_t> worklist;
    for (size_t i = 0; i < dag.size(); ++i) worklist.insert(i);

    auto tryReplace = [&](SDNode* old, SDNode* replacement) -> bool {
        if (old == replacement) return false;
        bool localChanged = false;
        for (auto& n : dag.nodes()) {
            for (auto& op : n->operands) {
                if (op.node == old) { op.node = replacement; localChanged = true; }
            }
            if (n->chain.node == old) { n->chain.node = replacement; localChanged = true; }
            if (n->glue.node == old) { n->glue.node = replacement; localChanged = true; }
        }
        return localChanged;
    };

    while (!worklist.empty()) {
        auto it = worklist.begin();
        size_t idx = *it;
        worklist.erase(it);

        if (idx >= dag.size()) continue;
        auto& nodeUP = dag.nodes()[idx];
        SDNode* node = nodeUP.get();
        if (!node) continue;

        switch (node->kind) {
        // --- Binary arithmetic + bitwise ops ---
        case SDNodeKind::ADD: case SDNodeKind::SUB:
        case SDNodeKind::MUL:
        case SDNodeKind::AND: case SDNodeKind::OR: case SDNodeKind::XOR: {
            if (node->operands.size() < 2) break;
            int64_t lv = 0, rv = 0;
            bool lhsConst = isConstant(node->operands[0].node, &lv);
            bool rhsConst = isConstant(node->operands[1].node, &rv);
            int ty = node->valueTypes.empty() ? 0 : node->valueTypes[0];

            // Constant folding
            if (lhsConst && rhsConst) {
                int64_t result = 0;
                switch (node->kind) {
                    case SDNodeKind::ADD: result = lv + rv; break;
                    case SDNodeKind::SUB: result = lv - rv; break;
                    case SDNodeKind::MUL: result = lv * rv; break;
                    case SDNodeKind::AND: result = lv & rv; break;
                    case SDNodeKind::OR:  result = lv | rv; break;
                    case SDNodeKind::XOR: result = lv ^ rv; break;
                    default: break;
                }
                auto* folded = dag.getConstant(result, ty);
                if (tryReplace(node, folded)) { changed = true; break; }
            }

            // Identity: add/sub X,0 → X
            if ((node->kind == SDNodeKind::ADD || node->kind == SDNodeKind::SUB) &&
                rhsConst && rv == 0) {
                if (tryReplace(node, node->operands[0].node)) changed = true;
            }
            // Identity: add 0,X → X
            if (node->kind == SDNodeKind::ADD && lhsConst && lv == 0) {
                if (tryReplace(node, node->operands[1].node)) changed = true;
            }
            // Identity: mul X,1 → X
            if (node->kind == SDNodeKind::MUL && rhsConst && rv == 1) {
                if (tryReplace(node, node->operands[0].node)) changed = true;
            }
            // Identity: mul X,0 → 0
            if (node->kind == SDNodeKind::MUL && rhsConst && rv == 0) {
                if (tryReplace(node, dag.getConstant(0, ty))) changed = true;
            }
            // Strength reduction: mul X, pow2 → shl X, log2(pow2)
            if (node->kind == SDNodeKind::MUL && rhsConst && rv > 1 && (rv & (rv - 1)) == 0) {
                int shift = 0;
                int64_t v = rv;
                while (v > 1) { v >>= 1; shift++; }
                auto* shiftAmt = dag.getConstant(shift, ty);
                auto* base = node->operands[0].node;
                // Replace mul with shl in-place
                node->kind = SDNodeKind::SHL;
                node->operands[1].node = shiftAmt;
                node->operands[0].node = base;
                changed = true;
            }
            // Algebraic reassociation: add (add X, c1), c2 → add X, c1+c2
            if (node->kind == SDNodeKind::ADD && rhsConst &&
                node->operands[0].node && node->operands[0].node->kind == SDNodeKind::ADD &&
                node->operands[0].node->operands.size() >= 2) {
                int64_t c1;
                if (isConstant(node->operands[0].node->operands[1].node, &c1)) {
                    node->operands[0].node = node->operands[0].node->operands[0].node;
                    node->operands[1].node = dag.getConstant(c1 + rv, ty);
                    changed = true;
                }
            }
            // Sub from self: sub X, X → 0
            if (node->kind == SDNodeKind::SUB &&
                node->operands[0].node == node->operands[1].node) {
                if (tryReplace(node, dag.getConstant(0, ty))) changed = true;
            }

            // --- Bitwise simplifications ---
            if (node->kind == SDNodeKind::AND) {
                // and X, 0 → 0;  and 0, X → 0
                if ((rhsConst && rv == 0) || (lhsConst && lv == 0)) {
                    if (tryReplace(node, dag.getConstant(0, ty))) changed = true;
                }
            }
            if (node->kind == SDNodeKind::OR) {
                // or X, 0 → X;  or 0, X → X
                if (rhsConst && rv == 0) {
                    if (tryReplace(node, node->operands[0].node)) changed = true;
                } else if (lhsConst && lv == 0) {
                    if (tryReplace(node, node->operands[1].node)) changed = true;
                }
            }
            if (node->kind == SDNodeKind::XOR) {
                // xor X, X → 0
                if (node->operands[0].node == node->operands[1].node) {
                    if (tryReplace(node, dag.getConstant(0, ty))) changed = true;
                }
            }
            break;
        }
        case SDNodeKind::SHL: {
            if (node->operands.size() < 2) break;
            int64_t rv;
            int ty = node->valueTypes.empty() ? 0 : node->valueTypes[0];
            (void)ty;
            // shl X, 0 → X
            if (isConstant(node->operands[1].node, &rv) && rv == 0) {
                if (tryReplace(node, node->operands[0].node)) changed = true;
            }
            // shl (shl X, c1), c2 → shl X, c1+c2
            if (node->operands[0].node &&
                node->operands[0].node->kind == SDNodeKind::SHL &&
                node->operands[0].node->operands.size() >= 2) {
                int64_t c1, c2;
                if (isConstant(node->operands[0].node->operands[1].node, &c1) &&
                    isConstant(node->operands[1].node, &c2) &&
                    c1 + c2 < 64) {
                    SDNode* base = node->operands[0].node->operands[0].node;
                    node->operands[0].node = base;
                    node->operands[1].node = dag.getConstant(c1 + c2, 0);
                    changed = true;
                }
            }
            break;
        }
        case SDNodeKind::SDIV: {
            if (node->operands.size() < 2) break;
            int64_t rv;
            // sdiv X, 1 → X
            if (isConstant(node->operands[1].node, &rv) && rv == 1) {
                if (tryReplace(node, node->operands[0].node)) changed = true;
            }
            break;
        }
        case SDNodeKind::SELECT: {
            if (node->operands.size() < 3) break;
            int64_t cv;
            if (isConstant(node->operands[0].node, &cv)) {
                SDNode* replacement = cv ? node->operands[1].node : node->operands[2].node;
                if (tryReplace(node, replacement)) changed = true;
            }
            if (node->operands[1].node == node->operands[2].node) {
                if (tryReplace(node, node->operands[1].node)) changed = true;
            }
            break;
        }
        // Load-after-store forwarding
        case SDNodeKind::LOAD: {
            for (size_t j = 0; j < idx; ++j) {
                auto& prevUP = dag.nodes()[j];
                if (!prevUP || prevUP->kind != SDNodeKind::STORE) continue;
                if (prevUP->operands.size() >= 2 && !node->operands.empty() &&
                    prevUP->operands[1].node == node->operands[0].node &&
                    prevUP->memOffset == node->memOffset) {
                    if (tryReplace(node, prevUP->operands[0].node))
                        changed = true;
                    break;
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
