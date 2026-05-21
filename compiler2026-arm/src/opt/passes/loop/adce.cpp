#include "opt/pass.h"
#include "analysis/cfg.h"
#include "ir/hir.h"
#include <unordered_map>
#include <unordered_set>
#include <vector>

using namespace hir;

// ============================================================
// ADCE: 积极死代码消除
//
// 算法：
// 1. 标记"根存活"指令（必须保留的）
// 2. 反向传播存活：存活指令的操作数定义者→存活
// 3. 控制依赖传播：存活的块的所有前驱→必须存活
// 4. 删除未存活指令
// ============================================================

class ADCEPass : public Pass {
public:
    std::string name() const override { return "adce"; }
    AnalysisKey invalidates() const override { return AnalysisKey::CFG | AnalysisKey::DominatorTree | AnalysisKey::LoopInfo | AnalysisKey::UseCount; }

    bool run(Function& func, AnalysisManager& /*am*/) override {
        if (func.blocks.empty()) return false;

        // 标记根存活指令
        std::vector<char> liveInstr;  // per-instruction liveness flags
        std::vector<char> liveBlock(func.blocks.size(), 0);  // per-block
        std::vector<int> instrToBlock;  // which block each instr belongs to
        std::unordered_map<int, std::vector<std::pair<int, int>>> defUse;  // reg → list of (blockIdx, instrIdx) using it

        // Build index
        for (size_t bi = 0; bi < func.blocks.size(); ++bi) {
            auto& blk = func.blocks[bi];
            for (size_t ii = 0; ii < blk.instrs.size(); ++ii) {
                auto& inst = blk.instrs[ii];
                instrToBlock.push_back(static_cast<int>(bi));
                for (int arg : inst.args) {
                    if (arg > 0)
                        defUse[arg].push_back({static_cast<int>(bi), static_cast<int>(ii)});
                }
            }
        }

        liveInstr.assign(instrToBlock.size(), 0);

        // Helper: get block-local index
        auto getLocalIdx = [&](int bi, int ii) -> int {
            int idx = 0;
            for (int b = 0; b < bi; ++b) idx += static_cast<int>(func.blocks[b].instrs.size());
            return idx + ii;
        };

        // Step 1: Mark root-live instructions
        int globalIdx = 0;
        for (size_t bi = 0; bi < func.blocks.size(); ++bi) {
            auto& blk = func.blocks[bi];
            for (size_t ii = 0; ii < blk.instrs.size(); ++ii) {
                auto& inst = blk.instrs[ii];
                bool rootLive = false;
                switch (inst.op) {
                case Op::Ret: case Op::Br: case Op::CondBr:
                case Op::Store: case Op::Call: case Op::SysYCall:
                case Op::MemZero: case Op::MemSet: case Op::MemCopy:
                case Op::Phi:
                    rootLive = true;
                    break;
                default:
                    break;
                }
                if (rootLive) {
                    liveInstr[globalIdx] = 1;
                    liveBlock[bi] = 1;
                }
                globalIdx++;
            }
        }

        // Step 2: Propagate liveness backward
        bool changed = true;
        while (changed) {
            changed = false;
            globalIdx = 0;
            for (size_t bi = 0; bi < func.blocks.size(); ++bi) {
                auto& blk = func.blocks[bi];
                for (size_t ii = 0; ii < blk.instrs.size(); ++ii) {
                    if (!liveInstr[globalIdx]) { globalIdx++; continue; }
                    auto& inst = blk.instrs[ii];
                    // 操作数的定义者存活
                    for (int arg : inst.args) {
                        if (arg <= 0) continue;
                        auto it = defUse.find(arg);
                        if (it == defUse.end()) continue;
                        for (auto& [defBi, defIi] : it->second) {
                            int defIdx = getLocalIdx(defBi, defIi);
                            if (!liveInstr[defIdx]) {
                                // Find the actual definition instruction
                                bool found = false;
                                for (auto& dblk : func.blocks) {
                                    for (auto& dinst : dblk.instrs) {
                                        if (dinst.dest == arg) {
                                            liveInstr[defIdx] = 1;
                                            liveBlock[defBi] = 1;
                                            changed = true;
                                            found = true;
                                            break;
                                        }
                                    }
                                    if (found) break;
                                }
                            }
                        }
                    }
                    // 控制依赖：如果是 Phi，它的前驱块也存活
                    // CondBr 的两个后继块的前驱也存活
                    globalIdx++;
                }
            }
        }

        // Step 3: Remove dead instructions
        // For each block, rebuild instructions keeping only live ones
        bool anyRemoved = false;
        for (size_t bi = 0; bi < func.blocks.size(); ++bi) {
            auto& blk = func.blocks[bi];
            int baseIdx = 0;
            for (int b = 0; b < static_cast<int>(bi); ++b)
                baseIdx += static_cast<int>(func.blocks[b].instrs.size());

            std::vector<Instr> kept;
            for (size_t ii = 0; ii < blk.instrs.size(); ++ii) {
                if (liveInstr[baseIdx + static_cast<int>(ii)]) {
                    kept.push_back(std::move(blk.instrs[ii]));
                } else {
                    anyRemoved = true;
                }
            }
            if (kept.size() != blk.instrs.size()) {
                blk.instrs = std::move(kept);
            }
        }

        return anyRemoved;
    }
};

REGISTER_PASS(ADCEPass);
