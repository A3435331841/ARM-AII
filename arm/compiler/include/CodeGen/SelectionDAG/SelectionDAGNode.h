#pragma once

#include "MIR/MIR.h"
#include <cassert>
#include <cstdint>
#include <string>
#include <vector>

namespace sycc { namespace codegen {

// ==========================================================================
// SDNodeKind — architectural categories for DAG nodes.
// Values < 0: chain-producing nodes. Values > 0: value-producing nodes.
// ==========================================================================
enum class SDNodeKind {
    // Value nodes
    Constant,
    Register,
    FrameIndex,
    ADD, SUB, MUL, SDIV, SREM, NEG,
    SHL, ASHR, LSHR,
    AND, OR, XOR,
    FADD, FSUB, FMUL, FDIV,
    LOAD,
    ZEXT, TRUNC, SITOFP, FPTOST,
    ICMP, FCMP,
    SELECT,
    GEP,
    UNDEF,

    // Chain nodes
    EntryToken = -1,
    STORE = -2,
    BR = -3,
    BRCC = -4,
    RET = -5,
    CALL = -6,
    TokenFactor = -7,
    CopyToReg = -8,
    CopyFromReg = -9,
};

inline bool isChainNode(SDNodeKind k) { return static_cast<int>(k) < 0; }

// ==========================================================================
// SDValue — a reference to a specific result of an SDNode.
// ==========================================================================
class SDNode;
struct SDValue {
    SDNode* node = nullptr;
    unsigned resNo = 0;

    SDValue() = default;
    SDValue(SDNode* n, unsigned r) : node(n), resNo(r) {}

    bool isNull() const { return node == nullptr; }
};

// ==========================================================================
// SDNode — a node in the SelectionDAG.
// ==========================================================================
class SDNode {
public:
    SDNodeKind kind;
    std::vector<SDValue> operands;
    std::vector<int> valueTypes;  // one per result (mir::Type::kind() INT=0, FLOAT=1)
    SDValue chain;                // chain input (for chain nodes)
    SDValue glue;                 // glue input for tightly-coupled ops

    // For Constant nodes
    int64_t constInt = 0;
    // For Register/CopyFromReg nodes
    int vreg = -1;
    // For FrameIndex nodes
    int frameIdx = -1;
    // For ICmp/FCmp nodes (stores the mir::Op value, e.g. Op::ICmpEq)
    int cmpKind = 0;
    // For GEP nodes
    int gepElementSize = 0;
    // For BR/BRCC
    mir::BasicBlock* targetBB = nullptr;
    mir::BasicBlock* falseBB = nullptr;
    // For CALL
    std::string calleeName;
    // For LOAD/STORE
    int memOffset = 0;

    SDNode(SDNodeKind k) : kind(k) {}

    bool isChainNode() const { return codegen::isChainNode(kind); }

    std::string opcodeName() const;
};

} } // namespace sycc::codegen
