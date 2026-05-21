#pragma once

#include <string>
#include <unordered_map>

namespace sycc { namespace mir {

// ==========================================================================
// PassRegistry — maps pass names to their PassInfoMixin::ID() for
// dynamic pass lookup and pipeline construction by name.
// ==========================================================================
class PassRegistry {
public:
    void add(const std::string& name, void* passID) {
        entries_[name] = passID;
    }

    bool contains(const std::string& name) const {
        return entries_.count(name) != 0;
    }

    void* lookup(const std::string& name) const {
        auto it = entries_.find(name);
        return it != entries_.end() ? it->second : nullptr;
    }

    static PassRegistry& instance() {
        static PassRegistry reg;
        return reg;
    }

private:
    std::unordered_map<std::string, void*> entries_;
};

} } // namespace sycc::mir
