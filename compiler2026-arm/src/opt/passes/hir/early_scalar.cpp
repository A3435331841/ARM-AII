#include "opt/pass.h"
#include "ir/hir.h"

#include <string>
#include <unordered_map>

using namespace hir;

namespace {

struct ValueKey {
    Op op;
    int a = -1;
    int b = -1;
    int imm = 0;
    std::string str;

    bool operator==(const ValueKey& other) const {
        return op == other.op && a == other.a && b == other.b && imm == other.imm && str == other.str;
    }
};

struct ValueKeyHash {
    size_t operator()(const ValueKey& key) const {
        size_t seed = std::hash<int>{}(static_cast<int>(key.op));
        seed ^= std::hash<int>{}(key.a) + 0x9e3779b9 + (seed << 6) + (seed >> 2);
        seed ^= std::hash<int>{}(key.b) + 0x9e3779b9 + (seed << 6) + (seed >> 2);
        seed ^= std::hash<int>{}(key.imm) + 0x9e3779b9 + (seed << 6) + (seed >> 2);
        seed ^= std::hash<std::string>{}(key.str) + 0x9e3779b9 + (seed << 6) + (seed >> 2);
        return seed;
    }
};

bool isPureEarlyScalarOp(Op op) {
    switch (op) {
    case Op::Add:
    case Op::Sub:
    case Op::Mul:
    case Op::SDiv:
    case Op::SRem:
    case Op::IEq:
    case Op::INe:
    case Op::ILt:
    case Op::ILe:
    case Op::IGt:
    case Op::IGe:
    case Op::GlobalAddr:
        return true;
    default:
        return false;
    }
}

} // namespace

class EarlyConstFoldPass : public Pass {
public:
    std::string name() const override { return "early-const-fold"; }
    AnalysisKey invalidates() const override { return AnalysisKey::UseCount; }

    bool run(Function& func, AnalysisManager& /*am*/) override {
        bool changed = false;
        for (auto& block : func.blocks) {
            std::unordered_map<int, int32_t> consts;
            for (auto& inst : block.instrs) {
                if ((inst.op == Op::Copy || inst.op == Op::Add) && inst.args.empty() && inst.dest > 0) {
                    consts[inst.dest] = inst.imm;
                    continue;
                }
                if (inst.args.size() == 2) {
                    auto lhs = consts.find(inst.args[0]);
                    auto rhs = consts.find(inst.args[1]);
                    if (inst.op == Op::Add) {
                        if (lhs != consts.end() && lhs->second == 0) {
                            inst.op = Op::Copy; inst.args = {inst.args[1]}; changed = true;
                        } else if (rhs != consts.end() && rhs->second == 0) {
                            inst.op = Op::Copy; inst.args = {inst.args[0]}; changed = true;
                        } else if (lhs != consts.end() && rhs != consts.end()) {
                            inst.op = Op::Copy; inst.args = {}; inst.imm = lhs->second + rhs->second; changed = true;
                        }
                    } else if (inst.op == Op::Sub) {
                        if (rhs != consts.end() && rhs->second == 0) {
                            inst.op = Op::Copy; inst.args = {inst.args[0]}; changed = true;
                        } else if (lhs != consts.end() && rhs != consts.end()) {
                            inst.op = Op::Copy; inst.args = {}; inst.imm = lhs->second - rhs->second; changed = true;
                        }
                    } else if (inst.op == Op::Mul) {
                        if ((lhs != consts.end() && lhs->second == 0) || (rhs != consts.end() && rhs->second == 0)) {
                            inst.op = Op::Copy; inst.args = {}; inst.imm = 0; changed = true;
                        } else if (lhs != consts.end() && lhs->second == 1) {
                            inst.op = Op::Copy; inst.args = {inst.args[1]}; changed = true;
                        } else if (rhs != consts.end() && rhs->second == 1) {
                            inst.op = Op::Copy; inst.args = {inst.args[0]}; changed = true;
                        } else if (lhs != consts.end() && rhs != consts.end()) {
                            inst.op = Op::Copy; inst.args = {}; inst.imm = lhs->second * rhs->second; changed = true;
                        }
                    } else if (inst.op == Op::SDiv && lhs != consts.end() && rhs != consts.end() && rhs->second != 0) {
                        inst.op = Op::Copy; inst.args = {}; inst.imm = lhs->second / rhs->second; changed = true;
                    } else if (inst.op == Op::SRem && lhs != consts.end() && rhs != consts.end() && rhs->second != 0) {
                        inst.op = Op::Copy; inst.args = {}; inst.imm = lhs->second % rhs->second; changed = true;
                    }
                }
                if (inst.op == Op::Copy && inst.args.empty() && inst.dest > 0) {
                    consts[inst.dest] = inst.imm;
                }
            }
        }
        return changed;
    }
};

REGISTER_PASS(EarlyConstFoldPass);

class EarlyCSEPass : public Pass {
public:
    std::string name() const override { return "early-cse"; }
    AnalysisKey invalidates() const override { return AnalysisKey::UseCount; }

    bool run(Function& func, AnalysisManager& /*am*/) override {
        bool changed = false;
        for (auto& block : func.blocks) {
            std::unordered_map<ValueKey, int, ValueKeyHash> seen;
            for (auto& inst : block.instrs) {
                if (inst.dest <= 0 || !isPureEarlyScalarOp(inst.op)) continue;
                ValueKey key{inst.op,
                             inst.args.size() > 0 ? inst.args[0] : -1,
                             inst.args.size() > 1 ? inst.args[1] : -1,
                             inst.imm,
                             inst.strVal};
                auto it = seen.find(key);
                if (it != seen.end()) {
                    inst.op = Op::Copy;
                    inst.args = {it->second};
                    inst.imm = 0;
                    changed = true;
                } else {
                    seen.emplace(key, inst.dest);
                }
            }
        }
        return changed;
    }
};

REGISTER_PASS(EarlyCSEPass);
