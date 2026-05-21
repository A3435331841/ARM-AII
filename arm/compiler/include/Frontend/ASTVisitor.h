#pragma once

namespace sycc {

class CompUnit;

template <class Derived>
class ASTVisitor {
public:
    void visitCompUnit(CompUnit&) {}
};

} // namespace sycc

