#pragma once

#include <string>

namespace sycc {

enum class EmitKind { HIR, MIR, LIR, ASM };
enum class FromKind { Source, HIR, MIR };  // starting IR level

struct DriverOptions {
    std::string inputPath;
    std::string outputPath;
    EmitKind emitKind = EmitKind::ASM;
    FromKind fromKind = FromKind::Source;
    int optLevel = 0;
    bool useLIR = false;

    // sycc-opt specific
    std::string passPipeline;       // custom pass pipeline specification
    bool printBefore = false;       // print IR before each pass
    bool printAfter = false;        // print IR after each pass
    bool showStats = false;         // show pass statistics
    bool dumpAnalysis = false;      // dump analysis results
};

class Driver {
public:
    int run(const DriverOptions& options) const;
};

} // namespace sycc
