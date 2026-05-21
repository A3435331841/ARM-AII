#include "CodeGen/SelectionDAG/SelectionDAG.h"
#include <cstdio>

namespace sycc { namespace codegen {

SelectionDAG::SelectionDAG(mir::Module& module) : module_(&module) {
    auto* e = new SDNode(SDNodeKind::EntryToken);
    e->valueTypes.push_back(-1);  // MVT::Other
    entry_ = addNode(std::unique_ptr<SDNode>(e));
    root_ = SDValue(entry_, 0);
}

SDNode* SelectionDAG::addNode(std::unique_ptr<SDNode> node) {
    SDNode* raw = node.get();
    nodes_.push_back(std::move(node));
    return raw;
}

SDNode* SelectionDAG::getConstant(int64_t val, int type) {
    auto* n = new SDNode(SDNodeKind::Constant);
    n->constInt = val;
    n->valueTypes.push_back(type);
    return addNode(std::unique_ptr<SDNode>(n));
}

SDNode* SelectionDAG::getRegister(int vreg, int type) {
    auto* n = new SDNode(SDNodeKind::Register);
    n->vreg = vreg;
    n->valueTypes.push_back(type);
    return addNode(std::unique_ptr<SDNode>(n));
}

SDNode* SelectionDAG::getFrameIndex(int idx) {
    auto* n = new SDNode(SDNodeKind::FrameIndex);
    n->frameIdx = idx;
    n->valueTypes.push_back(0);
    return addNode(std::unique_ptr<SDNode>(n));
}

SDNode* SelectionDAG::getNode(SDNodeKind kind, int type,
                               std::vector<SDValue> operands,
                               SDValue chain, SDValue glue) {
    auto* n = new SDNode(kind);
    n->valueTypes.push_back(type);
    n->operands = std::move(operands);
    n->chain = chain;
    n->glue = glue;
    return addNode(std::unique_ptr<SDNode>(n));
}

SDNode* SelectionDAG::getLoad(int type, SDValue ptr, SDValue chain, int offset) {
    auto* n = new SDNode(SDNodeKind::LOAD);
    n->valueTypes.push_back(type);
    n->operands.push_back(ptr);
    n->chain = chain;
    n->memOffset = offset;
    return addNode(std::unique_ptr<SDNode>(n));
}

SDNode* SelectionDAG::getStore(SDValue val, SDValue ptr, SDValue chain, int offset) {
    auto* n = new SDNode(SDNodeKind::STORE);
    n->valueTypes.push_back(-1);
    n->operands.push_back(val);
    n->operands.push_back(ptr);
    n->chain = chain;
    n->memOffset = offset;
    return addNode(std::unique_ptr<SDNode>(n));
}

SDNode* SelectionDAG::getUndef(int type) {
    auto* n = new SDNode(SDNodeKind::UNDEF);
    n->valueTypes.push_back(type);
    return addNode(std::unique_ptr<SDNode>(n));
}

static const char* kindName(SDNodeKind k) {
    switch (k) {
        case SDNodeKind::Constant:    return "Constant";
        case SDNodeKind::Register:    return "Register";
        case SDNodeKind::FrameIndex:  return "FrameIndex";
        case SDNodeKind::ADD: return "ADD";   case SDNodeKind::SUB: return "SUB";
        case SDNodeKind::MUL: return "MUL";   case SDNodeKind::SDIV: return "SDIV";
        case SDNodeKind::SREM: return "SREM";   case SDNodeKind::NEG: return "NEG";
        case SDNodeKind::SHL: return "SHL";   case SDNodeKind::ASHR: return "ASHR";
        case SDNodeKind::LSHR: return "LSHR";
        case SDNodeKind::AND: return "AND";   case SDNodeKind::OR: return "OR";
        case SDNodeKind::XOR: return "XOR";
        case SDNodeKind::FADD: return "FADD"; case SDNodeKind::FSUB: return "FSUB";
        case SDNodeKind::FMUL: return "FMUL"; case SDNodeKind::FDIV: return "FDIV";
        case SDNodeKind::LOAD:  return "LOAD";  case SDNodeKind::STORE: return "STORE";
        case SDNodeKind::BR:    return "BR";    case SDNodeKind::BRCC: return "BRCC";
        case SDNodeKind::RET:   return "RET";   case SDNodeKind::CALL: return "CALL";
        case SDNodeKind::ZEXT:  return "ZEXT";  case SDNodeKind::TRUNC: return "TRUNC";
        case SDNodeKind::SITOFP: return "SITOFP"; case SDNodeKind::FPTOST: return "FPTOST";
        case SDNodeKind::ICMP:  return "ICMP";  case SDNodeKind::FCMP: return "FCMP";
        case SDNodeKind::SELECT: return "SELECT";
        case SDNodeKind::GEP:   return "GEP";
        case SDNodeKind::EntryToken:   return "EntryToken";
        case SDNodeKind::TokenFactor:  return "TokenFactor";
        case SDNodeKind::CopyToReg:    return "CopyToReg";
        case SDNodeKind::CopyFromReg:  return "CopyFromReg";
        case SDNodeKind::UNDEF: return "UNDEF";
    }
    return "?";
}

std::string SDNode::opcodeName() const { return kindName(kind); }

void SelectionDAG::dump() const {
    std::fprintf(stderr, "=== SelectionDAG (%zu nodes) ===\n", nodes_.size());
    for (size_t i = 0; i < nodes_.size(); ++i) {
        auto& n = nodes_[i];
        std::fprintf(stderr, "  [%zu] %s", i, kindName(n->kind));
        if (!n->valueTypes.empty() && n->valueTypes[0] >= 0)
            std::fprintf(stderr, " ty=%d", n->valueTypes[0]);
        if (n->kind == SDNodeKind::Constant)
            std::fprintf(stderr, " val=%ld", n->constInt);
        if (n->vreg >= 0)
            std::fprintf(stderr, " vreg=%d", n->vreg);
        if (!n->operands.empty()) {
            std::fprintf(stderr, " ops=[");
            for (size_t j = 0; j < n->operands.size(); ++j) {
                if (j) std::fprintf(stderr, ",");
                auto& op = n->operands[j];
                int opIdx = -1;
                for (size_t k = 0; k < nodes_.size(); ++k)
                    if (nodes_[k].get() == op.node) { opIdx = (int)k; break; }
                std::fprintf(stderr, "#%d.%u", opIdx, op.resNo);
            }
            std::fprintf(stderr, "]");
        }
        if (!n->chain.isNull()) {
            int ci = -1;
            for (size_t k = 0; k < nodes_.size(); ++k)
                if (nodes_[k].get() == n->chain.node) { ci = (int)k; break; }
            std::fprintf(stderr, " chain=#%d", ci);
        }
        std::fprintf(stderr, "\n");
    }
}

} } // namespace sycc::codegen
