#pragma once

#include "MIR/MIRFunction.h"
#include <memory>
#include <string>
#include <vector>

namespace sycc { namespace mir {

class Module {
public:
    explicit Module(std::string nm) : name_(std::move(nm)) {}
    ~Module();
    const std::string& name() const { return name_; }
    Function* createFunction(std::string nm, Type* retTy);
    const std::vector<std::unique_ptr<Function>>& functions() const { return funcs_; }
    Function* getFunction(const std::string& n) const;
    GlobalVariable* createGlobal(std::string nm, Type* valueType, bool isConst);
    const std::vector<std::unique_ptr<GlobalVariable>>& globals() const { return globals_; }

private:
    std::string name_;
    std::vector<std::unique_ptr<Function>> funcs_;
    std::vector<std::unique_ptr<GlobalVariable>> globals_;
};

} } // namespace sycc::mir
