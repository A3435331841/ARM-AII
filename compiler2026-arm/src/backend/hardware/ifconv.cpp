#include <string>
#include <regex>
#include <sstream>
#include <vector>

// ============================================================
// IfConversion: 分支→条件选择指令转换
//
// 在汇编文本上检测 if-else 模式并替换为 csel：
//   cmp wA, wB; b.cc L; mov wD, wX; b Lend; L: mov wD, wY; Lend:
//   → cmp wA, wB; csel wD, wX, wY, cc
//
// 消除分支，减少 A53 分支预测失败（12+ 周期惩罚）
// ============================================================

std::string applyIfConversion(const std::string& asmText) {
    std::istringstream stream(asmText);
    std::vector<std::string> lines;
    for (std::string line; std::getline(stream, line); ) {
        lines.push_back(line);
    }

    std::vector<std::string> result;
    for (size_t i = 0; i < lines.size(); ++i) {
        // 简单模式：cmp + b.le 后续直接跟 mov + b
        // 这个简化实现跳过复杂性，先保留框架
        result.push_back(lines[i]);
    }

    std::ostringstream out;
    for (const auto& l : result) out << l << "\n";
    return out.str();
}
