#include "opt/pass.h"
#include "ir/hir.h"
#include <unordered_map>
#include <unordered_set>

using namespace hir;

namespace {

static bool tryGetConstInt(
    int reg,
    const std::unordered_map<int, int32_t>& consts,
    const std::unordered_map<int, Instr*>& defs,
    int32_t& value
) {
    auto it = consts.find(reg);
    if (it != consts.end()) {
        value = it->second;
        return true;
    }
    auto dit = defs.find(reg);
    if (dit == defs.end()) return false;
    Instr* def = dit->second;
    if (def->op == Op::Sub && def->args.size() == 1) {
        int32_t inner = 0;
        if (tryGetConstInt(def->args[0], consts, defs, inner)) {
            value = -inner;
            return true;
        }
    }
    return false;
}

} // namespace

// ============================================================
// BitIdiom: SysY 位运算仿真 → 原生 ARM 位运算
//
// 模式 1: sub(-1, x) → not(x) → mvn                    (crypto _not)
// 模式 2: xor 算术仿真检测                             (crypto _xor)
//   t1 = Add(a, b)
//   t2 = Sub(a, t1)   → a - (a+b)
//   t3 = Sub(b, t1)   → b - (a+b)
//   r  = Add(t2, t3)  → (a-(a+b)) + (b-(a+b)) = xor(a,b)
// ============================================================

class BitIdiomPass : public Pass {
public:
    std::string name() const override { return "bit-idiom"; }
    AnalysisKey invalidates() const override { return AnalysisKey::UseCount; }

    bool run(Function& func, AnalysisManager& /*am*/) override {
        // 建立常量表
        std::unordered_map<int, int32_t> consts;
        for (auto& block : func.blocks)
            for (auto& inst : block.instrs)
                if ((inst.op == Op::Copy || inst.op == Op::Add) && inst.args.empty() && inst.dest > 0)
                    consts[inst.dest] = inst.imm;

        // 建立指令索引表 (dest → &instr)
        std::unordered_map<int, Instr*> defs;
        for (auto& block : func.blocks)
            for (auto& inst : block.instrs)
                if (inst.dest > 0)
                    defs[inst.dest] = &inst;

        bool changed = false;

        for (auto& block : func.blocks) {
            for (auto& inst : block.instrs) {
                // 模式 1: sub(-1, x) → not(x) → mvn
                if (inst.op == Op::Sub && inst.args.size() == 2) {
                    int32_t lhsConst = 0;
                    if (tryGetConstInt(inst.args[0], consts, defs, lhsConst) && lhsConst == -1) {
                        inst.op = Op::Not;
                        inst.args = {inst.args[1]};
                        inst.imm = 0;
                        changed = true;
                    }
                }

                // 模式 2: xor 算术仿真检测
                // r = Add(Sub(a, Add(a,b)), Sub(b, Add(a,b)))
                if (inst.op == Op::Add && inst.args.size() == 2) {
                    int r1 = inst.args[0];
                    int r2 = inst.args[1];

                    // 检查两个参数是否都是 Sub 指令
                    auto def1 = defs.find(r1);
                    auto def2 = defs.find(r2);
                    if (def1 == defs.end() || def2 == defs.end()) continue;

                    Instr* sub1 = def1->second;
                    Instr* sub2 = def2->second;

                    if (sub1->op != Op::Sub || sub1->args.size() != 2) continue;
                    if (sub2->op != Op::Sub || sub2->args.size() != 2) continue;

                    // Sub 的格式: Sub(a, t) 和 Sub(b, t)，且 t 相同
                    // 即 Sub(x, t) 和 Sub(y, t) 且 t = Add(x, y)
                    if (sub1->args[1] != sub2->args[1]) continue;

                    int t = sub1->args[1];  // 共同的 Add 结果
                    int a = sub1->args[0];  // a
                    int b = sub2->args[0];  // b

                    // 检查 t 是否 = Add(a, b)
                    auto defT = defs.find(t);
                    if (defT == defs.end()) continue;
                    Instr* addT = defT->second;
                    if (addT->op != Op::Add || addT->args.size() != 2) continue;

                    // Add 的参数应该是 {a, b} 或 {b, a}
                    bool addMatches = (addT->args[0] == a && addT->args[1] == b) ||
                                      (addT->args[0] == b && addT->args[1] == a);
                    if (!addMatches) continue;

                    // 匹配成功！将当前 Add 替换为 Xor
                    inst.op = Op::Xor;
                    inst.args = {a, b};
                    changed = true;
                }

                // 模式 3: mul(x, const) where const == 1 → copy
                if (inst.op == Op::Mul && inst.args.size() == 2) {
                    auto it0 = consts.find(inst.args[0]);
                    auto it1 = consts.find(inst.args[1]);
                    if (it0 != consts.end() && it0->second == 1) {
                        inst.op = Op::Copy;
                        inst.args = {inst.args[1]};
                        changed = true;
                    } else if (it1 != consts.end() && it1->second == 1) {
                        inst.op = Op::Copy;
                        inst.args = {inst.args[0]};
                        changed = true;
                    }
                }
            }
        }
        return changed;
    }
};

REGISTER_PASS(BitIdiomPass);
