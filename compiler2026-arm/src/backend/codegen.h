#pragma once
#include <string>
#include <unordered_map>
#include "ir/hir.h"

namespace codegen {

class CodeGen {
    int nextOff = 0;
    bool optimizeMode = false;
    std::unordered_map<int, int> vrOff;
    std::unordered_map<int, int> allocaOff;
    // 寄存器分配暗示：vreg → 物理寄存器编号（-1 = 栈溢出）
    const std::unordered_map<int, int>* regHints_ = nullptr;
    // 跟踪当前值在哪个物理寄存器中
    mutable std::unordered_map<int, std::string> regCache_;
    // 跟踪哪些物理寄存器被占用
    mutable int regCacheClear_ = 0;

    int off(int vr) {
        if (vr <= 0) return -1;
        // 如果有寄存器分配，不分配栈槽（用寄存器）
        if (regHints_ && regHints_->count(vr) && regHints_->at(vr) >= 0) {
            return -2;  // 特殊标记：用寄存器
        }
        auto it = vrOff.find(vr);
        if (it != vrOff.end()) return it->second;
        int o = nextOff; nextOff += 8;
        vrOff[vr] = o;
        return o;
    }

public:
    explicit CodeGen(bool optimize = false) : optimizeMode(optimize) {}

    // 设置寄存器分配暗示
    void setRegHints(const std::unordered_map<int, int>* hints) {
        regHints_ = hints;
    }

    // 获取 VR 的物理寄存器名（如果有分配）
    const char* regFor(int vr) const {
        if (!regHints_) return nullptr;
        auto it = regHints_->find(vr);
        if (it == regHints_->end() || it->second < 0) return nullptr;
        int r = it->second;
        static char buf[8];
        snprintf(buf, sizeof(buf), "w%d", r);
        return buf;
    }

    // 检查 VR 是否应使用寄存器
    bool hasReg(int vr) const {
        return regHints_ && regHints_->count(vr) && regHints_->at(vr) >= 0;
    }

    std::string generate(hir::Module& mod);
};

} // namespace codegen
