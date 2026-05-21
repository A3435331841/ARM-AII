#pragma once

namespace ir {

enum class LayerKind {
    HIR,
    Loop,
    Affine,
    SCF,
    CF,
    LIR,
};

} // namespace ir
