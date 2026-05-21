#pragma once
#include <string>
#include <vector>

struct PipelineGroups {
    static std::vector<std::string> hirPasses();
    static std::vector<std::string> loopPasses();
    static std::vector<std::string> scfPasses();
    static std::vector<std::string> cfPasses();
};
