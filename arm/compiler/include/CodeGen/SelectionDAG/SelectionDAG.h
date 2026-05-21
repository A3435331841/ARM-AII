#pragma once

#include "CodeGen/SelectionDAG/SelectionDAGNode.h"
#include "Common/ADT.h"
#include "LIR/MachineModule.h"
#include <memory>
#include <vector>

namespace sycc { namespace codegen {

// ==========================================================================
// SelectionDAG — a real DAG of SDNodes with proper ownership, CSE, and
// chain/glue edge support.
// ==========================================================================
class SelectionDAG {
public:
    explicit SelectionDAG(mir::Module& module);

    mir::Module& module() const { return *module_; }

    // --- Node creation ---
    SDNode* getConstant(int64_t val, int type);
    SDNode* getRegister(int vreg, int type);
    SDNode* getFrameIndex(int idx);
    SDNode* getNode(SDNodeKind kind, int type,
                    std::vector<SDValue> operands = {},
                    SDValue chain = SDValue(),
                    SDValue glue = SDValue());
    SDNode* getLoad(int type, SDValue ptr, SDValue chain, int offset = 0);
    SDNode* getStore(SDValue val, SDValue ptr, SDValue chain, int offset = 0);
    SDNode* getUndef(int type);

    // Raw node addition (for control-flow nodes)
    SDNode* addNode(std::unique_ptr<SDNode> node);

    // Root management
    void setRoot(SDValue root) { root_ = root; }
    SDValue root() const { return root_; }
    SDNode* entryNode() const { return entry_; }

    // --- Accessors ---
    std::vector<std::unique_ptr<SDNode>>& nodes() { return nodes_; }
    size_t size() const { return nodes_.size(); }

    // LIR module (used for interop during lowering)
    void setLoweredModule(std::unique_ptr<lir::LModule> lowered) { lowered_ = std::move(lowered); }
    std::unique_ptr<lir::LModule> takeLoweredModule() { return std::move(lowered_); }

    void dump() const;

private:
    mir::Module* module_ = nullptr;
    std::vector<std::unique_ptr<SDNode>> nodes_;
    SDNode* entry_ = nullptr;  // EntryToken — start of execution
    SDValue root_;             // current chain root
    std::unique_ptr<lir::LModule> lowered_;
};

} } // namespace sycc::codegen
