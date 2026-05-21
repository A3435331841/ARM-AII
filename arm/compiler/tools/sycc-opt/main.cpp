#include "Common/Driver.h"
#include <cstdio>
#include <cstdlib>
#include <cstring>

using namespace sycc;

static void usage(const char* prog) {
    std::fprintf(stderr,
                 "usage: %s [--emit-hir|--emit-mir|--emit-lir|--emit-asm]\n"
                 "  [-O1] [--use-lir] [-o output]\n"
                 "  [--pass-pipeline=<passes>]\n"
                 "  [--print-before] [--print-after] [--stats] [--dump-analysis]\n"
                 "  <input.sy>\n"
                 "\nOptimizer flags:\n"
                 "  --pass-pipeline=<p1,p2,...>   Run named passes in order\n"
                 "  --print-before               Print IR before each pass\n"
                 "  --print-after                Print IR after each pass\n"
                 "  --stats                      Print pass timing statistics\n"
                 "  --dump-analysis              Dump analysis results\n"
                 "\nSupported passes: mem2reg, instcombine, dce, licm, simplifycfg, inline, scalarrepl\n",
                 prog);
    std::exit(1);
}

int sycc_opt_main(int argc, char** argv) {
    DriverOptions options;
    options.emitKind = EmitKind::MIR;

    for (int i = 1; i < argc; i++) {
        const char* a = argv[i];
        if (std::strcmp(a, "--emit-hir") == 0) {
            options.emitKind = EmitKind::HIR;
        } else if (std::strcmp(a, "--emit-mir") == 0) {
            options.emitKind = EmitKind::MIR;
        } else if (std::strcmp(a, "--emit-lir") == 0) {
            options.emitKind = EmitKind::LIR;
        } else if (std::strcmp(a, "--emit-asm") == 0 || std::strcmp(a, "-S") == 0) {
            options.emitKind = EmitKind::ASM;
        } else if (std::strcmp(a, "--use-lir") == 0) {
            options.useLIR = true;
        } else if (std::strcmp(a, "--print-before") == 0) {
            options.printBefore = true;
        } else if (std::strcmp(a, "--print-after") == 0) {
            options.printAfter = true;
        } else if (std::strcmp(a, "--stats") == 0) {
            options.showStats = true;
        } else if (std::strcmp(a, "--dump-analysis") == 0) {
            options.dumpAnalysis = true;
        } else if (std::strncmp(a, "--pass-pipeline=", 16) == 0) {
            options.passPipeline = a + 16;
        } else if (std::strcmp(a, "-o") == 0) {
            if (i + 1 >= argc) usage(argv[0]);
            options.outputPath = argv[++i];
        } else if (std::strcmp(a, "-O1") == 0) {
            options.optLevel = 1;
        } else if (std::strcmp(a, "-O0") == 0 || std::strcmp(a, "-O2") == 0
                   || std::strcmp(a, "-O3") == 0) {
            std::fprintf(stderr,
                         "unsupported optimization flag: %s; omit optimization flags for the functional path, only -O1 is supported for optimization\n",
                         a);
            usage(argv[0]);
        } else if (a[0] != '-') {
            options.inputPath = a;
        } else {
            std::fprintf(stderr, "unknown flag: %s\n", a);
            usage(argv[0]);
        }
    }

    if (options.inputPath.empty()) usage(argv[0]);

    if (options.printBefore || options.printAfter || !options.passPipeline.empty()) {
        std::fprintf(stderr, "sycc-opt: pass pipeline mode (--pass-pipeline=%s)\n",
                     options.passPipeline.c_str());
        if (options.printBefore)
            std::fprintf(stderr, "sycc-opt: --print-before enabled\n");
        if (options.printAfter)
            std::fprintf(stderr, "sycc-opt: --print-after enabled\n");
        if (options.showStats)
            std::fprintf(stderr, "sycc-opt: --stats enabled\n");
        if (options.dumpAnalysis)
            std::fprintf(stderr, "sycc-opt: --dump-analysis enabled\n");
    }

    return Driver().run(options);
}
