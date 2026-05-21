#pragma once

#include "LIR/MachineOperand.h"
#include <string>
#include <vector>
#include <unordered_map>

namespace sycc { namespace aarch64 {

class AArch64RegisterInfo {
public:
    // --- Register class info ---
    std::vector<lir::LRegClass> regClasses() const {
        return {lir::LRegClass::GPR32, lir::LRegClass::GPR64,
                lir::LRegClass::FPR32, lir::LRegClass::FPR64};
    }

    // --- Caller-saved (argument + scratch) ---
    std::vector<std::string> intCallerSaved() const {
        return {"x0", "x1", "x2", "x3", "x4", "x5", "x6", "x7",
                "x9", "x10", "x11", "x12", "x13", "x14", "x15"};
    }

    std::vector<std::string> intCalleeSaved() const {
        return {"x19", "x20", "x21", "x22", "x23", "x24", "x25", "x26", "x27", "x28"};
    }

    std::vector<std::string> floatCallerSaved() const {
        return {"s0", "s1", "s2", "s3", "s4", "s5", "s6", "s7",
                "s16", "s17", "s18", "s19", "s20", "s21"};
    }

    std::vector<std::string> floatCalleeSaved() const {
        return {"s8", "s9", "s10", "s11", "s12", "s13", "s14", "s15"};
    }

    // All usable GPRs in allocation order (prefer caller-saved first for short lives)
    std::vector<std::string> allIntAllocOrder() const {
        return {"x0","x1","x2","x3","x4","x5","x6","x7",
                "x9","x10","x11","x12","x13","x14","x15",
                "x19","x20","x21","x22","x23","x24","x25","x26","x27","x28"};
    }

    std::vector<std::string> allFloatAllocOrder() const {
        return {"s0","s1","s2","s3","s4","s5","s6","s7",
                "s16","s17","s18","s19","s20","s21",
                "s8","s9","s10","s11","s12","s13","s14","s15"};
    }

    // --- Aliases ---
    // wN -> xN (32-bit sub-register)
    std::string gpr64Alias(const std::string& reg) const {
        if (reg.size() >= 2 && reg[0] == 'w') {
            std::string r = reg; r[0] = 'x'; return r;
        }
        if (reg.size() >= 2 && reg[0] == 'x') return reg;
        return "";
    }

    std::string gpr32Alias(const std::string& reg) const {
        if (reg.size() >= 2 && reg[0] == 'x') {
            std::string r = reg; r[0] = 'w'; return r;
        }
        if (reg.size() >= 2 && reg[0] == 'w') return reg;
        return "";
    }

    // sN -> dN (single -> double float)
    std::string fpr64Alias(const std::string& reg) const {
        if (reg.size() >= 2 && reg[0] == 's') {
            std::string r = reg; r[0] = 'd'; return r;
        }
        if (reg.size() >= 2 && reg[0] == 'd') return reg;
        return "";
    }

    // --- Information ---
    bool isCalleeSaved(const std::string& reg) const {
        for (const auto& r : intCalleeSaved()) if (r == reg) return true;
        for (const auto& r : floatCalleeSaved()) if (r == reg) return true;
        return false;
    }

    // Spill cost: callee-saved registers are "more expensive" to spill
    // because they already require save/restore in prologue/epilogue.
    int spillCost(const std::string& reg) const {
        if (reg.empty()) return 100;
        if (isCalleeSaved(reg)) return 10;
        // x8 is reserved (indirect result), x16/x17 are IP0/IP1 (scratch)
        if (reg == "x8" || reg == "w8" || reg == "x16" || reg == "x17"
            || reg == "w16" || reg == "w17") return 8;
        return 4; // caller-saved are cheaper to spill
    }

    lir::LRegClass regClassForName(const std::string& reg) const {
        if (!reg.empty()) {
            if (reg[0] == 'x') return lir::LRegClass::GPR64;
            if (reg[0] == 'w') return lir::LRegClass::GPR32;
            if (reg[0] == 's') return lir::LRegClass::FPR32;
            if (reg[0] == 'd') return lir::LRegClass::FPR64;
        }
        return lir::LRegClass::GPR32;
    }

    int regSizeBytes(lir::LRegClass cls) const {
        switch (cls) {
            case lir::LRegClass::GPR64: case lir::LRegClass::FPR64: return 8;
            case lir::LRegClass::GPR32: case lir::LRegClass::FPR32: return 4;
        }
        return 4;
    }
};

} } // namespace sycc::aarch64
