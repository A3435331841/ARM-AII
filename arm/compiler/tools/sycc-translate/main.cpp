#include "Common/Driver.h"
#include <cstdio>
#include <cstdlib>
#include <cstring>

using namespace sycc;

static void usage(const char* prog) {
    std::fprintf(stderr,
                 "usage: %s --from <source|hir|mir> --to <hir|mir|lir|asm>\n"
                 "  [--use-lir] [-O1] [-o output] <input.sy>\n"
                 "\n  --from  Level to start translation from:\n"
                 "            source  - SysY source code (default)\n"
                 "            hir     - Start from HIR\n"
                 "            mir     - Start from MIR\n"
                 "  --to    Level to emit:\n"
                 "            hir, mir, lir, asm\n",
                 prog);
    std::exit(1);
}

int sycc_translate_main(int argc, char** argv) {
    DriverOptions options;
    bool sawFrom = false;
    bool sawTo = false;

    for (int i = 1; i < argc; i++) {
        const char* a = argv[i];
        if (std::strcmp(a, "--from") == 0) {
            if (i + 1 >= argc) usage(argv[0]);
            sawFrom = true;
            const char* kind = argv[++i];
            if (std::strcmp(kind, "source") == 0) options.fromKind = FromKind::Source;
            else if (std::strcmp(kind, "hir") == 0) options.fromKind = FromKind::HIR;
            else if (std::strcmp(kind, "mir") == 0) options.fromKind = FromKind::MIR;
            else usage(argv[0]);
        } else if (std::strcmp(a, "--to") == 0) {
            if (i + 1 >= argc) usage(argv[0]);
            sawTo = true;
            const char* kind = argv[++i];
            if (std::strcmp(kind, "hir") == 0) options.emitKind = EmitKind::HIR;
            else if (std::strcmp(kind, "mir") == 0) options.emitKind = EmitKind::MIR;
            else if (std::strcmp(kind, "lir") == 0) options.emitKind = EmitKind::LIR;
            else if (std::strcmp(kind, "asm") == 0) options.emitKind = EmitKind::ASM;
            else usage(argv[0]);
        } else if (std::strcmp(a, "--use-lir") == 0) {
            options.useLIR = true;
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

    if (!sawTo || options.inputPath.empty()) usage(argv[0]);
    if (options.fromKind != FromKind::Source && !sawFrom) usage(argv[0]);

    std::fprintf(stderr, "sycc-translate: %s -> %s\n",
                 options.fromKind == FromKind::Source ? "source" :
                 options.fromKind == FromKind::HIR ? "hir" : "mir",
                 options.emitKind == EmitKind::HIR ? "hir" :
                 options.emitKind == EmitKind::MIR ? "mir" :
                 options.emitKind == EmitKind::LIR ? "lir" : "asm");

    return Driver().run(options);
}
