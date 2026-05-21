#pragma once

#include "MIR/MIRInstruction.h"

namespace sycc { namespace mir {

class Function;

class BasicBlock : public Value {
public:
    BasicBlock(Function* f, std::string nm)
        : Value(ValKind::BasicBlock, Type::getVoid()), parent_(f) {
        name_ = std::move(nm);
    }
    Function* parent() const { return parent_; }
    Instruction* first() const { return first_; }
    Instruction* last() const { return last_; }
    Instruction* terminator() const { return (last_ && last_->isTerminator()) ? last_ : nullptr; }
    bool empty() const { return first_ == nullptr; }

    void append(Instruction* i);
    void prepend(Instruction* i);
    void insertBefore(Instruction* before, Instruction* i);
    void insertAfter(Instruction* after, Instruction* i);
    void removeInst(Instruction* i);

    SmallVector<BasicBlock*> successors() const;
    SmallVector<BasicBlock*> predecessors() const;

    static bool classof(const Value* v) { return v->vkind() == ValKind::BasicBlock; }

private:
    Function* parent_;
    Instruction* first_ = nullptr;
    Instruction* last_ = nullptr;
    friend class Function;
};

} } // namespace sycc::mir
