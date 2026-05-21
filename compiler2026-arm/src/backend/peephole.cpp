#include <string>
#include <vector>
#include <sstream>

// ============================================================
// Peephole: 汇编级窥孔优化（无 regex，高性能版）
//
//  R1: mov wN/xN, wN/xN → 删除
//  R2: str wA, [sp, #off]; str wB, [sp, #off+4] → stp
//  R3: ldr wA, [sp, #off]; ldr wB, [sp, #off+4] → ldp
// ============================================================

// 检查一行是否以 prefix 开头（跳过空白）
static bool startsWith(const std::string& s, const std::string& prefix) {
    size_t i = 0;
    while (i < s.size() && (s[i] == ' ' || s[i] == '\t')) i++;
    return s.compare(i, prefix.size(), prefix) == 0;
}

// 解析 str/ldr 行：提取 {op, reg, base, offset}
// 格式: \tstr w0, [sp, #-16] 或 \tldr w1, [sp, #8]
static bool parseMemOp(const std::string& line, std::string& op,
                       std::string& reg, std::string& base, int& offset) {
    // 跳过空白
    size_t i = 0;
    while (i < line.size() && (line[i] == ' ' || line[i] == '\t')) i++;

    // 提取 op (str/ldr)
    size_t start = i;
    while (i < line.size() && line[i] != ' ') i++;
    op = line.substr(start, i - start);
    if (op != "str" && op != "ldr") return false;

    // 跳过空格
    while (i < line.size() && line[i] == ' ') i++;

    // 提取 reg (w0, x1, etc)
    start = i;
    while (i < line.size() && line[i] != ',') i++;
    reg = line.substr(start, i - start);

    // 跳过 ", ["
    if (i >= line.size() || line[i] != ',') return false;
    i++;
    while (i < line.size() && (line[i] == ' ' || line[i] == '[')) i++;

    // 提取 base (sp, x29, etc)
    start = i;
    while (i < line.size() && line[i] != ',' && line[i] != ']' && line[i] != '#') i++;
    base = line.substr(start, i - start);

    // 跳过 "#"
    while (i < line.size() && (line[i] == ',' || line[i] == ' ' || line[i] == '#')) i++;

    // 提取 offset
    start = i;
    bool neg = false;
    if (i < line.size() && line[i] == '-') { neg = true; i++; start = i; }
    while (i < line.size() && line[i] >= '0' && line[i] <= '9') i++;
    if (i == start) return false;
    offset = std::stoi(line.substr(start, i - start));
    if (neg) offset = -offset;

    return true;
}

// 解析 mov 行：检测 mov wN, wN
static bool isRedundantMov(const std::string& line) {
    size_t i = 0;
    while (i < line.size() && (line[i] == ' ' || line[i] == '\t')) i++;

    if (line.compare(i, 3, "mov") != 0) return false;
    i += 3;

    // 跳过空格
    while (i < line.size() && line[i] == ' ') i++;

    // 提取第一个寄存器
    size_t r1start = i;
    while (i < line.size() && (line[i] == 'x' || line[i] == 'w' ||
           (line[i] >= '0' && line[i] <= '9'))) i++;
    std::string r1 = line.substr(r1start, i - r1start);
    if (r1.empty()) return false;

    // 跳过 ", "
    while (i < line.size() && (line[i] == ',' || line[i] == ' ')) i++;
    if (i >= line.size()) return false;

    // 比较第二个寄存器
    std::string r2 = line.substr(i);
    // 去掉空白
    while (!r2.empty() && (r2.back() == ' ' || r2.back() == '\t')) r2.pop_back();

    return r1 == r2;
}

static std::string applyPeephole(const std::string& asmText) {
    std::istringstream stream(asmText);
    std::vector<std::string> lines;
    std::string line;
    while (std::getline(stream, line)) {
        lines.push_back(line);
    }

    bool changed = true;
    int iterations = 0;
    const int MAX_ITER = 5;

    while (changed && iterations < MAX_ITER) {
        changed = false;
        iterations++;
        std::vector<std::string> result;

        for (size_t i = 0; i < lines.size(); ++i) {
            // R1: mov wN, wN 或 mov xN, xN → 删除
            if (isRedundantMov(lines[i])) {
                changed = true;
                continue;
            }

            // R2/R3: 相邻 str/ldr → stp/ldp
            if (i + 1 < lines.size()) {
                std::string op1, reg1, base1;
                int off1 = 0;
                std::string op2, reg2, base2;
                int off2 = 0;

                if (parseMemOp(lines[i], op1, reg1, base1, off1) &&
                    parseMemOp(lines[i+1], op2, reg2, base2, off2) &&
                    op1 == op2 && base1 == base2 && off2 == off1 + 4) {

                    std::string newOp = (op1 == "str") ? "stp" : "ldp";
                    result.push_back("\t" + newOp + " " + reg1 + ", " + reg2 +
                                     ", [" + base1 + ", #" + std::to_string(off1) + "]");
                    i++;
                    changed = true;
                    continue;
                }
            }

            result.push_back(lines[i]);
        }
        lines = std::move(result);
    }

    std::ostringstream out;
    for (const auto& l : lines) {
        out << l << "\n";
    }
    return out.str();
}

std::string peepholeOptimize(const std::string& asmText) {
    return applyPeephole(asmText);
}
