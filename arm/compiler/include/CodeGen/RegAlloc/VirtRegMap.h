#pragma once

#include <string>
#include <unordered_map>

namespace sycc { namespace codegen {

class VirtRegMap {
public:
    void assign(int vreg, std::string phys) { mapping_[vreg] = std::move(phys); }
    const std::string* lookup(int vreg) const {
        auto it = mapping_.find(vreg);
        return it == mapping_.end() ? nullptr : &it->second;
    }

private:
    std::unordered_map<int, std::string> mapping_;
};

} } // namespace sycc::codegen
