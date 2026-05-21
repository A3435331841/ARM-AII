#include "Common/Driver.h"

#include "CodeGen/HIRToMIRLowering.h"
#include "CodeGen/RegAlloc/RegAllocGreedy.h"
#include "CodeGen/Scheduling/PreRAScheduler.h"
#include "CodeGen/Scheduling/PostRAScheduler.h"
#include "CodeGen/SelectionDAG/DAGCombiner.h"
#include "CodeGen/SelectionDAG/InstrEmitter.h"
#include "CodeGen/SelectionDAG/LegalizeDAG.h"
#include "CodeGen/SelectionDAG/SelectionDAGBuilder.h"
#include "Frontend/Lexer.h"
#include "Frontend/Parser.h"
#include "Frontend/Sema.h"
#include "HIR/HIRBuilder.h"
#include "HIR/HIRPrinter.h"
#include "LIR/LIRAsmPrinter.h"
#include "LIR/MachinePrinter.h"
#include "LIR/PhiElim.h"
#include "MIR/Printer.h"
#include "PassManager/PassBuilder.h"
#include "Target/AArch64/AArch64AsmPrinter.h"
#include "Target/AArch64/AArch64FrameLowering.h"
#include "Transforms/Machine/PeepholeOptimizer.h"
#include <cstdio>
#include <cstdlib>
#include <fstream>
#include <memory>
#include <sstream>

namespace sycc {

namespace {

mir::PassBuilder::OptLevel parseOptLevel(int level) {
    switch (level) {
        case 0: return mir::PassBuilder::OptLevel::O0;
        case 1: return mir::PassBuilder::OptLevel::O1;
        default: return mir::PassBuilder::OptLevel::O0;
    }
}

FILE* openOutput(const std::string& outputPath) {
    if (outputPath.empty()) return stdout;
    return std::fopen(outputPath.c_str(), "w");
}

int closeOutput(FILE* out) {
    if (out && out != stdout) return std::fclose(out);
    return 0;
}

} // namespace

int Driver::run(const DriverOptions& options) const {
    std::ifstream ifs(options.inputPath);
    if (!ifs) {
        std::fprintf(stderr, "cannot open: %s\n", options.inputPath.c_str());
        return 1;
    }
    std::stringstream ss;
    ss << ifs.rdbuf();

    Lexer lex(ss.str(), options.inputPath);
    Parser parser(lex);
    auto cu = parser.parseCompUnit();
    Sema sema;
    sema.analyze(*cu);

    auto hm = std::unique_ptr<hir::HModule>(hir::buildHIR(*cu, sema));

    FILE* out = openOutput(options.outputPath);
    if (!out) {
        std::fprintf(stderr, "cannot open %s\n", options.outputPath.c_str());
        return 1;
    }

    if (options.emitKind == EmitKind::HIR) {
        hir::printHIR(*hm, out);
        return closeOutput(out) == 0 ? 0 : 1;
    }

    codegen::HIRToMIRLowering hirToMir;
    auto mod = hirToMir.lower(*hm, options.inputPath);

    aarch64::AArch64Subtarget subtarget;
    mir::PassBuilder passBuilder(subtarget);
    mir::PassManager pm = passBuilder.buildMIRPipeline(parseOptLevel(options.optLevel));
    passBuilder.registerAnalyses(pm.analysisManager());

    // Wire up pass instrumentation for IR printing / timing.
    if (options.printBefore || options.printAfter || options.showStats) {
        auto& inst = pm.instrumentation();
        inst.setEnabled(options.showStats);
        inst.setPrintBefore(options.printBefore);
        inst.setPrintAfter(options.printAfter);
        inst.setPrintFn([](void* ir, FILE* out) {
            mir::printModule(*static_cast<mir::Module*>(ir), out);
        }, mod.get(), out);
    }

    pm.run(*mod);

    if (options.emitKind == EmitKind::MIR) {
        mir::printModule(*mod, out);
        return closeOutput(out) == 0 ? 0 : 1;
    }

    bool useLIR = options.useLIR || std::getenv("SYCC_USE_LIR") != nullptr
                  || options.emitKind == EmitKind::LIR;
    if (!useLIR) {
        aarch64::AsmPrinter ap(*mod, out, &pm.analysisManager());
        ap.emit();
        return closeOutput(out) == 0 ? 0 : 1;
    }

    codegen::SelectionDAGBuilder dagBuilder;
    codegen::SelectionDAG dag = dagBuilder.build(*mod);
    codegen::DAGCombiner dagCombiner;
    codegen::LegalizeDAG dagLegalizer;
    dagCombiner.run(dag);
    dagLegalizer.run(dag);
    codegen::InstrEmitter instrEmitter(subtarget);
    auto lmod = instrEmitter.emit(dag);

    codegen::PreRAScheduler preRaScheduler;
    for (auto& func : lmod->funcs) {
        preRaScheduler.run(*func);
    }
    lir::phiElim(*lmod, *mod);
    codegen::RegAllocGreedy regAllocGreedy;
    regAllocGreedy.run(*lmod);
    aarch64::AArch64FrameLowering frameLowering;
    frameLowering.run(*lmod, *mod);
    codegen::PostRAScheduler postRaScheduler;
    lir::PeepholeOptimizer peepholeOptimizer;
    for (auto& func : lmod->funcs) {
        postRaScheduler.run(*func);
        peepholeOptimizer.run(*func);
    }

    if (options.emitKind == EmitKind::LIR) {
        lir::printLIR(*lmod, out);
        return closeOutput(out) == 0 ? 0 : 1;
    }

    lir::LIRAsmPrinter ap(*lmod, out);
    ap.emit();

    return closeOutput(out) == 0 ? 0 : 1;
}

} // namespace sycc
