#pragma once
#include <string>
#include <unordered_map>
#include "../hir/hir.h"

namespace codegen {

class CodeGen {
    int nextOff = 0;
    bool optimizeMode = false;
    std::unordered_map<int, int> vrOff;
    std::unordered_map<int, int> allocaOff;
    int off(int vr) {
        if (vr <= 0) return -1;
        auto it = vrOff.find(vr);
        if (it != vrOff.end()) return it->second;
        int o = nextOff; nextOff += 8; // 8 bytes per slot
        vrOff[vr] = o;
        return o;
    }

public:
    explicit CodeGen(bool optimize = false) : optimizeMode(optimize) {}
    std::string generate(hir::Module& mod);
};

} // namespace codegen
