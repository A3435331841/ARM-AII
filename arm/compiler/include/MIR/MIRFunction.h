#pragma once

#include "MIR/MIRBasicBlock.h"
#include <memory>
#include <string>
#include <vector>

namespace sycc { namespace mir {

class Module;

class Function {
public:
    Function(Module* p, std::string nm, Type* retTy)
        : parent_(p), name_(std::move(nm)), retTy_(retTy) {}
    ~Function();

    Module* parent() const { return parent_; }
    const std::string& name() const { return name_; }
    Type* returnType() const { return retTy_; }

    void addArg(Type* t) { args_.emplace_back(new Argument(t, this, args_.size())); }
    const std::vector<std::unique_ptr<Argument>>& args() const { return args_; }

    bool isDeclaration() const { return blocks_.empty(); }
    BasicBlock* createBlock(std::string nm);
    BasicBlock* createBlockFront(std::string nm);
    void eraseBlock(BasicBlock* bb);
    const std::vector<std::unique_ptr<BasicBlock>>& blocks() const { return blocks_; }
    BasicBlock* entry() const { return blocks_.empty() ? nullptr : blocks_.front().get(); }
    void trackInst(Instruction* i) { insts_.emplace_back(i); }
    unsigned freshId() { return nextId_++; }
    void verify() const;

private:
    Module* parent_;
    std::string name_;
    Type* retTy_;
    std::vector<std::unique_ptr<Argument>> args_;
    std::vector<std::unique_ptr<BasicBlock>> blocks_;
    std::vector<std::unique_ptr<Instruction>> insts_;
    unsigned nextId_ = 0;
};

} } // namespace sycc::mir
