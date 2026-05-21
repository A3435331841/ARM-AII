#include "opt/pass.h"
#include "ir/hir.h"

using namespace hir;

// ============================================================
// TailCallElim: 尾调用消除
//
// 将满足条件的 call + ret 序列转换为分支跳转：
//   %r = call func(%args)
//   ret %r
//   → 重写为 jmp func（codegen 处理）
//
// 限制：只处理直接尾调用（非递归），在 HIR 层标记
// ============================================================

class TailCallElimPass : public Pass {
public:
    std::string name() const override { return "tail-call"; }
    AnalysisKey invalidates() const override { return AnalysisKey::UseCount; }

    bool run(Function& func, AnalysisManager& /*am*/) override {
        bool changed = false;

        for (auto& block : func.blocks) {
            if (block.instrs.size() < 2) continue;

            // 检查最后两条指令：call + ret
            auto& last = block.instrs.back();
            auto& prev = block.instrs[block.instrs.size() - 2];

            if (last.op != Op::Ret) continue;
            if (prev.op != Op::Call) continue;

            // 检查 call 的返回值是否直接 ret
            if (last.args.size() == 1 && last.args[0] == prev.dest) {
                // 标记为尾调用（由 codegen 生成 b/bl 而不是 bl+ret）
                prev.imm = 1;  // 标记位：尾调用
                changed = true;
            }
        }
        return changed;
    }
};

REGISTER_PASS(TailCallElimPass);
