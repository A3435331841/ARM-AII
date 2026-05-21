#pragma once

#include "MIR/MIRValue.h"

namespace sycc { namespace mir {

class User : public Value {
public:
    unsigned numOperands() const { return operands_.size(); }
    Value* operand(unsigned i) const { return operands_[i]; }
    void setOperand(unsigned i, Value* v);
    void appendOperand(Value* v);
    void dropOperand(unsigned i);
    void clearOperands();
    void abandonOperands();

protected:
    User(ValKind vk, Type* t) : Value(vk, t) {}
    ~User() override;
    SmallVector<Value*> operands_;
};

} } // namespace sycc::mir
