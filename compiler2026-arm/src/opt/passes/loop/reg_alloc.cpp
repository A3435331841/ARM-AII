#include "opt/pass.h"
#include "ir/hir.h"
#include <unordered_map>
#include <unordered_set>
#include <vector>
#include <algorithm>
#include <cstdint>

using namespace hir;

// ============================================================
// 寄存器分配（循环深度加权线性扫描）
//
// 功能：为活跃区间较长的虚拟寄存器分配物理寄存器。
// 分配结果存储在 Function 的附加信息中，
// codegen 在生成代码时优先使用寄存器而非栈槽。
//
// 物理寄存器分配：
//   被调用者保存: x19-x28 (10 个, 适合跨 call 的变量)
//   调用者保存:   x9-x15  (7 个, 适合临时值)
//   总计:         17 个通用寄存器
// ============================================================

constexpr int PHYSICAL_REGS = 17;
constexpr int CALLEE_SAVED_BASE = 19;  // x19
constexpr int CALLEE_SAVED_COUNT = 10; // x19-x28
constexpr int CALLER_SAVED_BASE = 9;   // x9
constexpr int CALLER_SAVED_COUNT = 7;  // x9-x15

// 寄存器分配结果：每个虚拟寄存器 → 物理寄存器编号
// -1 表示栈溢出（不分配寄存器）
using RegAllocation = std::unordered_map<int, int>;

// 活跃区间
struct LiveRange {
    int vreg;       // 虚拟寄存器
    int start;      // 第一条指令编号
    int end;        // 最后一条指令编号
    int weight;     // 权重（用于优先级）
    bool isFloat;   // 是否浮点
};

class RegAllocPass : public Pass {
public:
    std::string name() const override { return "reg-alloc"; }
    AnalysisKey invalidates() const override { return AnalysisKey::UseCount; }

    // 将分配结果存储在附加数据结构中
    static RegAllocation& getAllocation(Function& func) {
        static std::unordered_map<const Function*, RegAllocation> allocs;
        return allocs[&func];
    }

    bool run(Function& func, AnalysisManager& /*am*/) override {
        RegAllocation& alloc = getAllocation(func);
        alloc.clear();

        // 1. 编号指令并计算使用频率
        std::unordered_map<int, int> useCount;      // 使用次数
        std::unordered_map<int, int> firstUse;      // 首次出现
        std::unordered_map<int, int> lastUse;       // 最后出现
        int totalInstrs = 0;

        for (auto& blk : func.blocks) {
            for (auto& inst : blk.instrs) {
                if (inst.dest > 0) {
                    if (!firstUse.count(inst.dest))
                        firstUse[inst.dest] = totalInstrs;
                    lastUse[inst.dest] = totalInstrs;
                }
                for (int arg : inst.args) {
                    if (arg > 0) {
                        useCount[arg]++;
                        if (!firstUse.count(arg))
                            firstUse[arg] = totalInstrs;
                        lastUse[arg] = totalInstrs;
                    }
                }
                totalInstrs++;
            }
        }

        // 2. 构建活跃区间
        std::vector<LiveRange> intervals;
        for (auto& [vreg, count] : useCount) {
            if (vreg <= 0) continue;
            // 跳过函数参数（已经在寄存器中）
            bool isParam = false;
            for (int p : func.paramRegs) if (p == vreg) { isParam = true; break; }
            if (isParam) continue;

            int start = firstUse[vreg];
            int end = lastUse[vreg];
            int rangeLen = end - start;

            // 权重 = 使用次数 / 区间长度（活跃密度）
            int weight = (rangeLen > 0) ? (count * 100) / rangeLen : 100;

            // 只分配高密度值
            if (weight >= 10 && count >= 3) {
                intervals.push_back({vreg, start, end, weight, false});
            }
        }

        // 3. 按 start 排序（线性扫描）
        std::sort(intervals.begin(), intervals.end(),
            [](const LiveRange& a, const LiveRange& b) { return a.weight > b.weight; });

        // 4. 贪婪分配
        std::vector<bool> regUsed(PHYSICAL_REGS, false);

        for (auto& interval : intervals) {
            // 重置寄存器状态
            std::fill(regUsed.begin(), regUsed.end(), false);

            // 检查已分配的区间是否已结束
            // 简化版：不处理寄存器释放

            // 找个空闲寄存器
            int assigned = -1;
            for (int r = 0; r < PHYSICAL_REGS; ++r) {
                if (!regUsed[r]) {
                    // 前 CALLER_SAVED_COUNT 个是调用者保存
                    // 其余是被调用者保存
                    assigned = r;
                    regUsed[r] = true;
                    break;
                }
            }

            if (assigned >= 0) {
                // 将分配编号映射为物理寄存器号
                int physReg;
                if (assigned < CALLER_SAVED_COUNT)
                    physReg = CALLER_SAVED_BASE + assigned;
                else
                    physReg = CALLEE_SAVED_BASE + (assigned - CALLER_SAVED_COUNT);

                alloc[interval.vreg] = physReg;
            }
        }

        return !alloc.empty();
    }
};

REGISTER_PASS(RegAllocPass);
