#include "opt/pipeline_next.h"

#include <iostream>
#include <stdexcept>

#include "analysis/analysis_manager.h"
#include "analysis/dependence.h"
#include "ir/loop_registry.h"
#include "lowering/lower_affine_to_scf.h"
#include "lowering/lower_hir_to_loop.h"
#include "lowering/lower_loop_to_affine.h"
#include "lowering/lower_scf_to_cf.h"
#include "opt/ir_verifier.h"
#include "opt/pass.h"
#include "opt/pipeline_groups.h"

namespace next_pipeline {

static void dumpFunctionForDebug(const hir::Function& func) {
    std::cerr << "[debug] function " << func.name << "\n";
    for (const auto& block : func.blocks) {
        std::cerr << "[debug] block " << block.label << " instrs=" << block.instrs.size() << "\n";
        for (const auto& instr : block.instrs) {
            std::cerr << "[debug]   op=" << static_cast<int>(instr.op)
                      << " dest=" << instr.dest
                      << " args=" << instr.args.size()
                      << " [";
            for (size_t i = 0; i < instr.args.size(); ++i) {
                if (i) std::cerr << ",";
                std::cerr << instr.args[i];
            }
            std::cerr << "]"
                      << " label=" << instr.label
                      << " str=" << instr.strVal
                      << " imm=" << instr.imm << "\n";
        }
    }
}

static void runNamedPasses(hir::Module& mod, const std::vector<std::string>& passNames) {
    for (const auto& passName : passNames) {
        auto pass = PassRegistry::instance().create(passName);
        if (!pass) continue;
        AnalysisManager am;
        pass->run(mod, am);
        for (auto& func : mod.funcs) {
            auto loopView = lowering::lowerHIRToLoop(func);
            loop::setLoopView(func, loopView);
            pass->run(func, am);
            loop::clearLoopView(func);
        }
    }
}

void runSixLayerDemo(hir::Module& mod, bool verbose) {
    if (verbose) std::cerr << "[six-layer-demo] HIR pass group" << std::endl;
    runNamedPasses(mod, PipelineGroups::hirPasses());

    for (auto& func : mod.funcs) {
        if (verbose) std::cerr << "[six-layer-demo] HIR -> Loop: " << func.name << std::endl;
        auto loopView = lowering::lowerHIRToLoop(func);
        if (verbose) std::cerr << "[six-layer-demo] " << loop::dumpLoopView(loopView) << std::endl;
        if (!loop::verifyLoopView(loopView)) {
            throw std::runtime_error("six-layer-demo: loop view verification failed");
        }

        if (verbose) std::cerr << "[six-layer-demo] Loop pass group: " << func.name << std::endl;
        {
            hir::Module single;
            single.funcs.push_back(func);
            loop::setLoopView(single.funcs.front(), loopView);
            runNamedPasses(single, PipelineGroups::loopPasses());
            loop::clearLoopView(single.funcs.front());
            func = std::move(single.funcs.front());
            loopView = lowering::lowerHIRToLoop(func);
        }

        if (verbose) std::cerr << "[six-layer-demo] Loop -> Affine: " << func.name << std::endl;
        auto affineView = lowering::lowerLoopToAffine(loopView);
        if (verbose) std::cerr << "[six-layer-demo] " << affine::dumpAffineView(affineView) << std::endl;
        if (!affine::verifyAffineView(affineView)) {
            throw std::runtime_error("six-layer-demo: affine view verification failed");
        }
        if (verbose) {
            AnalysisManager am;
            auto& dep = am.get<DependenceAnalysis>(func);
            std::cerr << "[six-layer-demo] " << dumpDependenceAnalysis(func, dep) << std::endl;
        }

        if (verbose) std::cerr << "[six-layer-demo] Affine -> SCF: " << func.name << std::endl;
        auto scfView = lowering::lowerAffineToSCF(affineView);
        if (verbose) std::cerr << "[six-layer-demo] " << scf::dumpSCFView(scfView) << std::endl;
        if (!scf::verifySCFView(scfView)) {
            throw std::runtime_error("six-layer-demo: scf view verification failed");
        }
        if (verbose) std::cerr << "[six-layer-demo] SCF pass group: " << func.name << std::endl;
        {
            hir::Module single;
            single.funcs.push_back(func);
            runNamedPasses(single, PipelineGroups::scfPasses());
            func = std::move(single.funcs.front());
            scfView.function = &func;
        }

        if (verbose) std::cerr << "[six-layer-demo] SCF -> CF: " << func.name << std::endl;
        auto& cfFunc = lowering::lowerSCFToCF(scfView);
        if (!verify::verifyFunctionCFGShape(cfFunc)) {
            dumpFunctionForDebug(cfFunc);
            throw std::runtime_error("six-layer-demo: cf verification failed");
        }

        if (verbose) std::cerr << "[six-layer-demo] CF pass group: " << func.name << std::endl;
        hir::Module single;
        single.funcs.push_back(cfFunc);
        loop::setLoopView(single.funcs.front(), loopView);
        runNamedPasses(single, PipelineGroups::cfPasses());
        loop::clearLoopView(single.funcs.front());
        func = std::move(single.funcs.front());

        if (verbose) {
            auto postLoopView = lowering::lowerHIRToLoop(func);
            auto postAffineView = lowering::lowerLoopToAffine(postLoopView);
            std::cerr << "[six-layer-demo] post-cf " << affine::dumpAffineView(postAffineView) << std::endl;
        }
    }
}

} // namespace next_pipeline
