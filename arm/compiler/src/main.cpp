#include "Common/Driver.h"
#include <cstdio>
#include <cstdlib>
#include <cstring>

using namespace sycc;

static void usage(const char* prog) {
    std::fprintf(stderr,
                 "usage: %s -S [-o out.s] [-O1]\n"
                 "  [-emit-hir|-emit-mir|-emit-lir] [--use-lir] [--stats]\n"
                 "  [--print-before] [--print-after] <input.sy>\n",
                 prog);
    std::exit(1);
}

int main(int argc, char** argv) {
    DriverOptions options;
    options.emitKind = EmitKind::ASM;

    bool sawS = false;
    for (int i = 1; i < argc; i++) {
        const char* a = argv[i];
        if (std::strcmp(a, "-S") == 0) {
            sawS = true;
        } else if (std::strcmp(a, "-emit-hir") == 0) {
            options.emitKind = EmitKind::HIR;
        } else if (std::strcmp(a, "-emit-mir") == 0) {
            options.emitKind = EmitKind::MIR;
        } else if (std::strcmp(a, "-emit-lir") == 0) {
            options.emitKind = EmitKind::LIR;
        } else if (std::strcmp(a, "--use-lir") == 0) {
            options.useLIR = true;
        } else if (std::strcmp(a, "--stats") == 0) {
            options.showStats = true;
        } else if (std::strcmp(a, "--print-before") == 0) {
            options.printBefore = true;
        } else if (std::strcmp(a, "--print-after") == 0) {
            options.printAfter = true;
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
    if (options.emitKind == EmitKind::ASM && !sawS) usage(argv[0]);
    return Driver().run(options);
}
